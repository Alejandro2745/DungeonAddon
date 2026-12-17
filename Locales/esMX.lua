-- Textos de la interfaz (español latinoamericano).
-- Son la base: en un cliente que no esté en español, enUS.lua los reemplaza.
local _, ns = ...

ns.L = {
    ADDON_NAME     = "Dungeon Briefing",
    LOADED         = "cargado. |cffffd100/da|r abre la ventana, |cffffd100/da ayuda|r muestra los comandos.",

    HELP_TITLE     = "Comandos:",
    HELP_TOGGLE    = "|cffffd100/da|r - abre o cierra la ventana",
    HELP_SHOW      = "|cffffd100/da <dungeon>|r - abre la ventana en esa dungeon (ej: /da dm)",
    HELP_LIST      = "|cffffd100/da lista|r - lista las dungeons en el chat",
    HELP_CHAT      = "|cffffd100/da chat <dungeon>|r - muestra las misiones en el chat",
    HELP_SEARCH    = "|cffffd100/da buscar <texto>|r - busca en todas las dungeons",
    HELP_MINIMAP   = "|cffffd100/da minimapa|r - muestra u oculta el botón del minimapa",
    HELP_NOTIFY    = "|cffffd100/da avisos|r - activa o desactiva el aviso al aceptar misiones",
    HELP_POS       = "|cffffd100/da pos|r - muestra tu zona y coordenadas (para verificar datos)",
    HELP_IDS       = "|cffffd100/da ids|r - muestra el ID de cada misión de tu registro",

    -- Ventana
    WINDOW_TITLE   = "Dungeon Briefing - Misiones de dungeons",
    SELECT_DUNGEON = "Elige una dungeon de la lista.",
    FILTERS        = "Mostrar:",
    NO_QUESTS      = "No hay misiones con estos filtros.",
    QUEST_COUNT    = "%d misiones",
    OBJECTIVES_AT  = "Objetivos:",
    STARTS_AT      = "Se consigue:",
    CLICK_HINT     = "Haz clic en una misión para ver cómo hacerla.",

    -- Ficha de misión
    BACK           = "< Volver",
    SEC_START      = "Cómo conseguirla",
    SEC_CHAIN      = "Cadena de misiones",
    SEC_OBJECTIVES = "Objetivos",
    SEC_TURNIN     = "Entrega",
    SEC_SUMMARY    = "Cómo completarla",
    NPC_IN         = "%s, en %s",
    STARTS_ITEM    = "Empieza con el objeto %s (%s). Haz clic derecho sobre él.",
    CHAIN_THIS     = "(esta misión)",
    CHAIN_CLICK    = "Haz clic en un paso para ver dónde se consigue.",
    CHAIN_NEXT     = "<- te toca",
    STEP_GIVER     = "La da: %s - %s",
    STEP_NO_DATA   = "Todavía no hay datos de quién da este paso.",
    MAP_STEP       = "Marcar en el mapa",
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

    -- Mapa
    MAP_ENTRANCE     = "Marcar entrada",
    ENTRANCE_HELP    = "Cómo entrar",
    MAP_GIVER        = "Marcar quién la da",
    MAP_TURNIN       = "Marcar entrega",
    WAYPOINT_SET     = "Punto marcado: %s - %s (%.1f, %.1f)",
    WAYPOINT_NO_MAP  = "No conozco el mapa de \"%s\". Usa /da pos ahí y avísame el número de mapa.",
    WAYPOINT_FAILED  = "El juego no permite marcar puntos en %s.",

    -- Buscador
    SEARCH_HINT      = "Buscar misión, NPC, objeto...",
    SEARCH_RESULTS   = "Resultados para \"%s\"",
    SEARCH_COUNT     = "%d misiones encontradas en todas las dungeons",

    -- Minimapa
    MINIMAP_TIP_LEFT = "Clic: abrir o cerrar",
    MINIMAP_TIP_DRAG = "Arrastrar: mover el botón",
    MINIMAP_SHOWN    = "Botón del minimapa visible.",
    MINIMAP_HIDDEN   = "Botón del minimapa oculto. Usa /da minimapa para mostrarlo.",

    -- Avisos
    NOTIFY_QUEST     = "Aceptaste una misión de %s: %s",
    NOTIFY_MORE      = "Escribe |cffffd100/da %s|r para ver la ficha completa.",
    NOTIFY_ON        = "Avisos al aceptar misiones: activados.",
    NOTIFY_OFF       = "Avisos al aceptar misiones: desactivados.",

    DUNGEONS       = "Dungeons:",
    LEVELS         = "Niveles %d-%d",
    ENTRANCE       = "Entrada: %s (%.1f, %.1f)",
    ENTRANCE_NOTE  = "Cómo entrar: %s",
    NOT_FOUND      = "No encontré la dungeon \"%s\". Usa /da lista.",

    CAT_GENERAL    = "General",
    CAT_CLASS      = "Clase",
    CAT_FACTION    = "Facción",

    QUEST_LEVEL    = "Nv %d",
    GIVER          = "La da: %s - %s",
    TURN_IN        = "Se entrega a: %s - %s",
    COORDS         = " (%.1f, %.1f)",
    IDS_TITLE      = "Misiones de tu registro (ID y nombre):",
    IDS_NONE       = "No tienes misiones en el registro.",
    STARTS_FROM    = "Se obtiene de: %s",
    SUMMARY        = "Resumen: %s",
    UNVERIFIED     = "(datos sin verificar en WoW Forever)",

    WHERE_INSIDE   = "DENTRO",
    WHERE_OUTSIDE  = "AFUERA",
    WHERE_SPLIT    = "DENTRO Y AFUERA",
    WHERE_OR       = "O",
    WHERE_ELSEWHERE = "OTRA ZONA",

    ALLIANCE       = "Alianza",
    HORDE          = "Horda",
    ONLY_FACTION   = "Solo %s",

    POS            = "Zona: %s (mapa %d) - %.1f, %.1f",
    POS_NONE       = "No hay coordenadas disponibles aquí (dentro de instancias el juego no las da).",

    DATA_WARNING   = "Aviso de datos: %s",
}
