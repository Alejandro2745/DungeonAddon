-- El Bancal del Creador (Shaper's Terrace) - Cráter de Un'Goro
-- Dungeon exclusiva de Forever. Fuentes: Warcraft Tavern (shapers-terrace-quests y
-- shapers-terrace), Method, warcraft.wiki.gg (Shaper's_Terrace_(instance)) y Wowhead
-- Forever (todos los IDs existen). Las cuatro coinciden en misiones, IDs y cantidades.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Coordenadas de Warcraft Tavern. Entrada: se marca el inicio del camino (56, 12,
--   de la wiki); el portal está en (48.1, 6.1) y se ve en el mapa (usuario).
-- - Crystalline Elements: qué panel corresponde a cada cristal es deducido del nombre
--   (la guía solo dice "donde pones los Cristales de poder de su color").
--
-- No es lineal: hay que llevar 15 Cristales de poder de cada color a su Panel archivístico
-- (rojo: Cinder; azul: Snowtalon; verde: Vitrix; amarillo: Bolt). Con los cuatro paneles
-- usados se activa el Panel titánico del Pilar de Asimilación y sale Nanaya, el último jefe.
-- Opcionales: Titanosaur, Tor'Rel e Izha'Rel, Direhorn Matriarch, Thunderhoof y Venomridge.
local _, ns = ...

local IN = "El Bancal del Creador"

ns.RegisterDungeon{
    key = "bancal",
    name = "El Bancal del Creador",
    names = { enUS = "Shaper's Terrace" },
    aliases = { "el bancal del creador", "bancal del creador", "bancal", "shaper's terrace", "shapers terrace" },
    minLevel = 58,
    maxLevel = 60,
    entrance = { npc = "Inicio del camino, junto al Pilón de cristal del norte", zone = "Un'Goro Crater",
                 x = 56.0, y = 12.0,
                 note = "El punto marca dónde empieza el camino, al norte del Pilón de cristal "
                     .. "del norte. El portal está arriba, en una colina sobre el Refugio del "
                     .. "Mariscal (48.1, 6.1), y ya sale en el mapa del juego. No hace falta "
                     .. "llave. Adentro, junta 15 Cristales de poder de cada color para los cuatro "
                     .. "paneles; con los cuatro listos aparece Nanaya en el pilar central." },

    quests = {
        -- Alianza
        {
            id = 95790,
            title = "Digestible Research",
            level = 60,
            faction = "Alliance",
            startsFrom = { item = "Diario de campo roto", zone = IN },
            turnIn = { npc = "Curator Thorius", zone = "Ironforge", x = 71.4, y = 16.0 },
            objectives = {
                { text = "15 Páginas de diario medio digeridas", where = "inside", hint = "Las sueltan los dinosaurios" },
            },
            summary = "El diario está en un campamento abandonado: salta del balcón inicial al "
                .. "estanque y está en la orilla. No se puede compartir.",
            verified = false,
        },
        {
            id = 95925,
            title = "Mapping the Way Forward",
            level = 60,
            faction = "Alliance",
            giver = { npc = "Curator Thorius", zone = "Ironforge", x = 71.4, y = 16.0 },
            objectives = {
                { text = "Pilar de Asimilación", where = "inside", hint = "La zona del último jefe" },
                { text = "El Cristal Acromático", where = "inside", hint = "En el pozo de brea del sur" },
                { text = "Las Puertas del Oeste", where = "inside", hint = "Donde empieza el camino del Titanosaur" },
                { text = "El Vestíbulo de la Regeneración", where = "inside", hint = "La cueva del norte (cristales verdes)" },
                { text = "El Vigía de Piedra Desenterrado", where = "inside", hint = "Al este de las Puertas del Oeste, junto a la cascada" },
            },
            summary = "Thorius está en el Salón de los Expedicionarios. Usa el kit de cartógrafo "
                .. "en cada lugar. No se puede compartir.",
            verified = false,
        },
        {
            id = 95924,
            title = "Panic at the Digsite",
            level = 60,
            faction = "Alliance",
            giver = { npc = "Curator Thorius", zone = "Ironforge", x = 71.4, y = 16.0 },
            objectives = {
                { text = "Matar 6 Ravasaur Matriarch", where = "inside" },
                { text = "Matar 9 Ironhide Ravasaur", where = "inside" },
                { text = "Matar a Venomridge", where = "inside", hint = "En los pozos de brea del sur" },
            },
            summary = "Thorius está en el Salón de los Expedicionarios. Se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 95928,
            title = "Crystalline Elements",
            level = 60,
            faction = "Horde",
            giver = { npc = "Mayena Earthseeker", zone = "Mulgore", x = 34.9, y = 22.0 },
            objectives = {
                { text = "Cristal húmedo", where = "inside", hint = "Junto al panel azul" },
                { text = "Cristal cargado", where = "inside", hint = "Junto al panel amarillo" },
                { text = "Cristal nocivo", where = "inside", hint = "Junto al panel verde" },
                { text = "Cristal ígneo", where = "inside", hint = "Junto al panel rojo" },
            },
            summary = "Mayena está en la Meseta Vigía del Cielo. Los cristales aparecen donde se "
                .. "ponen los Cristales de poder de cada color. Se puede compartir.",
            verified = false,
        },
        {
            id = 97049,
            title = "Essence of Seeping Slimes",
            level = 60,
            faction = "Horde",
            giver = { npc = "Chemist Fuely", zone = "Undercity", x = 47.5, y = 73.0 },
            objectives = {
                { text = "8 Esencias de babosa supurante", where = "inside",
                  hint = "Las sueltan los Seeping Slime de los pozos de brea del sur" },
            },
            summary = "Fuely está en el Apothecarium. Se puede compartir.",
            verified = false,
        },
        {
            id = 95926,
            title = "The Dark Crystal",
            level = 60,
            faction = "Horde",
            giver = { npc = "Master Apothecary Faranell", zone = "Undercity", x = 48.5, y = 69.6 },
            objectives = {
                { text = "Fragmento de cristal drenado", where = "inside", hint = "Junto al Cristal Acromático, en el pozo de brea del sur" },
            },
            summary = "Faranell está en el Apothecarium. Se puede compartir.",
            verified = false,
        },
    },
}
