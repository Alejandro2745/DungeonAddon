-- Ventana principal: lista de dungeons a la izquierda, misiones a la derecha.
local _, ns = ...
local L = ns.L

local UI = {}
ns.UI = UI

local WIDTH, HEIGHT = 820, 500
local LIST_WIDTH = 250
local PAD = 12
local DUNGEON_ROW_H = 36
local QUEST_ROW_H = 48

---------------------------------------------------------------------------
-- Piezas reutilizables
---------------------------------------------------------------------------

local function addBackground(frame, alpha)
    local bg = frame:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0, 0, 0, alpha or 0.35)
    return bg
end

-- ScrollFrame con barra; el hijo toma el ancho del scroll.
local function createScroll(parent)
    local scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(1, 1)
    scroll:SetScrollChild(child)
    scroll:SetScript("OnSizeChanged", function(_, width)
        child:SetWidth(width)
    end)
    return scroll, child
end

local function createDungeonRow(parent)
    local row = CreateFrame("Button", nil, parent)
    row:SetHeight(DUNGEON_ROW_H)

    row.selected = row:CreateTexture(nil, "BACKGROUND")
    row.selected:SetAllPoints()
    row.selected:SetColorTexture(1, 0.82, 0, 0.18)
    row.selected:Hide()

    local hl = row:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(1, 1, 1, 0.08)

    row.name = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    row.name:SetPoint("TOPLEFT", 8, -5)
    row.name:SetPoint("TOPRIGHT", -6, -5)
    row.name:SetJustifyH("LEFT")
    -- Una sola línea: si el nombre no entra se corta con "..." en vez de
    -- bajar a una segunda línea y tapar los niveles.
    row.name:SetWordWrap(false)

    row.info = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.info:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -3)
    row.info:SetJustifyH("LEFT")

    row:SetScript("OnClick", function(self)
        UI:SelectDungeon(self.key)
    end)
    return row
end

local function createQuestRow(parent, index)
    local row = CreateFrame("Button", nil, parent)
    row:SetHeight(QUEST_ROW_H)

    local bg = row:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(1, 1, 1, (index % 2 == 0) and 0.04 or 0)

    local hl = row:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(1, 1, 1, 0.08)

    row.meta = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.meta:SetPoint("TOPRIGHT", -8, -8)
    row.meta:SetJustifyH("RIGHT")

    row.title = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    row.title:SetPoint("TOPLEFT", 8, -7)
    row.title:SetPoint("TOPRIGHT", -170, -7)
    row.title:SetJustifyH("LEFT")
    row.title:SetWordWrap(false)

    row.wheres = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.wheres:SetPoint("TOPLEFT", 8, -28)
    row.wheres:SetPoint("TOPRIGHT", -140, -28)
    row.wheres:SetWordWrap(false)
    row.wheres:SetJustifyH("LEFT")

    row.status = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.status:SetPoint("TOPRIGHT", -8, -28)
    row.status:SetJustifyH("RIGHT")

    row:SetScript("OnClick", function(self)
        UI:ShowQuest(self.quest)
    end)
    return row
end

local function createFilter(parent, key, label)
    local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    cb:SetSize(24, 24)
    cb.label = cb:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    cb.label:SetPoint("LEFT", cb, "RIGHT", 2, 0)
    cb.label:SetText(label)
    cb:SetScript("OnClick", function(self)
        ns.db.filters[key] = self:GetChecked() and true or false
        UI:RefreshQuests()
    end)
    cb.key = key
    return cb
end

---------------------------------------------------------------------------
-- Construcción de la ventana
---------------------------------------------------------------------------

local function savePosition(frame)
    local point, _, relPoint, x, y = frame:GetPoint()
    ns.db.position = { point, relPoint, x, y }
end

function UI:Create()
    if self.frame then return self.frame end

    local f = CreateFrame("Frame", "DungeonAddonFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(WIDTH, HEIGHT)
    f:SetFrameStrata("HIGH")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", function(frame)
        frame:StopMovingOrSizing()
        savePosition(frame)
    end)

    local pos = ns.db.position
    if pos then
        f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
    else
        f:SetPoint("CENTER")
    end

    -- Cerrar con Escape.
    table.insert(UISpecialFrames, "DungeonAddonFrame")

    f.title = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    f.title:SetPoint("TOP", 0, -5)
    f.title:SetText(L.WINDOW_TITLE)

    -- Panel izquierdo: dungeons
    local left = CreateFrame("Frame", nil, f)
    left:SetPoint("TOPLEFT", PAD, -32)
    left:SetPoint("BOTTOMLEFT", PAD, PAD)
    left:SetWidth(LIST_WIDTH)
    addBackground(left)

    local search = CreateFrame("EditBox", nil, left, "SearchBoxTemplate")
    search:SetSize(LIST_WIDTH - 20, 20)
    search:SetPoint("TOPLEFT", 12, -6)
    search:SetAutoFocus(false)
    if search.Instructions then search.Instructions:SetText(L.SEARCH_HINT) end
    search:HookScript("OnTextChanged", function(box)
        local text = strtrim(box:GetText() or ""):lower()
        if text ~= UI.searchText then
            UI.searchText = text
            UI:RefreshDungeons()
            UI:RefreshQuests()
        end
    end)
    self.searchBox = search
    self.searchText = ""

    self.dungeonScroll, self.dungeonChild = createScroll(left)
    self.dungeonScroll:SetPoint("TOPLEFT", 4, -32)
    self.dungeonScroll:SetPoint("BOTTOMRIGHT", -26, 4)

    -- Panel derecho: encabezado, filtros y misiones
    local right = CreateFrame("Frame", nil, f)
    right:SetPoint("TOPLEFT", left, "TOPRIGHT", PAD, 0)
    right:SetPoint("BOTTOMRIGHT", -PAD, PAD)

    self.header = right:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    self.header:SetPoint("TOPLEFT", 4, -2)
    self.header:SetPoint("TOPRIGHT", -4, -2)
    self.header:SetJustifyH("LEFT")

    self.subheader = right:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    self.subheader:SetPoint("TOPLEFT", self.header, "BOTTOMLEFT", 0, -4)
    self.subheader:SetJustifyH("LEFT")

    local filtersLabel = right:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    filtersLabel:SetPoint("TOPLEFT", self.subheader, "BOTTOMLEFT", 0, -14)
    filtersLabel:SetText(L.FILTERS)

    self.filters = {}
    local anchor, anchorPoint, gap = filtersLabel, "RIGHT", 6
    for _, def in ipairs({
        { "general", L.CAT_GENERAL },
        { "class", L.CAT_CLASS },
        { "faction", L.CAT_FACTION },
    }) do
        local cb = createFilter(right, def[1], def[2])
        cb:SetPoint("LEFT", anchor, anchorPoint, gap, 0)
        table.insert(self.filters, cb)
        anchor, anchorPoint, gap = cb.label, "RIGHT", 14
    end

    -- Segunda fila: filtros según el personaje.
    local mine = createFilter(right, "mine", L.FILTER_MINE)
    mine:SetPoint("TOPLEFT", filtersLabel, "BOTTOMLEFT", -4, -6)
    table.insert(self.filters, mine)
    local hideDone = createFilter(right, "hideDone", L.FILTER_HIDE_DONE)
    hideDone:SetPoint("LEFT", mine.label, "RIGHT", 14, 0)
    table.insert(self.filters, hideDone)

    local questPanel = CreateFrame("Frame", nil, right)
    questPanel:SetPoint("TOPLEFT", 0, -104)
    questPanel:SetPoint("BOTTOMRIGHT", 0, 0)
    addBackground(questPanel)

    self.questScroll, self.questChild = createScroll(questPanel)
    self.questScroll:SetPoint("TOPLEFT", 4, -4)
    self.questScroll:SetPoint("BOTTOMRIGHT", -26, 4)

    self.emptyText = questPanel:CreateFontString(nil, "OVERLAY", "GameFontDisable")
    self.emptyText:SetPoint("CENTER")
    self.emptyText:SetText(L.NO_QUESTS)
    self.emptyText:Hide()

    local hint = right:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    hint:SetPoint("TOPRIGHT", right, "TOPRIGHT", -4, -6)
    hint:SetText(L.CLICK_HINT)

    self.entranceButton = CreateFrame("Button", nil, right, "UIPanelButtonTemplate")
    self.entranceButton:SetSize(130, 22)
    self.entranceButton:SetPoint("TOPRIGHT", right, "TOPRIGHT", -4, -24)
    self.entranceButton:SetText(L.MAP_ENTRANCE)
    self.entranceButton:SetScript("OnClick", function()
        local d = ns.dungeons[UI.selectedKey]
        if d then ns.SetWaypoint(d.entrance, ns.DungeonName(d)) end
    end)

    -- Nota de la entrada (ej. qué puerta es cada ala): tooltip y, al hacer clic, chat.
    self.entranceHelp = CreateFrame("Button", nil, right, "UIPanelButtonTemplate")
    self.entranceHelp:SetSize(100, 22)
    self.entranceHelp:SetText(L.ENTRANCE_HELP)
    self.entranceHelp:SetScript("OnEnter", function(btn)
        local d = ns.dungeons[UI.selectedKey]
        if not (d and d.entrance and d.entrance.note) then return end
        GameTooltip:SetOwner(btn, "ANCHOR_BOTTOMLEFT")
        GameTooltip:AddLine(L.ENTRANCE_HELP)
        GameTooltip:AddLine(d.entrance.note, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    self.entranceHelp:SetScript("OnLeave", function() GameTooltip:Hide() end)
    self.entranceHelp:SetScript("OnClick", function()
        local d = ns.dungeons[UI.selectedKey]
        if d and d.entrance and d.entrance.note then
            ns.Print(L.ENTRANCE_NOTE:format(d.entrance.note))
        end
    end)
    self.entranceHelp:Hide()

    -- Ficha de misión: ocupa el mismo lugar que la lista.
    local detail = CreateFrame("Frame", nil, questPanel)
    detail:SetAllPoints()
    detail:Hide()
    self.detail = detail

    local back = CreateFrame("Button", nil, detail, "UIPanelButtonTemplate")
    back:SetSize(90, 22)
    back:SetPoint("TOPLEFT", 6, -6)
    back:SetText(L.BACK)
    back:SetScript("OnClick", function() UI:HideQuest() end)

    self.giverButton = CreateFrame("Button", nil, detail, "UIPanelButtonTemplate")
    self.giverButton:SetSize(150, 22)
    self.giverButton:SetPoint("LEFT", back, "RIGHT", 8, 0)
    self.giverButton:SetText(L.MAP_GIVER)
    self.giverButton:SetScript("OnClick", function()
        local q = UI.currentQuest
        if q then ns.SetWaypoint(q.giver, q.giver.npc) end
    end)

    self.turnInButton = CreateFrame("Button", nil, detail, "UIPanelButtonTemplate")
    self.turnInButton:SetSize(130, 22)
    self.turnInButton:SetPoint("LEFT", self.giverButton, "RIGHT", 8, 0)
    self.turnInButton:SetText(L.MAP_TURNIN)
    self.turnInButton:SetScript("OnClick", function()
        local q = UI.currentQuest
        if q then ns.SetWaypoint(q.turnIn, q.turnIn.npc) end
    end)

    self.detailScroll, self.detailChild = createScroll(detail)
    self.detailScroll:SetPoint("TOPLEFT", 4, -34)
    self.detailScroll:SetPoint("BOTTOMRIGHT", -26, 4)

    -- La ficha tiene tres partes: texto de arriba, pasos de la cadena
    -- (clickeables) y texto de abajo.
    local function detailFontString()
        local fs = self.detailChild:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        fs:SetJustifyH("LEFT")
        fs:SetSpacing(3)
        return fs
    end

    self.detailTop = detailFontString()
    self.detailTop:SetPoint("TOPLEFT", 8, -4)
    self.detailTop:SetPoint("TOPRIGHT", -8, -4)

    self.chainFrame = CreateFrame("Frame", nil, self.detailChild)
    self.chainFrame:SetPoint("TOPLEFT", self.detailTop, "BOTTOMLEFT", 0, -4)
    self.chainFrame:SetPoint("TOPRIGHT", self.detailTop, "BOTTOMRIGHT", 0, -4)
    self.chainFrame:SetHeight(1)
    self.chainRows = {}

    self.detailBottom = detailFontString()
    self.detailBottom:SetPoint("TOPLEFT", self.chainFrame, "BOTTOMLEFT", 0, -10)
    self.detailBottom:SetPoint("TOPRIGHT", self.chainFrame, "BOTTOMRIGHT", 0, -10)

    self.dungeonRows = {}
    self.questRows = {}
    f:SetScript("OnShow", function()
        UI:Refresh()
        -- Al siguiente frame, cuando el scroll ya conoce su alto.
        C_Timer.After(0, function() UI:ScrollDungeonsToLevel() end)
    end)
    f:Hide()

    self.frame = f
    return f
end

---------------------------------------------------------------------------
-- Contenido
---------------------------------------------------------------------------

function UI:RefreshDungeons()
    local y = 0
    for i, d in ipairs(ns.dungeonOrder) do
        local row = self.dungeonRows[i]
        if not row then
            row = createDungeonRow(self.dungeonChild)
            self.dungeonRows[i] = row
        end
        row.key = d.key
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -y)
        row:SetPoint("TOPRIGHT", 0, -y)
        row.name:SetText(ns.Color(ns.DungeonColorKey(d), ns.DungeonName(d)))
        -- Cuenta solo las misiones que este personaje puede hacer.
        local total, done = 0, 0
        for _, q in ipairs(d.quests) do
            if ns.CanDoQuest(q) then
                total = total + 1
                if ns.QuestStatus(q.id) == "done" then done = done + 1 end
            end
        end
        local info = L.LEVELS:format(d.minLevel, d.maxLevel)
        local factionTag = ns.DungeonFactionTag(d)
        if factionTag then info = info .. "  ·  " .. factionTag end
        row.info:SetText(info .. "  ·  " .. L.DONE_COUNT:format(done, total))
        row.selected:SetShown(d.key == self.selectedKey and self.searchText == "")
        row:Show()
        y = y + DUNGEON_ROW_H
    end
    self.dungeonChild:SetHeight(math.max(y, 1))
end

-- Mueve la lista de dungeons hasta las de tu rango de nivel (amarillas). Si no
-- hay ninguna en tu rango, a donde estarían: justo arriba de las grises.
function UI:ScrollDungeonsToLevel()
    local target, firstTrivial
    for i, d in ipairs(ns.dungeonOrder) do
        local key = ns.DungeonColorKey(d)
        if key == "title" then target = i break end
        if key == "trivial" and not firstTrivial then firstTrivial = i end
    end
    if not target then
        target = firstTrivial and math.max(firstTrivial - 1, 1) or #ns.dungeonOrder
    end
    -- Deja una fila arriba para que se vea que la lista sigue.
    local offset = math.max(target - 2, 0) * DUNGEON_ROW_H
    local range = self.dungeonScroll:GetVerticalScrollRange() or 0
    self.dungeonScroll:SetVerticalScroll(math.min(offset, range))
end

local function isVisible(q)
    local filters = ns.db.filters
    if not filters[ns.QuestCategory(q)] then return false end
    if filters.mine and not ns.CanDoQuest(q) then return false end
    if filters.hideDone and ns.QuestStatus(q.id) == "done" then return false end
    return true
end

-- keepView: true cuando se actualiza por un evento del juego, para no
-- cerrar la ficha abierta ni mover el scroll.
function UI:RefreshQuests(keepView)
    if not keepView then
        self.currentQuest = nil
        self.detail:Hide()
        self.questScroll:Show()
    end
    for _, row in ipairs(self.questRows) do row:Hide() end
    for _, cb in ipairs(self.filters) do cb:SetChecked(ns.db.filters[cb.key]) end

    local searching = self.searchText ~= ""
    local d = self.selectedKey and ns.dungeons[self.selectedKey]
    local list

    if searching then
        -- Busca en todas las dungeons.
        list = {}
        for _, dungeon in ipairs(ns.dungeonOrder) do
            for _, q in ipairs(dungeon.quests) do
                if ns.QuestMatches(q, self.searchText) then table.insert(list, q) end
            end
        end
        self.header:SetText(L.SEARCH_RESULTS:format(self.searchText))
        self.subheader:SetText(L.SEARCH_COUNT:format(#list))
        self.entranceButton:Hide()
        self.entranceHelp:Hide()
    elseif d then
        list = d.quests
        self.header:SetText(ns.DungeonName(d))
        local sub = L.LEVELS:format(d.minLevel, d.maxLevel)
        local factionTag = ns.DungeonFactionTag(d, true)
        if factionTag then sub = sub .. "   " .. factionTag end
        if d.entrance and d.entrance.x then
            sub = sub .. "   " .. L.ENTRANCE:format(d.entrance.zone, d.entrance.x, d.entrance.y)
        end
        self.subheader:SetText(sub)
        self.entranceButton:SetShown(ns.CanWaypoint(d.entrance))
        -- A la izquierda de "Marcar entrada", o en su lugar si no hay coordenadas.
        self.entranceHelp:ClearAllPoints()
        if self.entranceButton:IsShown() then
            self.entranceHelp:SetPoint("RIGHT", self.entranceButton, "LEFT", -4, 0)
        else
            self.entranceHelp:SetPoint("TOPRIGHT", self.entranceButton, "TOPRIGHT")
        end
        self.entranceHelp:SetShown(d.entrance ~= nil and d.entrance.note ~= nil)
    else
        self.header:SetText(L.SELECT_DUNGEON)
        self.subheader:SetText("")
        self.entranceButton:Hide()
        self.entranceHelp:Hide()
        self.emptyText:Hide()
        return
    end

    local y, shown = 0, 0
    for _, q in ipairs(list) do
        if isVisible(q) then
            shown = shown + 1
            local row = self.questRows[shown]
            if not row then
                row = createQuestRow(self.questChild, shown)
                self.questRows[shown] = row
            end
            row.quest = q
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 0, -y)
            row:SetPoint("TOPRIGHT", 0, -y)
            row.title:SetText(ns.QuestTitle(q))
            -- En resultados de búsqueda se muestra la dungeon en vez de la categoría.
            local metaLabel = searching and ns.DungeonName(ns.dungeons[q.dungeon]) or ns.CategoryLabel(q)
            row.meta:SetText(L.QUEST_LEVEL:format(q.level or 0) .. "   "
                .. ns.Color("muted", metaLabel))

            local wheres = L.OBJECTIVES_AT .. " " .. ns.QuestWhereSummary(q)
            local startWhere = ns.QuestStartWhere(q)
            if startWhere then
                wheres = L.STARTS_AT .. " " .. ns.WhereTag(startWhere)
                    .. ns.Color("muted", "  ·  ") .. wheres
            end
            row.wheres:SetText(wheres)
            row.status:SetText(ns.QuestStatusText(q))
            row:Show()
            y = y + QUEST_ROW_H
        end
    end
    self.questChild:SetHeight(math.max(y, 1))
    if not keepView then
        self.questScroll:SetVerticalScroll(0)
    end
    self.emptyText:SetShown(shown == 0 and not self.detail:IsShown())

    local ids = {}
    for _, q in ipairs(list) do table.insert(ids, q.id) end
    ns.RequestQuestData(ids)
end

function UI:Refresh(keepView)
    if not self.selectedKey then
        local last = ns.db.lastDungeon
        if last and ns.dungeons[last] then
            self.selectedKey = last
        elseif ns.dungeonOrder[1] then
            self.selectedKey = ns.dungeonOrder[1].key
        end
    end
    self:RefreshDungeons()
    self:RefreshQuests(keepView)
    if keepView and self.currentQuest then
        self:RenderQuest(self.currentQuest, true)
    end
end

-- Actualiza la ventana poco después de un evento, agrupando varios seguidos.
function UI:ScheduleRefresh()
    if self.refreshPending or not (self.frame and self.frame:IsShown()) then return end
    self.refreshPending = true
    C_Timer.After(0.5, function()
        self.refreshPending = false
        if self.frame:IsShown() then self:Refresh(true) end
    end)
end

local events = CreateFrame("Frame")
for _, event in ipairs({
    "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED", "QUEST_DATA_LOAD_RESULT",
    "PLAYER_LEVEL_UP",  -- cambia el color de los nombres de las dungeons
}) do
    events:RegisterEvent(event)
end
events:SetScript("OnEvent", function() UI:ScheduleRefresh() end)

---------------------------------------------------------------------------
-- Ficha de misión
---------------------------------------------------------------------------

local function section(lines, title)
    if #lines > 0 then table.insert(lines, " ") end
    table.insert(lines, ns.Color("title", title))
end

local function placeText(place)
    local text = L.NPC_IN:format(place.npc or place.item, place.zone)
    if place.x and place.y then
        text = text .. L.COORDS:format(place.x, place.y)
    end
    return text
end

-- Número de paso de una misión dentro de la cadena de q, si está en ella.
local function chainStep(q, id)
    for i, chainId in ipairs(q.chain or {}) do
        if chainId == id then return i end
    end
end

-- Quién da un paso de la cadena: chainSteps de la misión o, si el paso es una
-- misión que el addon ya conoce, quien la da según sus propios datos.
local function stepPlace(q, id)
    local step = q.chainSteps and q.chainSteps[id]
    if step and (step.npc or step.item) then return step end
    local other = ns.quests[id]
    if other then return other.giver or other.startsFrom end
end

local function stepNote(q, id)
    local step = q.chainSteps and q.chainSteps[id]
    if step and step.note then return step.note end
    return q.chainNotes and q.chainNotes[id]
end

-- Primer paso de la cadena que aún no está completado.
local function nextStep(q)
    for _, id in ipairs(q.chain or {}) do
        if ns.QuestStatus(id) ~= "done" then return id end
    end
end

local function buildTopText(q)
    local lines = {}

    table.insert(lines, ns.Color("title", ns.QuestTitle(q)))
    table.insert(lines, L.QUEST_LEVEL:format(q.level or 0) .. "   "
        .. ns.Color("muted", ns.CategoryLabel(q)))
    table.insert(lines, L.STATUS_LINE:format(ns.QuestStatusText(q)))

    section(lines, L.SEC_START)
    if q.giver then
        table.insert(lines, placeText(q.giver))
    end
    if q.startsFrom then
        table.insert(lines, L.STARTS_ITEM:format(
            q.startsFrom.item or q.startsFrom.npc, q.startsFrom.zone))
    end
    local startWhere = ns.QuestStartWhere(q)
    if startWhere then
        table.insert(lines, L.STARTS_AT .. " " .. ns.WhereTag(startWhere))
    end

    local prereqs = ns.QuestPrereqs(q)
    if #prereqs > 0 then
        section(lines, L.SEC_PREREQ)
        for _, id in ipairs(prereqs) do
            local line = "- " .. ns.QuestTitleById(id)
            local step = chainStep(q, id)
            if step then line = line .. " " .. L.CHAIN_STEP_OF:format(step) end
            table.insert(lines, line .. " " .. ns.StatusTag(id))
        end
    end

    if q.chain and #q.chain > 1 then
        section(lines, L.SEC_CHAIN)
        table.insert(lines, ns.Color("muted", L.CHAIN_CLICK))
    end

    return table.concat(lines, "\n")
end

local function buildBottomText(q)
    local lines = {}

    section(lines, L.SEC_OBJECTIVES)
    for _, o in ipairs(q.objectives or {}) do
        table.insert(lines, ns.WhereTag(o.where) .. " " .. o.text)
        if o.hint then
            table.insert(lines, "      " .. ns.Color("muted", o.hint))
        end
    end

    if q.turnIn then
        section(lines, L.SEC_TURNIN)
        table.insert(lines, placeText(q.turnIn))
    end

    if q.summary then
        section(lines, L.SEC_SUMMARY)
        table.insert(lines, q.summary)
    end

    if not q.verified then
        table.insert(lines, " ")
        table.insert(lines, ns.Color("muted", L.UNVERIFIED))
    end

    return table.concat(lines, "\n")
end

---------------------------------------------------------------------------
-- Pasos de la cadena: cada uno se despliega para ver dónde se consigue
---------------------------------------------------------------------------

local CHAIN_HEADER_H = 20

local function createChainRow(parent)
    local row = CreateFrame("Frame", nil, parent)

    row.header = CreateFrame("Button", nil, row)
    row.header:SetPoint("TOPLEFT")
    row.header:SetPoint("TOPRIGHT")
    row.header:SetHeight(CHAIN_HEADER_H)

    local hl = row.header:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(1, 1, 1, 0.08)

    row.arrow = row.header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    row.arrow:SetPoint("RIGHT", -6, 0)

    row.label = row.header:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    row.label:SetPoint("LEFT", 4, 0)
    row.label:SetPoint("RIGHT", row.arrow, "LEFT", -6, 0)
    row.label:SetJustifyH("LEFT")
    row.label:SetWordWrap(false)

    row.info = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.info:SetPoint("TOPLEFT", row.header, "BOTTOMLEFT", 22, -2)
    row.info:SetPoint("TOPRIGHT", row.header, "BOTTOMRIGHT", -8, -2)
    row.info:SetJustifyH("LEFT")
    row.info:SetSpacing(2)

    row.mapButton = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
    row.mapButton:SetSize(140, 20)
    row.mapButton:SetPoint("TOPLEFT", row.info, "BOTTOMLEFT", 0, -4)
    row.mapButton:SetText(L.MAP_STEP)
    row.mapButton:SetScript("OnClick", function()
        if row.place then ns.SetWaypoint(row.place, row.place.npc or row.place.item) end
    end)

    row.header:SetScript("OnClick", function()
        UI:ToggleChainStep(row.questID)
    end)
    return row
end

-- Arma las filas de la cadena y devuelve su alto total.
function UI:LayoutChain(q)
    for _, row in ipairs(self.chainRows) do row:Hide() end
    if not q.chain or #q.chain < 2 then
        self.chainFrame:SetHeight(1)
        return 1
    end

    local nextId = nextStep(q)
    local y = 0
    for i, id in ipairs(q.chain) do
        local row = self.chainRows[i]
        if not row then
            row = createChainRow(self.chainFrame)
            self.chainRows[i] = row
        end
        row.questID = id
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -y)
        row:SetPoint("TOPRIGHT", 0, -y)

        local label = ("%d. %s"):format(i, ns.QuestTitleById(id))
        if id == q.id then
            label = ns.Color("title", label .. " " .. L.CHAIN_THIS)
        end
        label = label .. " " .. ns.StatusTag(id)
        if id == nextId and id ~= q.id then
            label = label .. " " .. ns.Color("outside", L.CHAIN_NEXT)
        end
        row.label:SetText(label)

        local expanded = (self.expandedStep == id)
        row.arrow:SetText(expanded and "-" or "+")

        local height = CHAIN_HEADER_H
        if expanded then
            local place = stepPlace(q, id)
            local note = stepNote(q, id)
            local info = {}
            if place then
                local text = L.STEP_GIVER:format(place.npc or place.item, place.zone)
                if place.x and place.y then
                    text = text .. L.COORDS:format(place.x, place.y)
                end
                table.insert(info, text)
            else
                table.insert(info, ns.Color("muted", L.STEP_NO_DATA))
            end
            if note then table.insert(info, ns.Color("muted", note)) end
            row.info:SetText(table.concat(info, "\n"))
            row.info:Show()
            height = height + 2 + row.info:GetStringHeight()

            row.place = place
            if ns.CanWaypoint(place) then
                row.mapButton:Show()
                height = height + 4 + 20
            else
                row.mapButton:Hide()
            end
            height = height + 6
        else
            row.info:Hide()
            row.mapButton:Hide()
            row.place = nil
        end

        row:SetHeight(height)
        row:Show()
        y = y + height
    end
    self.chainFrame:SetHeight(math.max(y, 1))
    return y
end

function UI:ToggleChainStep(id)
    if self.expandedStep == id then
        self.expandedStep = nil
    else
        self.expandedStep = id
    end
    if self.currentQuest then self:RenderQuest(self.currentQuest, true) end
end

-- Dibuja la ficha. keepScroll: no volver arriba (actualización por evento).
function UI:RenderQuest(q, keepScroll)
    self.questScroll:Hide()
    self.emptyText:Hide()
    self.detail:Show()
    -- El ancho se fija antes del texto para que el alto calculado sea correcto.
    self.detailChild:SetWidth(self.detailScroll:GetWidth())
    self.detailTop:SetText(buildTopText(q))
    local chainHeight = self:LayoutChain(q)
    self.detailBottom:SetText(buildBottomText(q))
    self.detailChild:SetHeight(self.detailTop:GetStringHeight() + 4 + chainHeight
        + 10 + self.detailBottom:GetStringHeight() + 16)
    if not keepScroll then
        self.detailScroll:SetVerticalScroll(0)
    end
end

function UI:ShowQuest(q)
    if not q then return end
    self.currentQuest = q
    -- Al abrir, se despliega el paso que te toca hacer.
    self.expandedStep = nextStep(q)
    self:RenderQuest(q, false)

    -- Si no hay quien la dé (empieza con objeto), el botón de entrega va primero.
    self.giverButton:SetShown(ns.CanWaypoint(q.giver))
    self.turnInButton:SetShown(ns.CanWaypoint(q.turnIn))
    self.turnInButton:ClearAllPoints()
    if self.giverButton:IsShown() then
        self.turnInButton:SetPoint("LEFT", self.giverButton, "RIGHT", 8, 0)
    else
        self.turnInButton:SetPoint("LEFT", self.giverButton, "LEFT", 0, 0)
    end

    local ids = {}
    for _, id in ipairs(ns.QuestPrereqs(q)) do table.insert(ids, id) end
    for _, id in ipairs(q.chain or {}) do table.insert(ids, id) end
    ns.RequestQuestData(ids)
end

function UI:HideQuest()
    self.currentQuest = nil
    self.detail:Hide()
    self.questScroll:Show()
end

---------------------------------------------------------------------------
-- API usada por los comandos
---------------------------------------------------------------------------

-- Vacía el buscador sin disparar otra actualización.
function UI:ClearSearch()
    self.searchText = ""
    self.searchBox:SetText("")
    self.searchBox:ClearFocus()
end

function UI:SelectDungeon(key)
    self:ClearSearch()
    self.selectedKey = key
    ns.db.lastDungeon = key
    self:Refresh()
end

function UI:Toggle()
    local f = self:Create()
    f:SetShown(not f:IsShown())
end

function UI:ShowDungeon(key)
    local f = self:Create()
    self:ClearSearch()
    self.selectedKey = key
    ns.db.lastDungeon = key
    if f:IsShown() then self:Refresh() else f:Show() end
end

-- Abre la ventana con una búsqueda ya escrita (/da buscar <texto>).
function UI:Search(text)
    local f = self:Create()
    if not f:IsShown() then f:Show() end
    self.searchBox:SetText(text)  -- dispara la búsqueda
end
