-- Cumbre de Roca Negra superior (Upper Blackrock Spire) - Montaña Roca Negra
-- Fuentes: Warcraft Tavern (upper-blackrock-spire-quests y upper-blackrock-spire),
-- comprobada con Wowhead Forever (todos los IDs existen) y warcraft.wiki.gg. Method da 404.
-- - Warcraft Tavern dice que la guía está basada en Classic porque la dungeon no se
--   podía jugar en la beta de Forever. También dice que es para 10 jugadores.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - General Drakkisath's Demise y Blood of the Black Dragon Champion no están en la tabla
--   de la guía: salen de Wowhead Forever.
-- - Eye of the Emberseer: la guía pide antes Poisoned Water y Stormers and Rumblers (sin
--   comprobar), así que no lleva `prereq`.
-- - Sin coordenadas.
--
-- Jefes: Pyroguard Emberseer (se activa con 3 jugadores en el Altar de Roca Negra),
-- Solakar Flamewreath (evento del Padre Llama en el Nidal), Goraluk Anvilcrack y Jed
-- Runewatcher (raro), Warchief Rend Blackhand con Gyth, The Beast, Lord Valthalak
-- (invocado, conjunto 0.5) y General Drakkisath.
local _, ns = ...

local IN = "Cumbre de Roca Negra superior"

ns.RegisterDungeon{
    key = "ubrs",
    name = "Cumbre de Roca Negra superior",
    names = { enUS = "Upper Blackrock Spire" },
    aliases = { "cumbre de roca negra superior", "cumbre superior", "upper blackrock spire", "ubrs" },
    minLevel = 59,
    maxLevel = 60,
    -- Entrada general a la Montaña Roca Negra (dato del usuario).
    entrance = { npc = "Montaña Roca Negra", zone = "Searing Gorge", x = 34.6, y = 85.9,
                 note = "Se entra por el mismo portal que la Cumbre inferior y la puerta está "
                     .. "subiendo a la izquierda. Alguien del grupo debe tener el Sello de "
                     .. "Ascensión (misión Seal of Ascension, de Vaelan en la Cumbre inferior, y "
                     .. "Emberstrife en el Marjal Revolcafango). Según la guía es para 10 jugadores." },

    quests = {
        -- General (ambas facciones)
        {
            id = 4734,
            title = "Egg Freezing",
            level = 60,
            giver = { npc = "Tinkee Steamboil", zone = "Burning Steppes", x = 65.2, y = 24.0 },
            chain = { 4907, 4734, 4735 },
            chainSteps = {
                [4907] = { npc = "Felnok Steelspring", zone = "Winterspring", x = 61.6, y = 38.6, note = "Tinkee Steamboil (opcional): ve a la Cresta de la Llama" },
            },
            objectives = {
                { text = "Usar el prototipo en un huevo del Nidal", where = "inside" },
            },
            summary = "Tinkee está en la Cresta de la Llama. Sigue Egg Collection y después la "
                .. "cadena de Dawn's Gambit (Scholomance).",
            verified = false,
        },
        {
            id = 4735,
            title = "Egg Collection",
            level = 60,
            giver = { npc = "Tinkee Steamboil", zone = "Burning Steppes", x = 65.2, y = 24.0 },
            prereq = { 4734 },
            chain = { 4907, 4734, 4735 },
            chainSteps = {
                [4907] = { npc = "Felnok Steelspring", zone = "Winterspring", x = 61.6, y = 38.6, note = "Tinkee Steamboil" },
            },
            objectives = {
                { text = "8 Huevos de dragón recolectados", where = "inside", hint = "Usa el módulo en los huevos del Nidal" },
            },
            summary = "Tinkee te da el Módulo recolector para los huevos.",
            verified = false,
        },
        {
            id = 6821,
            title = "Eye of the Emberseer",
            level = 60,
            giver = { npc = "Duke Hydraxis", zone = "Azshara", x = 79.3, y = 73.7 },
            objectives = {
                { text = "Ojo del Emberseer", where = "inside", hint = "Lo suelta Pyroguard Emberseer, el primer jefe" },
            },
            summary = "Hydraxis está en una isla de la Bahía de las Tormentas. Antes pide Poisoned "
                .. "Water y Stormers and Rumblers. Sigue The Molten Core.",
            verified = false,
        },

        -- Alianza
        {
            id = 5102,
            title = "General Drakkisath's Demise",
            level = 60,
            faction = "Alliance",
            giver = { npc = "Marshal Maxwell", zone = "Burning Steppes", x = 84.7, y = 69.0 },
            prereq = { 5089 },
            objectives = {
                { text = "Matar a General Drakkisath", where = "inside", hint = "El último jefe, con dos guardias cromáticos" },
            },
            summary = "Maxwell está en la Vigilia de Morgan. Viene de General Drakkisath's Command "
                .. "(la orden de Wyrmthalak, Cumbre inferior).",
            verified = false,
        },
        {
            id = 4764,
            title = "Doomrigger's Clasp",
            level = 60,
            faction = "Alliance",
            giver = { npc = "Mayara Brightwing", zone = "Burning Steppes", x = 84.8, y = 69.1 },
            chain = { 4766, 4764, 4765 },
            chainSteps = {
                [4766] = { npc = "Count Remington Ridgewell", zone = "Stormwind", x = 76.9, y = 47.8, note = "Mayara Brightwing (opcional): ve a la Vigilia de Morgan" },
                [4765] = { npc = "Mayara Brightwing", zone = "Burning Steppes", x = 84.8, y = 69.1, note = "Delivery to Ridgewell: lleva el broche a Stormwind" },
            },
            objectives = {
                { text = "Broche de Doomrigger", where = "inside",
                  hint = "En el Cofre de Doomrigger, en el Nidal, entre un pilar de pie y uno caído" },
            },
            summary = "Mayara está en la Vigilia de Morgan. Se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 4974,
            title = "For The Horde!",
            level = 60,
            faction = "Horde",
            giver = { npc = "Thrall", zone = "Orgrimmar", x = 31.7, y = 37.8 },
            prereq = { 4941 },
            chain = { 4903, 4941, 4974 },
            chainSteps = {
                [4941] = { npc = "Warlord Goretooth", zone = "Badlands", x = 5.8, y = 47.5, note = "Eitrigg's Wisdom: habla con Eitrigg y luego con Thrall en el Bastión Grommash" },
            },
            objectives = {
                { text = "Cabeza de Rend Blackhand", where = "inside", hint = "La suelta Warchief Rend Blackhand" },
            },
            summary = "Viene de Warlord's Command (Cumbre inferior). Al entregar la cabeza, todos "
                .. "en Orgrimmar reciben la Bendición del Jefe de Guerra. No se puede compartir.",
            verified = false,
        },
        {
            id = 6602,
            title = "Blood of the Black Dragon Champion",
            level = 60,
            faction = "Horde",
            giver = { npc = "Rexxar", zone = "Desolace", x = 55.3, y = 68.5 },
            prereq = { 6601 },
            chain = { 6585, 6601, 6602 },
            chainSteps = {
                [6585] = { npc = "Rexxar", zone = "Desolace", x = 55.3, y = 68.5, note = "The Test of Skulls, Axtroz" },
                [6601] = { npc = "Rexxar", zone = "Desolace", x = 55.3, y = 68.5, note = "Ascension..." },
            },
            objectives = {
                { text = "Sangre del campeón dragón negro", where = "inside", hint = "La suelta General Drakkisath" },
            },
            summary = "Recompensa: el Amuleto Fuego de Draco, llave de la Guarida de Onyxia.",
            verified = false,
        },
        {
            id = 4768,
            title = "The Darkstone Tablet",
            level = 60,
            faction = "Horde",
            giver = { npc = "Shadowmage Vivian Lagrave", zone = "Badlands", x = 2.9, y = 47.8 },
            chain = { 4769, 4768 },
            chainSteps = {
                [4769] = { npc = "Apothecary Zinge", zone = "Undercity", x = 50.1, y = 68.0, note = "Vivian Lagrave and the Darkstone Tablet (opcional): ve a Kargath" },
            },
            objectives = {
                { text = "Tablilla Piedra Oscura", where = "inside", hint = "En el Nidal, apoyada en un pilar caído" },
            },
            summary = "Vivian está en Kargath. Se puede compartir.",
            verified = false,
        },
    },
}
