-- Bastión Faucenegra (Blackmaw Hold) - Azshara, frontera con Cuna del Invierno
-- Dungeon exclusiva de Forever. Fuentes: Warcraft Tavern (blackmaw-hold-quests y
-- blackmaw-hold), Method, warcraft.wiki.gg (Blackmaw_Hold_(instance)) y Wowhead Forever
-- (todos los IDs existen).
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Coordenadas de Warcraft Tavern (las otras fuentes no dan).
-- - Blackmaw Pouches: Warcraft Tavern da 96246 en el texto y 97327 en la tabla; se usa
--   97327, que coincide con Method y con el texto de Wowhead (Ekkal).
-- - Feeding Time!: Wowhead describe cuernos de sátiro, pero su objeto requerido y las
--   guías dicen Carne infectada de vil.
--
-- Jefes: Impaan the Imprisoner (afuera, en el Pico Profanado), Withermaw (Gruta
-- Purulenta), Bonesnout the Unbroken (Matorral de Bonesnout), Unbound Spirit (pasaje
-- del sur, opcional), Elder Shaman Bloodmane, Blackmaw Behemoth con Clawbert y Varrox
-- Bleakhoof (por el pozo brillante detrás del Behemoth). Raros: Mopes, Tunnelweb
-- Matriarch, Moontouched Wanderer, Gortek the Apprentice y Sabella No-Eyes.
local _, ns = ...

local IN = "Bastión Faucenegra"

ns.RegisterDungeon{
    key = "faucenegra",
    name = "Bastión Faucenegra",
    names = { enUS = "Blackmaw Hold" },
    aliases = { "bastion faucenegra", "faucenegra", "blackmaw hold", "blackmaw", "bmh" },
    minLevel = 55,
    maxLevel = 60,
    entrance = { npc = "Túnel furbolg", zone = "Azshara", x = 38.7, y = 33.4,
                 note = "La entrada es un túnel furbolg del norte de Azshara, al oeste del Bastión "
                     .. "Fauces de Madera; el portal en sí queda en el mapa de Cuna del Invierno "
                     .. "(66.6, 84.4). No hace falta llave. La primera parte (Impaan, Withermaw, "
                     .. "Bonesnout) es al aire libre, antes de cruzar el puente colgante al Bastión." },

    quests = {
        -- General (ambas facciones)
        {
            id = 92065,
            title = "Blackmaw Reclamation",
            level = 60,
            giver = { npc = "Gatekeeper Rageroar", zone = "Azshara", x = 42.1, y = 20.2 },
            prereq = { 86814 },
            chain = { 86752, 86791, 86777, 86797, 86798, 87346, 86814, 92065 },
            chainSteps = {
                [86752] = { npc = "Gatekeeper Rageroar", zone = "Azshara", x = 42.1, y = 20.2,
                            note = "Report to Rageroar: preséntate en Ursolan" },
                [86791] = { npc = "Gatekeeper Rageroar", zone = "Azshara", x = 42.1, y = 20.2,
                            note = "Missing Blackmaw Scouts: busca a los exploradores cerca de los campamentos Legashi, al este de Ursolan" },
                [86777] = { npc = "Korsa", zone = "Azshara", x = 63.0, y = 21.4,
                            note = "Una de tres: Master Feardred (su amuleto), Thinning Their Forces (6 Hellraiser, 4 Soulstealer, 2 Blackguard) o Later, Satyr (rescatar a Graal)" },
                [86797] = { npc = "Korsa", zone = "Azshara", x = 63.0, y = 21.4, note = "Return to Rageroar" },
                [86798] = { npc = "Gatekeeper Rageroar", zone = "Azshara", x = 42.1, y = 20.2,
                            note = "Timbermaw Reinforcements: habla con Gorn One Eye en el Bastión Fauces de Madera" },
                [87346] = { npc = "Gorn One Eye", zone = "Felwood", x = 65.2, y = 2.7,
                            note = "Chieftain Bloodmaw: mátalo en la Aldea Zarpaleo y lleva su maza" },
                [86814] = { npc = "Gorn One Eye", zone = "Felwood", x = 65.2, y = 2.7,
                            note = "Blackmaw Counter-Offensive: planta el estandarte en el Bastión Legashi y mata al Príncipe Halanox" },
            },
            objectives = {
                { text = "Cabeza de Varrox Bleakhoof", where = "inside", hint = "El último jefe" },
            },
            summary = "Rageroar está en Ursolan. Pide reputación Neutral con los Fauces de "
                .. "Madera. Se puede compartir.",
            verified = false,
        },
        {
            id = 92069,
            title = "Claws That Rend, Tusks that Gore",
            level = 58,
            giver = { npc = "Ogtinc", zone = "Azshara", x = 42.4, y = 42.7 },
            objectives = {
                { text = "Garras del Gran Oso", where = "inside", hint = "Las suelta Withermaw (Gruta Purulenta, al aire libre)" },
                { text = "Colmillos del Inquebrantable", where = "inside", hint = "Los suelta Bonesnout the Unbroken" },
            },
            summary = "Ogtinc está cerca de las Ruinas de Eldarath. Se puede compartir.",
            verified = false,
        },
        {
            id = 92066,
            title = "The Twin Bears",
            level = 55,
            giver = { npc = "Lorekeeper Nok", zone = "Azshara", x = 41.4, y = 20.0 },
            objectives = {
                { text = "Tótem de Ursoc", where = "inside", hint = "Justo afuera de la arena del Blackmaw Behemoth" },
                { text = "Tótem de Ursol", where = "inside", hint = "En la sala de Elder Shaman Bloodmane" },
            },
            summary = "Nok está en Ursolan. Pide reputación Neutral con los Fauces de Madera. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 92070,
            title = "A Lost Memento",
            level = 55,
            startsFrom = { item = "Collar con amuleto de plumas", zone = IN },
            turnIn = { npc = "Unele", zone = "Azshara", x = 43.2, y = 18.1 },
            objectives = {
                { text = "Encontrar a la dueña del collar", where = "outside", hint = "Unele, en Ursolan" },
            },
            summary = "El collar lo sueltan sátiros y diablillos según Warcraft Tavern, o "
                .. "Impaan y Varrox según Method. No se puede compartir.",
            verified = false,
        },
        {
            id = 97327,
            title = "Blackmaw Pouches",
            level = 60,
            giver = { npc = "Ekkal", zone = "Azshara", x = 41.9, y = 38.9 },
            objectives = {
                { text = "5 Bolsas Faucenegra", where = "inside", hint = "Las sueltan los enemigos y jefes de adentro" },
            },
            summary = "Ekkal está en las Ruinas de Eldarath. Después se repite para subir "
                .. "reputación con los Fauces de Madera. No se puede compartir.",
            verified = false,
        },
        {
            id = 92067,
            title = "Feeding Time!",
            level = 55,
            giver = { npc = "Flesh-Eating Lasher", zone = IN },
            objectives = {
                { text = "Carne infectada de vil", where = "inside", hint = "La sueltan los enemigos de la dungeon" },
            },
            summary = "El Lasher está junto al estanque entre las salas de Bloodmane y del "
                .. "Behemoth. Repetible: da vainas con hierbas y a veces la mascota Wilted Lashling.",
            verified = false,
        },

        -- Alianza
        {
            id = 92344,
            title = "Get to the Roots of It",
            level = 55,
            faction = "Alliance",
            giver = { npc = "Mathrengyl Bearwalker", zone = "Darnassus", x = 35.3, y = 8.4 },
            prereq = { 92345 },
            chain = { 92345, 92344 },
            chainSteps = {
                [92345] = { npc = "Commander Truesong", zone = "Azshara", x = 11.8, y = 78.3,
                            note = "Beneath Nordrassil: ve con Mathrengyl al Enclave Cenarion" },
            },
            objectives = {
                { text = "10 Hongos de raíz de Nordrassil", where = "inside", hint = "Crecen en la gran cueva del pueblo furbolg" },
            },
            summary = "Mathrengyl está en el Enclave Cenarion.",
            verified = false,
        },
        {
            id = 97173,
            title = "Blackmaw Magic",
            level = 59,
            faction = "Alliance",
            giver = { npc = "Archmage Timear", zone = "Dalaran", x = 15.4, y = 73.9 },
            objectives = {
                { text = "Tótem ritual Faucenegra", where = "inside", hint = "Lo suelta Elder Shaman Bloodmane" },
            },
            summary = "Timear está en Dalaran (Montañas de Alterac).",
            verified = false,
        },

        -- Horda
        {
            id = 92343,
            title = "Get to the Roots of It",
            level = 55,
            faction = "Horde",
            giver = { npc = "Nara Wildmane", zone = "Thunder Bluff", x = 75.7, y = 31.0 },
            prereq = { 92346 },
            chain = { 92346, 92343 },
            chainSteps = {
                [92346] = { npc = "Jediga", zone = "Azshara", x = 22.5, y = 51.5,
                            note = "Beneath Nordrassil: ve con Nara Wildmane a la Cima de los Ancestros" },
            },
            objectives = {
                { text = "10 Hongos de raíz de Nordrassil", where = "inside", hint = "Crecen en la gran cueva del pueblo furbolg" },
            },
            summary = "Nara está en la Cima de los Ancestros.",
            verified = false,
        },
        {
            id = 97198,
            title = "Blackmaw Magic",
            level = 59,
            faction = "Horde",
            giver = { npc = "Muln Earthfury", zone = "Mulgore", x = 33.4, y = 22.5 },
            objectives = {
                { text = "Tótem ritual Faucenegra", where = "inside", hint = "Lo suelta Elder Shaman Bloodmane" },
            },
            summary = "Muln está en la Meseta Vigía del Cielo.",
            verified = false,
        },
        {
            id = 99187,
            title = "The Reliquary of Tyr",
            level = 58,
            faction = "Horde",
            classes = { "PALADIN" },
            giver = { npc = "Knight of Mourning", zone = "Tirisfal Glades", x = 17.6, y = 67.6 },
            prereq = { 93030 },
            chain = { 93030, 99187 },
            chainSteps = {
                [93030] = { npc = "Knight of Mourning", zone = "Tirisfal Glades", x = 17.6, y = 67.6, note = "The Knight of Mourning: escucha su historia" },
            },
            objectives = {
                { text = "Relicario de Tyr", where = "inside", hint = "Lo suelta Elder Shaman Bloodmane" },
            },
            summary = "Solo la lista Method. Recompensa: Sword of Mourning.",
            verified = false,
        },
    },
}
