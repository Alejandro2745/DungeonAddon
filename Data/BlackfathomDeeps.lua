-- Cavernas de Brazanegra (Blackfathom Deeps) - Vallefresno, Playa de Zoram
-- Fuentes de Forever: Warcraft Tavern (blackfathom-deeps-quests y blackfathom-deeps) y
-- Method. Warcraft Tavern dice que la dungeon y sus misiones no cambiaron respecto a
-- Classic, salvo botín y recompensas.
-- - IDs: Warcraft Tavern enlaza IDs 789xx (parecen de Season of Discovery) que dan 404
--   en Wowhead Forever; se usan los de Method, que sí existen en Wowhead Forever.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Entrada: (14.5, 14.6) en el mapa de Vallefresno, comprobada en el juego.
-- - The Orb of Soran'ruk (brujo) está en Data/ShadowfangKeep.lua y The Test of
--   Righteousness (paladín) en Data/Deadmines.lua: una misión solo puede estar en
--   una dungeon.
--
-- Afuera: se nada por un estanque y una cueva estrecha llena de nagas élite hasta el
-- portal; en las paredes de esa cueva están los Zafiros de Aku'mai.
-- Jefes: Ghamoo-ra, Lady Sarevess, Gelihast (opcional), Lorgus Jett, Baron Aquanis
-- (se invoca), Old Serra'kis (bajo el agua), Twilight Lord Kelris y Aku'mai.
local _, ns = ...

ns.RegisterDungeon{
    key = "bfd",
    name = "Cavernas de Brazanegra",
    names = { enUS = "Blackfathom Deeps" },
    aliases = { "cavernas de brazanegra", "brazanegra", "blackfathom deeps", "blackfathom" },
    minLevel = 24,
    maxLevel = 32,
    entrance = { npc = "Ruinas hundidas de la Playa de Zoram", zone = "Ashenvale", x = 14.5, y = 14.6,
                 note = "La entrada está en unas ruinas élficas hundidas en la costa noroeste "
                     .. "de Vallefresno. Bucea por el estanque del fondo y sigue la cueva "
                     .. "estrecha (nagas élite) hasta el portal. En sus paredes están los "
                     .. "Zafiros de Aku'mai." },

    quests = {
        -- Alianza
        {
            id = 1198,
            title = "In Search of Thaelrid",
            level = 24,
            faction = "Alliance",
            giver = { npc = "Dawnwatcher Shaedlass", zone = "Darnassus", x = 55.4, y = 25.0 },
            turnIn = { npc = "Argent Guard Thaelrid", zone = "Cavernas de Brazanegra" },
            chain = { 1198, 1200 },
            objectives = {
                { text = "Encontrar a Argent Guard Thaelrid", where = "inside",
                  hint = "En un rincón de la sala de Ghamoo-ra" },
            },
            summary = "Shaedlass está en la Terraza de los Artesanos de Darnassus. Al "
                .. "entregarla, Thaelrid da Blackfathom Villainy.",
            verified = false,
        },
        {
            id = 1200,
            title = "Blackfathom Villainy",
            level = 27,
            faction = "Alliance",
            giver = { npc = "Argent Guard Thaelrid", zone = "Cavernas de Brazanegra" },
            turnIn = { npc = "Dawnwatcher Selgorm", zone = "Darnassus", x = 56.2, y = 24.4 },
            prereq = { 1198 },
            chain = { 1198, 1200 },
            objectives = {
                { text = "Cabeza de Kelris", where = "inside", hint = "La suelta Twilight Lord Kelris" },
            },
            summary = "Se entrega a Selgorm en Darnassus.",
            verified = false,
        },
        {
            id = 1199,
            title = "Twilight Falls",
            level = 25,
            faction = "Alliance",
            giver = { npc = "Argent Guard Manados", zone = "Darnassus", x = 55.2, y = 24.0 },
            objectives = {
                { text = "10 Colgantes crepusculares", where = "inside",
                  hint = "Los sueltan los cultistas Twilight (acólitos, aquamantes, elementalistas, saqueadores...)" },
            },
            summary = "Manados está en la Terraza de los Artesanos de Darnassus.",
            verified = false,
        },
        {
            id = 971,
            title = "Knowledge in the Deeps",
            level = 23,
            faction = "Alliance",
            giver = { npc = "Gerrig Bonegrip", zone = "Ironforge", x = 50.8, y = 5.6 },
            objectives = {
                { text = "Manuscrito de Lorgalis", where = "inside",
                  hint = "En un rincón de la sala de Ghamoo-ra" },
            },
            summary = "Gerrig está en la Caverna Olvidada de Ironforge. Method da nivel 10.",
            verified = false,
        },
        {
            id = 1275,
            title = "Researching the Corruption",
            level = 24,
            faction = "Alliance",
            giver = { npc = "Gershala Nightwhisper", zone = "Darkshore", x = 38.3, y = 43.0 },
            prereq = { 3765 },
            chain = { 3765, 1275 },
            chainSteps = {
                -- Coordenada de la guía RestedXP de Forever, comprobada en el juego.
                [3765] = { npc = "Argos Nightwhisper", zone = "Stormwind", x = 36.3, y = 67.6,
                           note = "The Corruption Abroad: te manda con su hermano Gershala, "
                               .. "en Auberdine. No tiene misión previa" },
            },
            objectives = {
                { text = "8 Tallos cerebrales corruptos", where = "both",
                  hint = "Los sueltan nagas Blackfathom y sátiros Fallenroot, afuera y adentro, y Lady Sarevess" },
            },
            summary = "Gershala está en Auberdine. Antes va The Corruption Abroad, de Argos "
                .. "Nightwhisper en Stormwind (la primera de la cadena; Warcraft Tavern dice "
                .. "que es un aviso opcional).",
            verified = false,
        },

        -- Horda
        {
            id = 6563,
            title = "The Essence of Aku'mai",
            level = 22,
            faction = "Horde",
            giver = { npc = "Je'neu Sancrea", zone = "Ashenvale", x = 11.6, y = 34.3 },
            objectives = {
                { text = "20 Zafiros de Aku'mai", where = "outside",
                  hint = "Cristales en las paredes de la cueva que lleva al portal" },
            },
            summary = "Je'neu está en el Puesto de Zoram'gar. Aviso opcional: Trouble in the "
                .. "Deeps, de Tsunaman (Sierra Espolón). Hazla antes de entrar. Se puede compartir.",
            verified = false,
        },
        {
            id = 6565,
            title = "Allegiance to the Old Gods",
            level = 26,
            faction = "Horde",
            giver = { npc = "Je'neu Sancrea", zone = "Ashenvale", x = 11.6, y = 34.3 },
            prereq = { 6564 },
            chain = { 6564, 6565 },
            chainSteps = {
                [6564] = { npc = "Nota húmeda", zone = "Ashenvale", x = 13.6, y = 12.1,
                           note = "La suelta una Blackfathom Tide Priestess afuera de la dungeon; llévasela a Je'neu" },
            },
            objectives = {
                { text = "Matar a Lorgus Jett", where = "inside" },
            },
            summary = "Je'neu está en el Puesto de Zoram'gar. No se puede compartir.",
            verified = false,
        },
        {
            id = 6921,
            title = "Amongst the Ruins",
            level = 27,
            faction = "Horde",
            giver = { npc = "Je'neu Sancrea", zone = "Ashenvale", x = 11.6, y = 34.3 },
            chain = { 6921, 6922 },
            objectives = {
                { text = "Núcleo de las profundidades", where = "inside",
                  hint = "Bajo el agua: tocar la piedra invoca a Baron Aquanis; al matarlo, cada uno toca la piedra" },
            },
            summary = "Je'neu está en el Puesto de Zoram'gar. Baron Aquanis suelta el Globo de "
                .. "agua extraño, que inicia la siguiente. Se puede compartir.",
            verified = false,
        },
        {
            id = 6922,
            title = "Baron Aquanis",
            level = 30,
            faction = "Horde",
            startsFrom = { item = "Globo de agua extraño", zone = "Cavernas de Brazanegra" },
            turnIn = { npc = "Je'neu Sancrea", zone = "Ashenvale", x = 11.6, y = 34.3 },
            prereq = { 6921 },
            chain = { 6921, 6922 },
            objectives = {
                { text = "Llevar el globo a Je'neu Sancrea", where = "elsewhere",
                  hint = "Puesto de Zoram'gar" },
            },
            summary = "El globo lo suelta Baron Aquanis. No se puede compartir.",
            verified = false,
        },
        {
            id = 6561,
            title = "Blackfathom Villainy",
            level = 27,
            faction = "Horde",
            giver = { npc = "Argent Guard Thaelrid", zone = "Cavernas de Brazanegra" },
            turnIn = { npc = "Bashana Runetotem", zone = "Thunder Bluff", x = 71.1, y = 34.2 },
            objectives = {
                { text = "Cabeza de Kelris", where = "inside", hint = "La suelta Twilight Lord Kelris" },
            },
            summary = "Thaelrid está en un rincón de la sala de Ghamoo-ra. Se entrega a Bashana "
                .. "en Cima del Trueno. Se puede compartir.",
            verified = false,
        },
    },
}
