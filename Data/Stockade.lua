-- Las Mazmorras de Ventormenta (The Stockade) - Stormwind
-- Fuentes de Forever: Warcraft Tavern (the-stockade-quests y the-stockade; IDs de
-- forever.warcraftdb.com) y Method (IDs iguales). Warcraft Tavern dice que las
-- misiones no cambiaron respecto a Classic, salvo las recompensas.
-- - Solo hay misiones de Alianza.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Entrada: (51, 68), comprobada en el juego (Warcraft Tavern daba 42, 58).
--
-- Jefes: Targorr the Dread al principio; por el pasillo izquierdo Dextren Ward (y el
-- raro Bruegal Ironknuckle); por el derecho Kam Deepfury y Hamhock; Bazil Thredd al
-- final (las fuentes no coinciden en si el último es Bazil o Dextren).
local _, ns = ...

ns.RegisterDungeon{
    key = "stocks",
    name = "Las Mazmorras de Ventormenta",
    names = { enUS = "The Stockade" },
    aliases = { "mazmorras de ventormenta", "las mazmorras", "mazmorras", "stockade",
                "the stockade", "stocks" },
    minLevel = 24,
    maxLevel = 32,
    faction = "Alliance",  -- la entrada está dentro de Ventormenta
    entrance = { npc = "Canales, cerca del Barrio de los Magos", zone = "Stormwind", x = 51.0, y = 68.0 },

    quests = {
        {
            id = 387,
            title = "Quell The Uprising",
            level = 26,
            faction = "Alliance",
            giver = { npc = "Warden Thelwater", zone = "Stormwind", x = 51.5, y = 69.4, where = "outside" },
            objectives = {
                { text = "Matar 10 Defias Prisoner", where = "inside" },
                { text = "Matar 8 Defias Convict", where = "inside" },
                { text = "Matar 8 Defias Insurgent", where = "inside" },
            },
            summary = "Thelwater está justo afuera de la entrada, en Stormwind. Se completa "
                .. "sola mientras limpias. Se puede compartir.",
            verified = false,
        },
        {
            id = 388,
            title = "The Color of Blood",
            level = 26,
            faction = "Alliance",
            giver = { npc = "Nikova Raskol", zone = "Stormwind", x = 76.4, y = 63.7 },
            objectives = {
                { text = "10 Pañuelos de lana rojos", where = "inside",
                  hint = "Los sueltan los Defias de adentro (Method solo los da en Dextren Ward y Bazil Thredd)" },
            },
            summary = "Nikova patrulla el Casco Antiguo de Stormwind; la coordenada es solo un punto de su recorrido. Se puede compartir.",
            verified = false,
        },
        {
            id = 386,
            title = "What Comes Around...",
            level = 25,
            faction = "Alliance",
            giver = { npc = "Guard Berton", zone = "Redridge", x = 21.2, y = 46.6 },
            objectives = {
                { text = "Cabeza de Targorr", where = "inside", hint = "La suelta Targorr the Dread, al principio" },
            },
            summary = "Berton está en Lakeshire (Montañas Crestagrana). Se puede compartir.",
            verified = false,
        },
        {
            id = 377,
            title = "Crime and Punishment",
            level = 26,
            faction = "Alliance",
            giver = { npc = "Councilman Millstipe", zone = "Duskwood", x = 71.9, y = 47.8 },
            objectives = {
                { text = "Mano de Dextren Ward", where = "inside",
                  hint = "La suelta Dextren Ward, al fondo del pasillo izquierdo" },
            },
            summary = "Millstipe está en Villa Oscura (Bosque del Ocaso). Se puede compartir.",
            verified = false,
        },
        {
            id = 378,
            title = "The Fury Runs Deep",
            level = 27,
            faction = "Alliance",
            giver = { npc = "Motley Garmason", zone = "Wetlands", x = 49.7, y = 18.2 },
            prereq = { 303 },
            chain = { 303, 378 },
            chainSteps = {
                [303] = { npc = "Motley Garmason", zone = "Wetlands", x = 49.7, y = 18.2, note = "The Dark Iron War, en Dun Modr" },
            },
            objectives = {
                { text = "Cabeza de Deepfury", where = "inside",
                  hint = "La suelta Kam Deepfury, en una de las celdas del pasillo derecho" },
            },
            summary = "Motley está en Dun Modr (Los Humedales). Method pide nivel 22. "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 391,
            title = "The Stockade Riots",
            level = 29,
            faction = "Alliance",
            giver = { npc = "Warden Thelwater", zone = "Stormwind", x = 51.5, y = 69.4, where = "outside" },
            prereq = { 389 },
            chain = { 373, 389, 391 },
            chainSteps = {
                [373] = { item = "Una carta sin enviar (la suelta Edwin VanCleef)",
                          zone = "Las Minas de la Muerte",
                          note = "The Unsent Letter: llévasela a Baros Alexston" },
                [389] = { npc = "Baros Alexston", zone = "Stormwind", x = 57.7, y = 47.9,
                          note = "Bazil Thredd: ve con Warden Thelwater, afuera de la entrada" },
            },
            objectives = {
                { text = "Cabeza de Bazil Thredd", where = "inside", hint = "La suelta Bazil Thredd" },
            },
            summary = "Viene de The Unsent Letter (la carta que suelta VanCleef en Las Minas de "
                .. "la Muerte): Baros Alexston, en la Plaza de la Catedral, da Bazil Thredd "
                .. "(389), que te manda con Thelwater, justo afuera de la entrada. La cadena sigue en Stormwind. "
                .. "Method pide nivel 18. No se puede compartir.",
            verified = false,
        },
    },
}
