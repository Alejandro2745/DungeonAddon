-- The Deadmines (Las Minas de la Muerte) - Páramos de Poniente (Westfall)
-- Datos basados en la versión clásica. Todo está marcado como no verificado
-- hasta comprobarlo en WoW Forever (IDs, coordenadas y nombres).
local _, ns = ...

ns.RegisterDungeon{
    key = "dm",
    name = "Las Minas de la Muerte",
    aliases = { "deadmines", "minas", "vc" },
    minLevel = 17,
    maxLevel = 26,
    entrance = { npc = "Mina de Moonbrook", zone = "Westfall", x = 42.6, y = 71.7 },

    quests = {
        {
            id = 214,
            title = "Red Silk Bandanas",
            level = 17,
            faction = "Alliance",
            giver = { npc = "Scout Riell", zone = "Westfall", x = 56.6, y = 47.4 },
            objectives = {
                { text = "10 Pañuelos de seda roja", where = "inside",
                  hint = "Los sueltan los Defias de la mina" },
            },
            summary = "Scout Riell está en lo alto de la torre de Sentinel Hill. "
                .. "Mata Defias dentro de la dungeon hasta juntar los 10 pañuelos.",
            verified = false,
        },
        {
            id = 168,
            title = "Collecting Memories",
            level = 18,
            faction = "Alliance",
            giver = { npc = "Wilder Thistlenettle", zone = "Stormwind", x = 65.4, y = 21.2 },
            objectives = {
                { text = "4 Tarjetas del sindicato minero", where = "outside",
                  hint = "Las sueltan los mineros no-muertos del túnel ANTES del portal" },
            },
            summary = "No entres a la instancia sin tenerla: las tarjetas se consiguen en la mina "
                .. "de Moonbrook, en el túnel que lleva al portal. Dentro de la dungeon no salen.",
            verified = false,
        },
        {
            id = 167,
            title = "Oh Brother. . .",
            level = 20,
            faction = "Alliance",
            giver = { npc = "Wilder Thistlenettle", zone = "Stormwind", x = 65.4, y = 21.2 },
            objectives = {
                { text = "Insignia de la Liga de Expedicionarios de Thistlenettle", where = "outside",
                  hint = "La suelta el Capataz Thistlenettle, en el túnel antes del portal" },
            },
            summary = "El hermano de Wilder es ahora un no-muerto en la mina de Moonbrook, fuera "
                .. "de la instancia. Mátalo de camino al portal y lleva su insignia a Stormwind.",
            verified = false,
        },
        {
            id = 2040,
            title = "Underground Assault",
            level = 20,
            faction = "Alliance",
            giver = { npc = "Shoni the Shilent", zone = "Stormwind", x = 55.5, y = 12.5 },
            objectives = {
                { text = "Gnoam Sprecklesprocket", where = "inside",
                  hint = "Lo suelta la Trituradora de Sneed (primer jefe mecánico)" },
            },
            summary = "Shoni habla en voz muy baja en el Barrio de los Enanos. El objeto sale "
                .. "de la Trituradora de Sneed, no de Sneed mismo.",
            verified = false,
        },
        {
            id = 166,
            title = "The Defias Brotherhood",
            level = 22,
            faction = "Alliance",
            giver = { npc = "Gryan Stoutmantle", zone = "Westfall", x = 56.3, y = 47.5 },
            prereq = { 155 },
            chain = { 65, 132, 135, 141, 142, 155, 166 },
            -- Todas las partes se llaman igual, así que cada paso lleva una nota.
            chainNotes = {
                [65]  = "Gryan te manda con Wiley the Black en Lakeshire (Redridge)",
                [132] = "Wiley te manda de regreso con Gryan",
                [135] = "Gryan te manda con Mathias Shaw (SI:7, Ciudad Vieja de Stormwind)",
                [141] = "Shaw te manda de regreso con Gryan",
                [142] = "Gryan te manda a hablar con el Traidor Defias",
                [155] = "Escolta al Traidor Defias hasta Moonbrook",
                [166] = "Mata a Edwin VanCleef dentro de la dungeon",
            },
            objectives = {
                { text = "Cabeza de Edwin VanCleef", where = "inside",
                  hint = "Último jefe, en el barco al final de la dungeon" },
            },
            summary = "Es el final de una cadena larga que empieza con Gryan Stoutmantle en "
                .. "Sentinel Hill: te manda a Lakeshire (Redridge), a Stormwind y luego escoltas "
                .. "al Traidor Defias hasta Moonbrook. Hazla completa ANTES de entrar.",
            verified = false,
        },
        {
            id = 373,
            title = "The Unsent Letter",
            level = 22,
            faction = "Alliance",
            startsFrom = { item = "Una carta sin enviar", zone = "Las Minas de la Muerte" },
            turnIn = { npc = "Baros Alexston", zone = "Stormwind", x = 49.2, y = 30.2 },
            objectives = {
                { text = "Entregar la carta a Baros Alexston", where = "elsewhere",
                  hint = "Plaza de la Catedral, Stormwind" },
            },
            summary = "La carta cae de Edwin VanCleef. Haz clic derecho sobre ella para iniciar "
                .. "la misión. Continúa con la cadena que lleva a Las Mazmorras (Stockade).",
            verified = false,
        },
        {
            id = 1654,
            title = "The Test of Righteousness",
            level = 22,
            faction = "Alliance",
            classes = { "PALADIN" },
            giver = { npc = "Jordan Stilwell", zone = "Dun Morogh", x = 52.5, y = 36.7 },
            objectives = {
                { text = "Madera de roble Piedrablanca", where = "inside",
                  hint = "La sueltan los Goblins tallistas en el aserradero de la dungeon" },
                { text = "Cargamento de mineral refinado de Bailor", where = "elsewhere",
                  hint = "Bailor Stonehand, en Thelsamar (Loch Modan)" },
                { text = "Martillo de herrería de Jordan", where = "elsewhere",
                  hint = "Dentro del Castillo de Shadowfang" },
                { text = "Gema de Kor", where = "elsewhere",
                  hint = "La sueltan las sacerdotisas Brazanegra en Zoram Strand (Ashenvale)" },
            },
            summary = "Misión de paladín para el arma Puño de Verigan. Jordan está en el puente "
                .. "de entrada a Ironforge. Solo una de las cuatro piezas sale en esta dungeon; "
                .. "las otras están en Loch Modan, Shadowfang y Ashenvale. "
                .. "Forma parte de una cadena de clase (pendiente de verificar sus misiones previas).",
            verified = false,
        },
    },
}
