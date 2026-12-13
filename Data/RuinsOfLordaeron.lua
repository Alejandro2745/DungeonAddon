-- Ruinas de Lordaeron - Claros de Tirisfal, arriba de Entrañas
-- Dungeon exclusiva de Forever (parche 1.60.1). Fuentes:
-- - warcraft.wiki.gg (páginas de cada misión): objetivos, niveles, NPCs y coordenadas.
-- - Method (wow-forever/dungeons/ruins-of-lordaeron): rango de niveles, de dónde salen
--   la Cresta, las Insignias y la Carta. Warcraft Tavern no tiene guía (404).
-- - `level` es el nivel de la misión según la wiki (21-22); Method dice 16. Según el
--   usuario, se pueden hacer desde el 16 en grupo de 5.
-- - Las misiones de Alianza las comprobó el usuario en el juego (verified = true).
-- - Las coordenadas son las de la wiki en los mapas de Forever. La entrada la comprobó
--   el usuario: es la puerta principal de Entrañas en Tirisfal; la dungeon está
--   apenas se entra, a la izquierda.
--
-- Jefes (orden de Method, no confirmado como orden de pelea): Witherfang, The Baron,
-- Viktor the Vile, The Abandoned, Bjork y Rath'mael (en la zona del cementerio).
local _, ns = ...

ns.RegisterDungeon{
    key = "rol",
    name = "Ruinas de Lordaeron",
    names = { enUS = "Ruins of Lordaeron" },
    aliases = { "ruinas de lordaeron", "ruinas", "lordaeron", "ruins of lordaeron" },
    -- Method dice 15-22; Rankedboost 15-20.
    minLevel = 15,
    maxLevel = 22,
    entrance = { npc = "Puerta de Entrañas (al entrar, a la izquierda)", zone = "Tirisfal Glades", x = 62.0, y = 64.7 },

    quests = {
        -- Alianza
        {
            id = 95250,
            title = "Abominable Creatures",
            level = 21,
            faction = "Alliance",
            giver = { npc = "Captain Truman", zone = "Ruinas de Lordaeron" },
            objectives = {
                { text = "Cabeza del Barón", where = "inside",
                  hint = "La suelta The Baron, en el Callejón del Rey" },
            },
            summary = "Captain Truman está dentro de la dungeon y recibe la cabeza ahí mismo. "
                .. "Recógela al entrar.",
            verified = true,
        },
        {
            id = 95189,
            title = "Crest of Lordaeron",
            level = 22,
            faction = "Alliance",
            startsFrom = { item = "Cresta de Lordaeron", zone = "Ruinas de Lordaeron" },
            turnIn = { npc = "Lady Dena Kennedy", zone = "Stormwind", x = 68.5, y = 28.2 },
            objectives = {
                { text = "Encontrar la Cresta de Lordaeron", where = "inside",
                  hint = "Aparece en un lugar al azar: tras una puerta cerca del Barón, en un cuarto en la ruta de Bjork o al final de los techos con gárgolas" },
                { text = "Llevarla a Lady Dena Kennedy", where = "elsewhere", hint = "Stormwind" },
            },
            summary = "La cresta inicia la misión. Las coordenadas de Stormwind son del mapa "
                .. "de Forever según la wiki.",
            verified = true,
        },
        {
            id = 95195,
            title = "Bloodied Insignia",
            level = 22,
            faction = "Alliance",
            startsFrom = { item = "Insignia ensangrentada", zone = "Ruinas de Lordaeron" },
            turnIn = { npc = "General Marcus Jonathan", zone = "Stormwind", x = 69.1, y = 82.7 },
            objectives = {
                { text = "10 Insignias ensangrentadas", where = "inside",
                  hint = "Las sueltan los Esqueletos (según Method)" },
            },
            summary = "La primera insignia inicia la misión. Se entrega en Stormwind.",
            verified = true,
        },
        {
            id = 92415,
            title = "Remember That I Love You",
            level = 22,
            faction = "Alliance",
            startsFrom = { item = "Papel arrugado", zone = "Ruinas de Lordaeron" },
            turnIn = { npc = "Orphan Matron Nightingale", zone = "Stormwind", x = 56.3, y = 54.0 },
            chain = { 92415, 95161 },
            chainSteps = {
                [95161] = { npc = "Orphan Matron Nightingale", zone = "Stormwind", x = 56.3, y = 54.0,
                            note = "Llévale la carta a Avette Fellwood (Avette Bosquevil), en Villa Oscura, Bosque del Ocaso (73.0, 44.5)" },
            },
            objectives = {
                { text = "Llevar la Carta manchada de sangre a la Matrona Nightingale", where = "elsewhere",
                  hint = "Stormwind" },
            },
            summary = "La carta está cerca de Rath'mael (Method). Sigue con una segunda parte "
                .. "(95161) que se entrega a Avette Fellwood en Villa Oscura, Bosque del Ocaso (73.0, 44.5). "
                .. "La wiki no muestra más partes después.",
            verified = true,
        },

        -- Horda
        {
            id = 92422,
            title = "The Wrath of Rath'mael",
            level = 22,
            faction = "Horde",
            giver = { npc = "Deathguard Kristof", zone = "Tirisfal Glades", x = 65.2, y = 60.2 },
            objectives = {
                { text = "Matar a Rath'mael", where = "inside", hint = "El último jefe, en la zona del cementerio" },
            },
            summary = "Kristof está en Rémol (Brill). Viene después de Rear Guard Patrol y su "
                .. "versión de Forever (sin ID confirmado).",
            verified = false,
        },
        {
            id = 92401,
            title = "A Frightened Request",
            level = 22,
            faction = "Horde",
            giver = { npc = "Tabitha Heartweaver", zone = "Silverpine Forest", x = 44.4, y = 42.8 },
            objectives = {
                { text = "Averiguar qué pasó con Edward Heartweaver", where = "inside",
                  hint = "Edward está en la zona del cementerio, con Rath'mael" },
            },
            summary = "Las fuentes no dicen exactamente qué completa el objetivo; probablemente "
                .. "hablar con Edward o encontrarlo.",
            verified = false,
        },
        {
            id = 92421,
            title = "Light's Justice",
            level = 22,
            faction = "Horde",
            giver = { npc = "Morbin Lightbane", zone = "Undercity", x = 57.8, y = 88.2 },
            objectives = {
                { text = "25 Extremidades intactas", where = "inside",
                  hint = "Dentro de las Ruinas; las fuentes no dicen qué enemigos las sueltan" },
            },
            summary = "Morbin está en Entrañas.",
            verified = false,
        },
        {
            id = 95216,
            title = "The New Plague",
            level = 22,
            faction = "Horde",
            giver = { npc = "Theodore Griffs", zone = "Undercity", x = 46.6, y = 71.8 },
            objectives = {
                { text = "Cepa altamente tóxica", where = "inside", hint = "La suelta Witherfang" },
            },
            summary = "Viene después de las tres partes de A Recipe For Death (la primera, ID "
                .. "447, en Tirisfal).",
            verified = false,
        },
        {
            id = 97288,
            title = "Unending Torment",
            level = 21,
            faction = "Horde",
            startsFrom = { item = "Cabeza abominable", zone = "Ruinas de Lordaeron" },
            turnIn = { npc = "Master Apothecary Faranell", zone = "Undercity", x = 48.4, y = 69.4 },
            chain = { 97288, 97289, 97290, 97291, 97292 },
            chainSteps = {
                [97289] = { npc = "Master Apothecary Faranell", zone = "Undercity", x = 48.4, y = 69.4,
                            note = "Se entrega a la Abominación inacabada, cerca de Faranell" },
                [97290] = { npc = "Unfinished Abomination", zone = "Undercity", x = 45.9, y = 61.8,
                            note = "Vuelve con Faranell" },
                [97291] = { npc = "Master Apothecary Faranell", zone = "Undercity", x = 48.4, y = 69.4,
                            note = "Saca la Blisterweed de la maceta detrás de Martha Alliestar" },
                [97292] = { npc = "Master Apothecary Faranell", zone = "Undercity", x = 48.4, y = 69.4,
                            note = "Usa el Hissing Serum junto al gusano del piso de arriba" },
            },
            objectives = {
                { text = "Llevar la Cabeza abominable al Maestro boticario Faranell", where = "elsewhere",
                  hint = "Entrañas" },
            },
            summary = "La cabeza la suelta The Baron. Es la primera de una cadena de 5 partes "
                .. "(97288 a 97292, según la guía RestedXP de Forever). Pide nivel 15 desde una corrección del 6 de "
                .. "noviembre.",
            verified = false,
        },
        {
            id = 95204,
            title = "Crest of Lordaeron",
            level = 22,
            faction = "Horde",
            startsFrom = { item = "Cresta de Lordaeron", zone = "Ruinas de Lordaeron" },
            turnIn = { npc = "Oran Snakewrithe", zone = "Undercity", x = 73.4, y = 32.4 },
            objectives = {
                { text = "Encontrar la Cresta de Lordaeron", where = "inside",
                  hint = "Aparece en un lugar al azar: tras una puerta cerca del Barón, en un cuarto en la ruta de Bjork o al final de los techos con gárgolas" },
                { text = "Llevarla a Oran Snakewrithe", where = "elsewhere", hint = "Entrañas" },
            },
            summary = "La cresta inicia la misión.",
            verified = false,
        },
    },
}
