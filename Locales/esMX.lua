-- Textos de la interfaz (español latinoamericano).
-- Se usan para cualquier idioma del cliente mientras no haya otras traducciones.
local _, ns = ...

ns.L = {
    ADDON_NAME     = "DungeonAddon",
    LOADED         = "cargado. Escribe |cffffd100/da|r para ver los comandos.",

    HELP_TITLE     = "Comandos:",
    HELP_LIST      = "|cffffd100/da lista|r - muestra las dungeons disponibles",
    HELP_SHOW      = "|cffffd100/da <dungeon>|r - muestra las misiones de una dungeon (ej: /da dm)",
    HELP_POS       = "|cffffd100/da pos|r - muestra tu zona y coordenadas (para verificar datos)",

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
