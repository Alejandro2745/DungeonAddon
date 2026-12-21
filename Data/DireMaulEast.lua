-- La Masacre: Este (Dire Maul East, Barrio Alabeado) - Feralas
-- Fuentes: Warcraft Tavern (dire-maul-east-quests y dire-maul-east), comprobada con
-- Wowhead Forever (todos los IDs existen) y warcraft.wiki.gg. Method da 404.
-- - Warcraft Tavern dice que la guía está basada en Classic porque la dungeon no se
--   podía jugar en la beta de Forever.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - No se agregó la cadena de Isalien (conjunto de mazmorra 0.5): la guía no da IDs.
--
-- Jefes: Pusillin (persecución; suelta la Llave creciente), Lethtendris (con Pimgib),
-- Hydrospawn, Zevrim Thornhoof (después habla con Old Ironbark para abrir la puerta) y
-- Alzzin the Wildshaper.
local _, ns = ...

local IN = "La Masacre: Este"

ns.RegisterDungeon{
    key = "dme",
    name = "La Masacre: Este",
    names = { enUS = "Dire Maul: East" },
    aliases = { "la masacre este", "masacre este", "la masacre", "dire maul east", "dme" },
    minLevel = 54,
    maxLevel = 60,
    -- Entrada general a La Masacre (comprobada en el juego), no la de esta ala.
    entrance = { npc = "La Masacre, patio central", zone = "Feralas", x = 59.0, y = 44.0,
                 note = "Se entra por el muro este del patio central de La Masacre o desde la "
                     .. "Hilera de Eldreth, sin llave. Hay una puerta trasera escondida en el "
                     .. "Pabellón de Lariss (al noreste del Campamento Mojache) que se abre con la "
                     .. "Llave creciente; la suelta Pusillin, que también abre las alas Oeste y Norte." },

    quests = {
        -- General (ambas facciones)
        {
            id = 7441,
            title = "Pusillin and the Elder Azj'Tordin",
            level = 58,
            giver = { npc = "Azj'Tordin", zone = "Feralas", x = 76.9, y = 37.4 },
            objectives = {
                { text = "Libro de encantamientos", where = "inside",
                  hint = "Habla con Pusillin cerca de la entrada y persíguelo; lo suelta junto con la Llave creciente" },
            },
            summary = "Azj'Tordin está en el Pabellón de Lariss, junto a la puerta trasera. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 5526,
            title = "Shards of the Felvine",
            level = 60,
            giver = { npc = "Rabine Saturna", zone = "Moonglade", x = 51.7, y = 45.1 },
            prereq = { 5527 },
            chain = { 5527, 5526 },
            chainSteps = {
                [5527] = { npc = "Rabine Saturna", zone = "Moonglade", x = 51.7, y = 45.1,
                           note = "A Reliquary of Purity: búscalo en las ruinas de la Aldea Viento Sur (Silithus)" },
            },
            objectives = {
                { text = "Relicario de pureza sellado", where = "inside",
                  hint = "Al morir Alzzin the Wildshaper aparecen fragmentos junto al túnel de salida; guarda uno en el relicario" },
            },
            summary = "Rabine está en Claro de la Luna (Nighthaven). Normalmente sale un solo "
                .. "fragmento por grupo. No se puede compartir.",
            verified = false,
        },
        {
            id = 7463,
            title = "Arcane Refreshment",
            level = 60,
            classes = { "MAGE" },
            giver = { npc = "Lorekeeper Lydros", zone = "Feralas" },
            objectives = {
                { text = "Esencia de Hydrospawn", where = "inside", hint = "La suelta Hydrospawn" },
            },
            summary = "Lydros está en el Ateneo, en otra ala de La Masacre (hay que poder "
                .. "llegar al Ateneo). Recompensa: Conjurar agua (rango 7).",
            verified = false,
        },

        -- Alianza
        {
            id = 7488,
            title = "Lethtendris's Web",
            level = 57,
            faction = "Alliance",
            giver = { npc = "Latronicus Moonspear", zone = "Feralas", x = 30.4, y = 46.2 },
            prereq = { 7494 },
            chain = { 7494, 7488 },
            chainSteps = {
                [7494] = { npc = "Courier Hammerfall", zone = "Ironforge", x = 55.9, y = 81.4, note = "Feathermoon Stronghold: ve al Bastión Plumaluna" },
            },
            objectives = {
                { text = "Red de Lethtendris", where = "inside", hint = "La suelta Lethtendris" },
            },
            summary = "Latronicus está en el Bastión Plumaluna. Se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 7489,
            title = "Lethtendris's Web",
            level = 57,
            faction = "Horde",
            giver = { npc = "Talo Thornhoof", zone = "Feralas", x = 76.2, y = 43.8 },
            prereq = { 7492 },
            chain = { 7492, 7489 },
            chainSteps = {
                [7492] = { npc = "Warcaller Gorlach", zone = "Orgrimmar", x = 37.7, y = 75.2, note = "Camp Mojache: ve al Campamento Mojache" },
            },
            objectives = {
                { text = "Red de Lethtendris", where = "inside", hint = "La suelta Lethtendris" },
            },
            summary = "Talo está en el Campamento Mojache. Se puede compartir.",
            verified = false,
        },
    },
}
