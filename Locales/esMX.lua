-- Textos de la interfaz (español latinoamericano).
-- Se usan para cualquier idioma del cliente mientras no haya otras traducciones.
local _, ns = ...

ns.L = {
    ADDON_NAME     = "DungeonAddon",
    LOADED         = "cargado. |cffffd100/da|r abre la ventana, |cffffd100/da ayuda|r muestra los comandos.",

    HELP_TITLE     = "Comandos:",
    HELP_TOGGLE    = "|cffffd100/da|r - abre o cierra la ventana",
    HELP_SHOW      = "|cffffd100/da <dungeon>|r - abre la ventana en esa dungeon (ej: /da dm)",
    HELP_LIST      = "|cffffd100/da lista|r - lista las dungeons en el chat",
    HELP_CHAT      = "|cffffd100/da chat <dungeon>|r - muestra las misiones en el chat",
    HELP_POS       = "|cffffd100/da pos|r - muestra tu zona y coordenadas (para verificar datos)",

    -- Ventana
    WINDOW_TITLE   = "DungeonAddon - Misiones de dungeons",
    SELECT_DUNGEON = "Elige una dungeon de la lista.",
    FILTERS        = "Mostrar:",
    NO_QUESTS      = "No hay misiones con estos filtros.",
    QUEST_COUNT    = "%d misiones",
    OBJECTIVES_AT  = "Objetivos:",
    CLICK_HINT     = "Haz clic en una misión para ver cómo hacerla.",

    -- Ficha de misión
    BACK           = "< Volver",
    SEC_START      = "Cómo conseguirla",
    SEC_PREREQ     = "Antes necesitas completar",
    SEC_CHAIN      = "Cadena de misiones",
    SEC_OBJECTIVES = "Objetivos",
    SEC_TURNIN     = "Entrega",
    SEC_SUMMARY    = "Cómo completarla",
    NPC_IN         = "%s, en %s",
    STARTS_ITEM    = "Empieza con el objeto %s (%s). Haz clic derecho sobre él.",
    CHAIN_THIS     = "(esta misión)",
    CHAIN_STEP_OF  = "(paso %d de la cadena)",
    STATUS_LINE    = "Estado: %s",

    -- Estado del personaje
    FILTER_MINE      = "Solo para mi clase y facción",
    FILTER_HIDE_DONE = "Ocultar completadas",
    STATUS_DONE      = "Completada",
    STATUS_ACTIVE    = "En tu registro",
    STATUS_LOCKED    = "Falta la misión previa",
    STATUS_AVAILABLE = "Disponible",
    STATUS_NOT_FOR_YOU = "No es para tu personaje",
    TAG_DONE         = "(hecha)",
    TAG_ACTIVE       = "(en tu registro)",
    TAG_TODO         = "(pendiente)",
    DONE_COUNT       = "%d/%d hechas",

    DUNGEONS       = "Dungeons:",
    LEVELS         = "Niveles %d-%d",
    ENTRANCE       = "Entrada: %s (%.1f, %.1f)",
    NOT_FOUND      = "No encontré la dungeon \"%s\". Usa /da lista.",

    CAT_GENERAL    = "General",
    CAT_CLASS      = "Clase",
    CAT_FACTION    = "Facción",

    QUEST_LEVEL    = "Nv %d",
    GIVER          = "La da: %s - %s",
    TURN_IN        = "Se entrega a: %s - %s",
    COORDS         = " (%.1f, %.1f)",
    PREREQ         = "Requiere: %s",
    STARTS_FROM    = "Se obtiene de: %s",
    SUMMARY        = "Resumen: %s",
    UNVERIFIED     = "(datos sin verificar en WoW Forever)",

    WHERE_INSIDE   = "DENTRO",
    WHERE_OUTSIDE  = "AFUERA",
    WHERE_BOTH     = "DENTRO Y AFUERA",
    WHERE_ELSEWHERE = "OTRA ZONA",

    ALLIANCE       = "Alianza",
    HORDE          = "Horda",

    POS            = "Zona: %s (mapa %d) - %.1f, %.1f",
    POS_NONE       = "No hay coordenadas disponibles aquí (dentro de instancias el juego no las da).",

    DATA_WARNING   = "Aviso de datos: %s",
}
