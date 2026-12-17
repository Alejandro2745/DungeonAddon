-- Núcleo: registro de dungeons, validación de datos y comandos de chat.
local ADDON, ns = ...
local L = ns.L

ns.dungeons = {}      -- por clave: ns.dungeons["dm"]
ns.dungeonOrder = {}  -- de mayor a menor nivel
ns.quests = {}        -- por ID de misión, de todas las dungeons

local COLOR = {
    addon     = "ff33ccff",
    inside    = "ff40ff40",
    outside   = "ffff9933",
    both      = "ffffff40",
    elsewhere = "ff66b3ff",
    muted     = "ff9d9d9d",
    title     = "ffffd100",
    -- Dificultad de una dungeon según el nivel del personaje (colores de WoW).
    trivial   = "ff808080",
    difficult = "ffff8040",
    impossible = "ffff1a1a",
    Horde     = "ffe05050",
    Alliance  = "ff4a9eff",
}

local function color(key, text)
    return "|c" .. COLOR[key] .. text .. "|r"
end
ns.Color = color

-- Nombre de la dungeon en el idioma del cliente. En español se usa `name`; en
-- otro idioma, `names[idioma]` y si no hay, el de inglés. `name` sigue siendo
-- el nombre interno (por ejemplo, para comparar con la zona de un lugar).
local LOCALE = GetLocale and GetLocale() or "esMX"
function ns.DungeonName(d)
    if LOCALE:sub(1, 2) == "es" or not d.names then return d.name end
    return d.names[LOCALE] or d.names.enUS or d.name
end

-- Facción de una dungeon que solo una facción puede hacer, con su color:
-- "Horda" (corto, para la lista) o "Solo Horda" (con long, para el encabezado). nil si son las dos.
function ns.DungeonFactionTag(d, long)
    if not d.faction then return nil end
    local name = d.faction == "Alliance" and L.ALLIANCE or L.HORDE
    return color(d.faction, long and L.ONLY_FACTION:format(name) or name)
end

-- Color del nombre de una dungeon según el nivel del personaje:
-- gris si ya la superaste, amarillo si estás en su rango, naranja si te faltan
-- hasta 4 niveles para entrar y rojo si te faltan más.
function ns.DungeonColorKey(d)
    local level = UnitLevel("player") or 0
    if d.maxLevel and level > d.maxLevel then return "trivial" end
    if not d.minLevel or level >= d.minLevel then return "title" end
    if d.minLevel - level <= 4 then return "difficult" end
    return "impossible"
end

function ns.Print(msg)
    print(color("addon", L.ADDON_NAME .. ":") .. " " .. msg)
end

---------------------------------------------------------------------------
-- Validación de datos
---------------------------------------------------------------------------

local VALID_WHERE = { inside = true, outside = true, both = true, elsewhere = true }
local VALID_FACTION = { Alliance = true, Horde = true }

local function warn(fmt, ...)
    ns.Print(L.DATA_WARNING:format(fmt:format(...)))
end

local function validatePlace(place, label)
    if type(place) ~= "table" then return end
    if type(place.npc) ~= "string" and type(place.item) ~= "string" then
        warn("%s sin 'npc' ni 'item'", label)
    end
    if type(place.zone) ~= "string" then
        warn("%s sin 'zone'", label)
    end
    if place.where and not VALID_WHERE[place.where] then
        warn("%s: 'where' inválido '%s'", label, tostring(place.where))
    end
end

local function validateQuest(dungeonKey, q)
    local label = ("%s / misión %s"):format(dungeonKey, tostring(q.id))
    if type(q.id) ~= "number" then warn("%s sin 'id' numérico", label) end
    if type(q.title) ~= "string" then warn("%s sin 'title'", label) end
    if q.faction and not VALID_FACTION[q.faction] then
        warn("%s: facción inválida '%s'", label, tostring(q.faction))
    end
    if q.giver == nil and q.startsFrom == nil then
        warn("%s sin 'giver' ni 'startsFrom'", label)
    end
    validatePlace(q.giver, label .. " (giver)")
    validatePlace(q.startsFrom, label .. " (startsFrom)")
    validatePlace(q.turnIn, label .. " (turnIn)")
    if type(q.objectives) ~= "table" or #q.objectives == 0 then
        warn("%s sin objetivos", label)
    else
        for i, o in ipairs(q.objectives) do
            if not VALID_WHERE[o.where] then
                warn("%s objetivo %d: 'where' inválido '%s'", label, i, tostring(o.where))
            end
        end
    end
    if q.id and ns.quests[q.id] then
        warn("%s: ID repetido", label)
    end
end

-- Orden de la lista: de mayor a menor nivel (máximo, luego mínimo, luego nombre).
local function compareDungeons(a, b)
    local aMax, bMax = a.maxLevel or 0, b.maxLevel or 0
    if aMax ~= bMax then return aMax > bMax end
    local aMin, bMin = a.minLevel or 0, b.minLevel or 0
    if aMin ~= bMin then return aMin > bMin end
    return ns.DungeonName(a) < ns.DungeonName(b)
end

-- Lo llaman los archivos de Data/ para añadir una dungeon.
function ns.RegisterDungeon(d)
    if type(d.key) ~= "string" or ns.dungeons[d.key] then
        warn("dungeon con clave inválida o repetida: %s", tostring(d.key))
        return
    end
    if d.faction and not VALID_FACTION[d.faction] then
        warn("dungeon %s: facción inválida '%s'", d.key, tostring(d.faction))
        d.faction = nil
    end
    d.quests = d.quests or {}
    for _, q in ipairs(d.quests) do
        validateQuest(d.key, q)
        if q.id then
            q.dungeon = d.key
            ns.quests[q.id] = q
        end
    end
    ns.dungeons[d.key] = d
    table.insert(ns.dungeonOrder, d)
    table.sort(ns.dungeonOrder, compareDungeons)
end

---------------------------------------------------------------------------
-- Ayudas de presentación
---------------------------------------------------------------------------

-- Nombre de la misión en el idioma del cliente si el juego lo conoce.
function ns.QuestTitle(q)
    if C_QuestLog and C_QuestLog.GetTitleForQuestID then
        local title = C_QuestLog.GetTitleForQuestID(q.id)
        if title and title ~= "" then return title end
    end
    return q.title
end

function ns.QuestCategory(q)
    if q.classes then return "class" end
    if q.faction then return "faction" end
    return "general"
end

---------------------------------------------------------------------------
-- Estado del jugador
---------------------------------------------------------------------------

-- Si la clase y facción del personaje pueden hacer la misión.
function ns.CanDoQuest(q)
    if q.faction and q.faction ~= UnitFactionGroup("player") then
        return false
    end
    if q.classes then
        local _, playerClass = UnitClass("player")
        for _, c in ipairs(q.classes) do
            if c == playerClass then return true end
        end
        return false
    end
    return true
end

-- "done" (completada), "active" (en tu registro) o "todo".
function ns.QuestStatus(id)
    if C_QuestLog.IsQuestFlaggedCompleted(id) then return "done" end
    if C_QuestLog.GetLogIndexForQuestID(id) then return "active" end
    return "todo"
end

-- Previas y pasos que aplican al personaje: se saltan los que son de la otra
-- facción, según la misión cargada en el addon o el `faction` de su chainSteps
-- (así una misión general puede pedir la previa de Alianza y la de Horda, y
-- cada uno ve solo la suya).
local function forPlayerFaction(q, id)
    local p = ns.quests[id]
    local step = q.chainSteps and q.chainSteps[id]
    local faction = (p and p.faction) or (step and step.faction)
    return not (faction and faction ~= UnitFactionGroup("player"))
end

function ns.QuestPrereqs(q)
    local list = {}
    for _, id in ipairs(q.prereq or {}) do
        if forPlayerFaction(q, id) then table.insert(list, id) end
    end
    return list
end

-- Cadena que se muestra en la ficha: las previas que no estén en `chain` van
-- al principio; sin `chain`, las previas y luego la misión. También se saltan
-- los pasos de la otra facción.
function ns.QuestChain(q)
    local list, seen = {}, {}
    local function add(id)
        if not seen[id] and (id == q.id or forPlayerFaction(q, id)) then
            seen[id] = true
            table.insert(list, id)
        end
    end
    local inChain = {}
    for _, id in ipairs(q.chain or {}) do inChain[id] = true end
    for _, id in ipairs(q.prereq or {}) do
        if not inChain[id] then add(id) end
    end
    if q.chain then
        for _, id in ipairs(q.chain) do add(id) end
    elseif #list > 0 then
        add(q.id)
    end
    return list
end

function ns.PrereqsMet(q)
    for _, id in ipairs(ns.QuestPrereqs(q)) do
        if ns.QuestStatus(id) ~= "done" then return false end
    end
    return true
end

-- Texto de estado con color para la lista y la ficha.
function ns.QuestStatusText(q)
    if not ns.CanDoQuest(q) then return color("muted", L.STATUS_NOT_FOR_YOU) end
    local status = ns.QuestStatus(q.id)
    if status == "done" then return color("inside", L.STATUS_DONE) end
    if status == "active" then return color("title", L.STATUS_ACTIVE) end
    if not ns.PrereqsMet(q) then return color("outside", L.STATUS_LOCKED) end
    return L.STATUS_AVAILABLE
end

-- Etiqueta corta para pasos de cadena y requisitos.
function ns.StatusTag(id)
    local status = ns.QuestStatus(id)
    if status == "done" then return color("inside", L.TAG_DONE) end
    if status == "active" then return color("title", L.TAG_ACTIVE) end
    return color("muted", L.TAG_TODO)
end

-- Búsqueda: compara en minúsculas con nombres, NPCs, objetivos, pistas y resumen.
local function contains(text, term)
    return type(text) == "string" and text:lower():find(term, 1, true) ~= nil
end

function ns.QuestMatches(q, term)
    if contains(ns.QuestTitle(q), term) or contains(q.title, term)
        or contains(q.summary, term) then
        return true
    end
    for _, field in ipairs({ "giver", "turnIn", "startsFrom" }) do
        local place = q[field]
        if place and (contains(place.npc, term) or contains(place.item, term)
            or contains(place.zone, term)) then
            return true
        end
    end
    for _, o in ipairs(q.objectives or {}) do
        if contains(o.text, term) or contains(o.hint, term) then return true end
    end
    return false
end

-- Pide al juego los datos de misiones cuyo nombre aún no conoce.
-- Cuando llegan, se dispara QUEST_DATA_LOAD_RESULT.
function ns.RequestQuestData(ids)
    if not C_QuestLog.RequestLoadQuestByID then return end
    for _, id in ipairs(ids) do
        local title = C_QuestLog.GetTitleForQuestID(id)
        if not title or title == "" then
            C_QuestLog.RequestLoadQuestByID(id)
        end
    end
end

local function className(token)
    if LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[token] then
        return LOCALIZED_CLASS_NAMES_MALE[token]
    end
    return token
end

local function formatPlace(place)
    local who = place.npc or place.item
    local text = L.GIVER:format(who, place.zone)
    if place.x and place.y then
        text = text .. L.COORDS:format(place.x, place.y)
    end
    return text
end

local function formatTurnIn(place)
    local text = L.TURN_IN:format(place.npc or place.item, place.zone)
    if place.x and place.y then
        text = text .. L.COORDS:format(place.x, place.y)
    end
    return text
end

local WHERE_LABEL = {
    inside = "WHERE_INSIDE", outside = "WHERE_OUTSIDE", elsewhere = "WHERE_ELSEWHERE",
}

local function categoryLabel(q)
    local cat = ns.QuestCategory(q)
    if cat == "class" then
        local names = {}
        for _, c in ipairs(q.classes) do table.insert(names, className(c)) end
        return L.CAT_CLASS .. ": " .. table.concat(names, ", ")
    elseif cat == "faction" then
        return L.CAT_FACTION .. ": " .. (q.faction == "Alliance" and L.ALLIANCE or L.HORDE)
    end
    return L.CAT_GENERAL
end
ns.CategoryLabel = categoryLabel

-- Etiqueta de color para dónde se hace un objetivo: [DENTRO], [AFUERA]...
-- "both" es un mismo objetivo que se consigue en cualquiera de los dos
-- lados: [DENTRO] O [AFUERA].
function ns.WhereTag(where)
    if where == "both" then
        return ns.WhereTag("inside") .. " " .. L.WHERE_OR .. " " .. ns.WhereTag("outside")
    end
    return color(where, "[" .. L[WHERE_LABEL[where]] .. "]")
end

-- Dónde se consigue la misión: el campo 'where' de quien la da si existe;
-- si no, DENTRO cuando la zona es la propia dungeon y OTRA ZONA en otro caso.
function ns.QuestStartWhere(q)
    local place = q.giver or q.startsFrom
    if not place then return nil end
    if place.where then return place.where end
    local d = q.dungeon and ns.dungeons[q.dungeon]
    if d and place.zone == d.name then return "inside" end
    return "elsewhere"
end

-- Resumen de dónde se hacen los objetivos, para la lista de misiones.
-- Objetivos separados dentro y afuera: [DENTRO Y AFUERA] (hacen falta los dos).
function ns.QuestWhereSummary(q)
    local seen = {}
    for _, o in ipairs(q.objectives or {}) do seen[o.where] = true end
    local tags = {}
    if seen.inside and seen.outside then
        table.insert(tags, color("both", "[" .. L.WHERE_SPLIT .. "]"))
    else
        if seen.inside then table.insert(tags, ns.WhereTag("inside")) end
        if seen.outside then table.insert(tags, ns.WhereTag("outside")) end
    end
    if seen.both then table.insert(tags, ns.WhereTag("both")) end
    if seen.elsewhere then table.insert(tags, ns.WhereTag("elsewhere")) end
    return table.concat(tags, " ")
end

local function questTitleById(id)
    local q = ns.quests[id]
    if q then return ns.QuestTitle(q) end
    if C_QuestLog and C_QuestLog.GetTitleForQuestID then
        local t = C_QuestLog.GetTitleForQuestID(id)
        if t and t ~= "" then return t end
    end
    return "#" .. id
end
ns.QuestTitleById = questTitleById

---------------------------------------------------------------------------
-- Salida por chat (fases 1-2; la ventana llega en la fase 3)
---------------------------------------------------------------------------

local function printDungeonList()
    ns.Print(L.DUNGEONS)
    for _, d in ipairs(ns.dungeonOrder) do
        print(("  %s %s - %s"):format(
            color("title", d.key), ns.DungeonName(d), L.LEVELS:format(d.minLevel, d.maxLevel)))
    end
end

local function printQuest(q)
    local header = ("%s [%s] %s"):format(
        color("title", ns.QuestTitle(q)),
        L.QUEST_LEVEL:format(q.level or 0),
        color("muted", categoryLabel(q)))
    print(header)
    if q.giver then print("   " .. formatPlace(q.giver)) end
    if q.startsFrom then
        print("   " .. L.STARTS_FROM:format(q.startsFrom.item or q.startsFrom.npc))
    end
    for _, o in ipairs(q.objectives) do
        local tag = ns.WhereTag(o.where)
        local line = ("   %s %s"):format(tag, o.text)
        if o.hint then line = line .. color("muted", " - " .. o.hint) end
        print(line)
    end
    if q.turnIn then print("   " .. formatTurnIn(q.turnIn)) end
    if q.summary then print("   " .. color("muted", L.SUMMARY:format(q.summary))) end
    if not q.verified then print("   " .. color("muted", L.UNVERIFIED)) end
end

local function findDungeon(arg)
    if ns.dungeons[arg] then return ns.dungeons[arg] end
    for _, d in ipairs(ns.dungeonOrder) do
        if d.name:lower() == arg then return d end
        for _, localName in pairs(d.names or {}) do
            if localName:lower() == arg then return d end
        end
        for _, alias in ipairs(d.aliases or {}) do
            if alias == arg then return d end
        end
    end
end

local function printDungeon(d)
    ns.Print(("%s - %s"):format(color("title", ns.DungeonName(d)), L.LEVELS:format(d.minLevel, d.maxLevel)))
    if d.entrance and d.entrance.x then
        print("  " .. L.ENTRANCE:format(d.entrance.zone, d.entrance.x, d.entrance.y))
    end
    if d.entrance and d.entrance.note then
        print("  " .. L.ENTRANCE_NOTE:format(d.entrance.note))
    end
    for _, q in ipairs(d.quests) do printQuest(q) end
end

local function printPosition()
    local mapID = C_Map and C_Map.GetBestMapForUnit("player")
    local pos = mapID and C_Map.GetPlayerMapPosition(mapID, "player")
    if not pos then
        ns.Print(L.POS_NONE)
        return
    end
    local x, y = pos:GetXY()
    local info = C_Map.GetMapInfo(mapID)
    ns.Print(L.POS:format(info and info.name or "?", mapID, x * 100, y * 100))
end

-- IDs de las misiones del registro, para cargar o revisar datos.
local function printQuestLogIDs()
    local found = false
    for i = 1, C_QuestLog.GetNumQuestLogEntries() do
        local info = C_QuestLog.GetInfo(i)
        if info and not info.isHeader then
            if not found then ns.Print(L.IDS_TITLE) end
            found = true
            print(("  %s %s"):format(color("title", info.questID), info.title))
        end
    end
    if not found then ns.Print(L.IDS_NONE) end
end

ns.FindDungeon = findDungeon

local function printHelp()
    ns.Print(L.HELP_TITLE)
    print("  " .. L.HELP_TOGGLE)
    print("  " .. L.HELP_SHOW)
    print("  " .. L.HELP_LIST)
    print("  " .. L.HELP_CHAT)
    print("  " .. L.HELP_SEARCH)
    print("  " .. L.HELP_POS)
    print("  " .. L.HELP_IDS)
    print("  " .. L.HELP_MINIMAP)
    print("  " .. L.HELP_NOTIFY)
end

SLASH_DUNGEONADDON1 = "/da"
SLASH_DUNGEONADDON2 = "/dungeonaddon"
SlashCmdList.DUNGEONADDON = function(msg)
    local arg = strtrim(msg or ""):lower()
    local chatArg = arg:match("^chat%s+(.+)$")
    -- Cada comando acepta su nombre en español y en inglés.
    local searchArg = arg:match("^buscar%s+(.+)$") or arg:match("^search%s+(.+)$")
    if arg == "" then
        ns.UI:Toggle()
    elseif arg == "ayuda" or arg == "help" then
        printHelp()
    elseif arg == "lista" or arg == "list" then
        printDungeonList()
    elseif arg == "pos" then
        printPosition()
    elseif arg == "ids" then
        printQuestLogIDs()
    elseif arg == "minimapa" or arg == "minimap" then
        ns.ToggleMinimapButton()
    elseif arg == "avisos" or arg == "alerts" then
        ns.ToggleNotify()
    elseif searchArg then
        ns.UI:Search(searchArg)
    elseif chatArg then
        local d = findDungeon(chatArg)
        if d then printDungeon(d) else ns.Print(L.NOT_FOUND:format(chatArg)) end
    else
        local d = findDungeon(arg)
        if d then ns.UI:ShowDungeon(d.key) else ns.Print(L.NOT_FOUND:format(arg)) end
    end
end

---------------------------------------------------------------------------
-- Arranque
---------------------------------------------------------------------------

local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:SetScript("OnEvent", function(self, event, name)
    if name ~= ADDON then return end
    DungeonAddonDB = DungeonAddonDB or {}
    ns.db = DungeonAddonDB
    ns.db.filters = ns.db.filters or {}
    local defaults = { general = true, class = true, faction = true, mine = true, hideDone = false }
    for key, value in pairs(defaults) do
        if ns.db.filters[key] == nil then ns.db.filters[key] = value end
    end
    ns.CreateMinimapButton()
    ns.Print(L.LOADED)
    self:UnregisterEvent("ADDON_LOADED")
end)
