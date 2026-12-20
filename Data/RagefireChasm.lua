-- Sima Ígnea (Ragefire Chasm) - Orgrimmar. Solo Horda.
-- Fuentes: Warcraft Tavern (ragefire-chasm-quests y ragefire-chasm), Method,
-- warcraft.wiki.gg (Ragefire_Chasm_(Classic)) y Wowhead Forever (todos los IDs existen).
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Hidden Enemies: el orden 5726 → 5727 → 5728 → 5729 → 5730 es el de Wowhead; Warcraft
--   Tavern se salta el 5727. Las armas son del último paso (Wowhead), no del 5728.
-- - Coordenadas: entrada y Neeru de Warcraft Tavern/wiki; Varimathras de la guía RestedXP
--   de Forever (convertida a % del mapa); Rahauro y Thrall de
--   la wiki de Classic.
--
-- Jefes: Oggleflint, Taragaman the Hungerer, Jergosh the Invoker y Bazzalan (el último).
local _, ns = ...

local IN = "Sima Ígnea"

local RAHAURO = { npc = "Rahauro", zone = "Thunder Bluff", x = 70.6, y = 29.6 }
local THRALL = { npc = "Thrall", zone = "Orgrimmar", x = 32.0, y = 37.8 }
local NEERU = { npc = "Neeru Fireblade", zone = "Orgrimmar", x = 49.6, y = 50.6 }

ns.RegisterDungeon{
    key = "rfc",
    name = "Sima Ígnea",
    names = { enUS = "Ragefire Chasm" },
    aliases = { "sima ignea", "sima", "ragefire chasm", "ragefire", "rfc" },
    minLevel = 13,
    maxLevel = 18,
    faction = "Horde",  -- la entrada está dentro de Orgrimmar
    entrance = { npc = "Hendedura de la Sombra", zone = "Orgrimmar", x = 52.8, y = 49.6,
                 note = "En la Hendedura de la Sombra de Orgrimmar, junto a la tienda de Neeru "
                     .. "Fireblade. Solo para la Horda; no hace falta llave." },

    quests = {
        {
            id = 5723,
            title = "Testing an Enemy's Strength",
            level = 15,
            faction = "Horde",
            giver = RAHAURO,
            objectives = {
                { text = "Matar 8 Ragefire Trogg", where = "inside" },
                { text = "Matar 8 Ragefire Shaman", where = "inside" },
            },
            summary = "Rahauro está en la Cima de los Ancestros. Se puede compartir.",
            verified = false,
        },
        {
            id = 5724,
            title = "Returning the Lost Satchel",
            level = 16,
            faction = "Horde",
            startsFrom = { item = "Cadáver de Maur Grimtotem", zone = IN },
            turnIn = RAHAURO,
            prereq = { 5722 },
            chain = { 5722, 5724 },
            chainSteps = {
                [5722] = { npc = "Rahauro", zone = "Thunder Bluff", x = 70.6, y = 29.6,
                           note = "Searching for the Lost Satchel: busca el cadáver de Maur en la sala de Oggleflint" },
            },
            objectives = {
                { text = "Llevar la Bolsa Grimtotem a Rahauro", where = "elsewhere", hint = "Cima del Trueno" },
            },
            summary = "El cadáver está en la sala de Oggleflint, el primer jefe. Al registrarlo "
                .. "te da la bolsa y esta misión.",
            verified = false,
        },
        {
            id = 5725,
            title = "The Power to Destroy...",
            level = 16,
            faction = "Horde",
            giver = { npc = "Varimathras", zone = "Undercity", x = 56.2, y = 96.2 },
            objectives = {
                { text = "Spells of Shadow", where = "inside", hint = "Lo sueltan los Searing Blade Cultist y Warlock" },
                { text = "Incantations from the Nether", where = "inside", hint = "Lo sueltan los Searing Blade Cultist y Warlock" },
            },
            summary = "Varimathras está en el Barrio Real. Se puede compartir.",
            verified = false,
        },
        {
            id = 5761,
            title = "Slaying the Beast",
            level = 16,
            faction = "Horde",
            giver = NEERU,
            objectives = {
                { text = "Corazón de Taragaman the Hungerer", where = "inside", hint = "El jefe de la plataforma central" },
            },
            summary = "Neeru está junto a la entrada. Se puede compartir.",
            verified = false,
        },
        {
            id = 5728,
            title = "Hidden Enemies",
            level = 16,
            faction = "Horde",
            giver = THRALL,
            prereq = { 5727 },
            chain = { 5726, 5727, 5728, 5729, 5730 },
            chainSteps = {
                [5726] = { npc = "Thrall", zone = "Orgrimmar", x = 32.0, y = 37.8,
                           note = "Trae una Insignia de teniente de la Roca del Cráneo (Burning Blade), al este de Orgrimmar" },
                [5727] = { npc = "Thrall", zone = "Orgrimmar", x = 32.0, y = 37.8,
                           note = "Muéstrale la insignia a Neeru Fireblade y vuelve con Thrall" },
                [5728] = { npc = "Thrall", zone = "Orgrimmar", x = 32.0, y = 37.8 },
                [5729] = { npc = "Thrall", zone = "Orgrimmar", x = 32.0, y = 37.8, note = "Habla con Neeru Fireblade" },
                [5730] = { npc = "Neeru Fireblade", zone = "Orgrimmar", x = 49.6, y = 50.6,
                           note = "Cuéntale a Thrall lo que sabes; da el arma de Orgrimmar" },
            },
            objectives = {
                { text = "Matar a Jergosh the Invoker", where = "inside" },
                { text = "Matar a Bazzalan", where = "inside", hint = "El último jefe" },
            },
            summary = "Thrall está en el Valle de la Sabiduría. La recompensa (un arma) llega al "
                .. "final de la cadena. No se puede compartir.",
            verified = false,
        },
    },
}
