-- Textos de la interfaz en inglés. Se usan cuando el cliente NO está en español
-- (esMX o esES): reemplazan los de esMX.lua, que se carga antes. Una clave que
-- falte aquí se queda en español.
-- Los datos de las dungeons (resúmenes, pistas, objetivos) siguen en español.
local _, ns = ...

local locale = GetLocale and GetLocale() or "enUS"
if locale:sub(1, 2) == "es" then return end

local en = {
    ADDON_NAME     = "Dungeon Briefing",
    LOADED         = "loaded. |cffffd100/da|r opens the window, |cffffd100/da help|r lists the commands.",

    HELP_TITLE     = "Commands:",
    HELP_TOGGLE    = "|cffffd100/da|r - open or close the window",
    HELP_SHOW      = "|cffffd100/da <dungeon>|r - open the window on that dungeon (e.g. /da dm)",
    HELP_LIST      = "|cffffd100/da list|r - list the dungeons in chat",
    HELP_CHAT      = "|cffffd100/da chat <dungeon>|r - show the quests in chat",
    HELP_SEARCH    = "|cffffd100/da search <text>|r - search all dungeons",
    HELP_MINIMAP   = "|cffffd100/da minimap|r - show or hide the minimap button",
    HELP_NOTIFY    = "|cffffd100/da alerts|r - turn the quest accept alert on or off",
    HELP_POS       = "|cffffd100/da pos|r - show your zone and coordinates (to check data)",
    HELP_IDS       = "|cffffd100/da ids|r - show the ID of each quest in your log",

    -- Ventana
    WINDOW_TITLE   = "Dungeon Briefing - Dungeon quests",
    SELECT_DUNGEON = "Choose a dungeon from the list.",
    FILTERS        = "Show:",
    NO_QUESTS      = "No quests match these filters.",
    QUEST_COUNT    = "%d quests",
    OBJECTIVES_AT  = "Objectives:",
    STARTS_AT      = "Pick up:",
    CLICK_HINT     = "Click a quest to see how to do it.",

    -- Ficha de misión
    BACK           = "< Back",
    SEC_START      = "How to get it",
    SEC_CHAIN      = "Quest chain",
    SEC_OBJECTIVES = "Objectives",
    SEC_TURNIN     = "Turn in",
    SEC_SUMMARY    = "How to complete it",
    NPC_IN         = "%s, in %s",
    STARTS_ITEM    = "Starts from the item %s (%s). Right-click it.",
    CHAIN_THIS     = "(this quest)",
    CHAIN_CLICK    = "Click a step to see where to get it.",
    CHAIN_NEXT     = "<- you are here",
    STEP_GIVER     = "Given by: %s - %s",
    STEP_NO_DATA   = "No data yet on who gives this step.",
    MAP_STEP       = "Mark on map",
    STATUS_LINE    = "Status: %s",

    -- Estado del personaje
    FILTER_MINE      = "Only my class and faction",
    FILTER_HIDE_DONE = "Hide completed",
    STATUS_DONE      = "Completed",
    STATUS_ACTIVE    = "In your quest log",
    STATUS_LOCKED    = "Previous quest missing",
    STATUS_AVAILABLE = "Available",
    STATUS_NOT_FOR_YOU = "Not for your character",
    TAG_DONE         = "(done)",
    TAG_ACTIVE       = "(in quest log)",
    TAG_TODO         = "(to do)",
    DONE_COUNT       = "%d/%d done",

    -- Mapa
    MAP_ENTRANCE     = "Mark entrance",
    ENTRANCE_HELP    = "How to enter",
    MAP_GIVER        = "Mark quest giver",
    MAP_TURNIN       = "Mark turn-in",
    WAYPOINT_SET     = "Waypoint set: %s - %s (%.1f, %.1f)",
    WAYPOINT_NO_MAP  = "Unknown map for \"%s\". Use /da pos there and report the map number.",
    WAYPOINT_FAILED  = "The game does not allow waypoints in %s.",

    -- Buscador
    SEARCH_HINT      = "Search quest, NPC, item...",
    SEARCH_RESULTS   = "Results for \"%s\"",
    SEARCH_COUNT     = "%d quests found across all dungeons",

    -- Minimapa
    MINIMAP_TIP_LEFT = "Click: open or close",
    MINIMAP_TIP_DRAG = "Drag: move the button",
    MINIMAP_SHOWN    = "Minimap button shown.",
    MINIMAP_HIDDEN   = "Minimap button hidden. Use /da minimap to show it.",

    -- Avisos
    NOTIFY_QUEST     = "You accepted a quest for %s: %s",
    NOTIFY_MORE      = "Type |cffffd100/da %s|r to see the full details.",
    NOTIFY_ON        = "Quest accept alerts: on.",
    NOTIFY_OFF       = "Quest accept alerts: off.",

    DUNGEONS       = "Dungeons:",
    LEVELS         = "Levels %d-%d",
    ENTRANCE       = "Entrance: %s (%.1f, %.1f)",
    ENTRANCE_NOTE  = "How to enter: %s",
    NOT_FOUND      = "Dungeon \"%s\" not found. Use /da list.",

    CAT_GENERAL    = "General",
    CAT_CLASS      = "Class",
    CAT_FACTION    = "Faction",

    QUEST_LEVEL    = "Lv %d",
    GIVER          = "Given by: %s - %s",
    TURN_IN        = "Turn in to: %s - %s",
    COORDS         = " (%.1f, %.1f)",
    IDS_TITLE      = "Quests in your log (ID and name):",
    IDS_NONE       = "Your quest log is empty.",
    STARTS_FROM    = "Starts from: %s",
    SUMMARY        = "Summary: %s",
    UNVERIFIED     = "(data not verified in WoW Forever)",

    WHERE_INSIDE   = "INSIDE",
    WHERE_OUTSIDE  = "OUTSIDE",
    WHERE_SPLIT    = "INSIDE AND OUTSIDE",
    WHERE_OR       = "OR",
    WHERE_ELSEWHERE = "ELSEWHERE",

    ALLIANCE       = "Alliance",
    HORDE          = "Horde",
    ONLY_FACTION   = "%s only",

    POS            = "Zone: %s (map %d) - %.1f, %.1f",
    POS_NONE       = "No coordinates available here (the game gives none inside instances).",

    DATA_WARNING   = "Data warning: %s",
}

for key, text in pairs(en) do ns.L[key] = text end
