-- Ventana principal: lista de dungeons a la izquierda, misiones a la derecha.
local _, ns = ...
local L = ns.L

local UI = {}
ns.UI = UI

local WIDTH, HEIGHT = 780, 500
local LIST_WIDTH = 210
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
    row.wheres:SetPoint("TOPRIGHT", -170, -28)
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

    self.dungeonScroll, self.dungeonChild = createScroll(left)
    self.dungeonScroll:SetPoint("TOPLEFT", 4, -4)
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

    self.detailScroll, self.detailChild = createScroll(detail)
    self.detailScroll:SetPoint("TOPLEFT", 4, -34)
    self.detailScroll:SetPoint("BOTTOMRIGHT", -26, 4)

    self.detailText = self.detailChild:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    self.detailText:SetPoint("TOPLEFT", 8, -4)
    self.detailText:SetPoint("TOPRIGHT", -8, -4)
    self.detailText:SetJustifyH("LEFT")
    self.detailText:SetSpacing(3)

    self.dungeonRows = {}
    self.questRows = {}
    f:SetScript("OnShow", function() UI:Refresh() end)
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
        row.name:SetText(d.name)
        -- Cuenta solo las misiones que este personaje puede hacer.
        local total, done = 0, 0
        for _, q in ipairs(d.quests) do
            if ns.CanDoQuest(q) then
                total = total + 1
                if ns.QuestStatus(q.id) == "done" then done = done + 1 end
            end
        end
        row.info:SetText(L.LEVELS:format(d.minLevel, d.maxLevel)
            .. "  ·  " .. L.DONE_COUNT:format(done, total))
        row.selected:SetShown(d.key == self.selectedKey)
        row:Show()
        y = y + DUNGEON_ROW_H
    end
    self.dungeonChild:SetHeight(math.max(y, 1))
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

    local d = self.selectedKey and ns.dungeons[self.selectedKey]
    if not d then
        self.header:SetText(L.SELECT_DUNGEON)
        self.subheader:SetText("")
        self.emptyText:Hide()
        return
    end

    self.header:SetText(d.name)
    local sub = L.LEVELS:format(d.minLevel, d.maxLevel)
    if d.entrance and d.entrance.x then
        sub = sub .. "   " .. L.ENTRANCE:format(d.entrance.zone, d.entrance.x, d.entrance.y)
    end
    self.subheader:SetText(sub)

    local y, shown = 0, 0
    for _, q in ipairs(d.quests) do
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
            row.meta:SetText(L.QUEST_LEVEL:format(q.level or 0) .. "   "
                .. ns.Color("muted", ns.CategoryLabel(q)))

            local tags = {}
            for _, w in ipairs(ns.QuestWheres(q)) do
                table.insert(tags, ns.WhereTag(w))
            end
            row.wheres:SetText(L.OBJECTIVES_AT .. " " .. table.concat(tags, " "))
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
    for _, q in ipairs(d.quests) do table.insert(ids, q.id) end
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

local function buildDetailText(q)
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

    if q.prereq and #q.prereq > 0 then
        section(lines, L.SEC_PREREQ)
        for _, id in ipairs(q.prereq) do
            local line = "- " .. ns.QuestTitleById(id)
            local step = chainStep(q, id)
            if step then line = line .. " " .. L.CHAIN_STEP_OF:format(step) end
            table.insert(lines, line .. " " .. ns.StatusTag(id))
        end
    end

    if q.chain and #q.chain > 1 then
        section(lines, L.SEC_CHAIN)
        local notes = q.chainNotes or {}
        for i, id in ipairs(q.chain) do
            local line = ("%d. %s"):format(i, ns.QuestTitleById(id))
            if id == q.id then
                line = ns.Color("title", line .. " " .. L.CHAIN_THIS)
            end
            table.insert(lines, line .. " " .. ns.StatusTag(id))
            if notes[id] then
                table.insert(lines, "      " .. ns.Color("muted", notes[id]))
            end
        end
    end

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

-- Dibuja la ficha. keepScroll: no volver arriba (actualización por evento).
function UI:RenderQuest(q, keepScroll)
    self.questScroll:Hide()
    self.emptyText:Hide()
    self.detail:Show()
    -- El ancho se fija antes del texto para que el alto calculado sea correcto.
    self.detailChild:SetWidth(self.detailScroll:GetWidth())
    self.detailText:SetText(buildDetailText(q))
    self.detailChild:SetHeight(self.detailText:GetStringHeight() + 12)
    if not keepScroll then
        self.detailScroll:SetVerticalScroll(0)
    end
end

function UI:ShowQuest(q)
    if not q then return end
    self.currentQuest = q
    self:RenderQuest(q, false)

    local ids = {}
    for _, id in ipairs(q.prereq or {}) do table.insert(ids, id) end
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

function UI:SelectDungeon(key)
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
    self.selectedKey = key
    ns.db.lastDungeon = key
    if f:IsShown() then self:Refresh() else f:Show() end
end
