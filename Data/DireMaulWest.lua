-- La Masacre: Oeste (Dire Maul West, Jardines de la Capital) - Feralas
-- Fuentes: Warcraft Tavern (dire-maul-west-quests y dire-maul-west), comprobada con
-- Wowhead Forever (todos los IDs existen) y warcraft.wiki.gg. Method da 404.
-- - Warcraft Tavern dice que la guía está basada en Classic porque la dungeon no se
--   podía jugar en la beta de Forever.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Elven Legends: Warcraft Tavern habla de Kariel Winthalus, pero Wowhead Forever y la
--   wiki dicen Telmius Dreamseeker (sus restos junto a Lydros). Se usa Telmius.
-- - Los libros de clase, las misiones de herrería, la cadena de Falrin y Quel'Serrar (2)
--   (Onyxia) no se agregaron. Arcane Refreshment (magos) está en La Masacre: Este.
-- - Sin coordenadas. Los librams piden Elven Legends, pero no llevan `prereq` porque
--   hay una por facción y `prereq` exige todas.
--
-- Hay que apagar 5 pilones (matar los Arcane Aberration y Mana Remnant de cada uno)
-- para abrir la prisión de Immol'thar. Jefes: Tendris Warpwood, Magister Kalendris,
-- Tsu'zee (raro), Illyanna Ravenoak, Immol'thar y Prince Tortheldrin (en el Ateneo).
-- Lord Hel'nurath se invoca en la prisión para la montura épica de brujo.
local _, ns = ...

local IN = "La Masacre: Oeste"

ns.RegisterDungeon{
    key = "dmw",
    name = "La Masacre: Oeste",
    names = { enUS = "Dire Maul: West" },
    aliases = { "la masacre oeste", "masacre oeste", "dire maul west", "dmw" },
    minLevel = 56,
    maxLevel = 60,
    -- Entrada general a La Masacre (comprobada en el juego), no la de esta ala.
    entrance = { npc = "La Masacre, patio central", zone = "Feralas", x = 59.0, y = 44.0,
                 note = "Se entra por el muro oeste del patio central de La Masacre. La guía de "
                     .. "Forever pide la Llave creciente, que suelta Pusillin en La Masacre: Este. "
                     .. "Adentro hay que apagar 5 pilones para llegar a Immol'thar; el Ateneo "
                     .. "(Lorekeeper Lydros) une las alas Oeste y Norte." },

    quests = {
        -- General (ambas facciones)
        {
            id = 7461,
            title = "The Madness Within",
            level = 60,
            giver = { npc = "Shen'dralar Ancient", zone = IN },
            chain = { 7461, 7877 },
            objectives = {
                { text = "Matar a Immol'thar", where = "inside", hint = "Apaga antes los 5 pilones" },
                { text = "Matar a Prince Tortheldrin", where = "inside", hint = "En el Ateneo, por un túnel desde la prisión" },
            },
            summary = "El Ancestro Shen'dralar está en el puente de arriba de la Corte de los "
                .. "Altonato. Sigue The Treasure of the Shen'dralar. Se puede compartir.",
            verified = false,
        },
        {
            id = 7877,
            title = "The Treasure of the Shen'dralar",
            level = 60,
            giver = { npc = "Shen'dralar Ancient", zone = IN },
            prereq = { 7461 },
            chain = { 7461, 7877 },
            objectives = {
                { text = "Abrir el Tesoro de los Shen'dralar", where = "inside", hint = "Cofre bajo la rampa del Ateneo" },
            },
            summary = "No se puede compartir.",
            verified = false,
        },
        {
            id = 7484,
            title = "Libram of Focus",
            level = 60,
            giver = { npc = "Lorekeeper Lydros", zone = IN },
            objectives = {
                { text = "Libram de Concentración", where = "inside", hint = "Perdido en esta ala" },
                { text = "Diamante negro prístino", where = "both", hint = "De instancias o raros de nivel alto" },
                { text = "4 Fragmentos brillantes grandes", where = "elsewhere", hint = "Encantamiento o subasta" },
                { text = "2 Pieles de sombra", where = "elsewhere", hint = "Constructos y jefes de Scholomance" },
            },
            summary = "Lydros está en el Ateneo. Hace falta Elven Legends antes. Da un arcano "
                .. "para la cabeza o las piernas.",
            verified = false,
        },
        {
            id = 7483,
            title = "Libram of Rapidity",
            level = 60,
            giver = { npc = "Lorekeeper Lydros", zone = IN },
            objectives = {
                { text = "Libram de Rapidez", where = "elsewhere", hint = "Perdido en La Masacre: Este" },
                { text = "Diamante negro prístino", where = "both", hint = "De instancias o raros de nivel alto" },
                { text = "2 Fragmentos brillantes grandes", where = "elsewhere", hint = "Encantamiento o subasta" },
                { text = "2 Sangres de héroes", where = "elsewhere", hint = "En el suelo de las Tierras de la Peste" },
            },
            summary = "Lydros está en el Ateneo. Hace falta Elven Legends antes.",
            verified = false,
        },
        {
            id = 7485,
            title = "Libram of Protection",
            level = 60,
            giver = { npc = "Lorekeeper Lydros", zone = IN },
            objectives = {
                { text = "Libram de Protección", where = "elsewhere", hint = "Perdido en La Masacre: Norte" },
                { text = "Diamante negro prístino", where = "both", hint = "De instancias o raros de nivel alto" },
                { text = "2 Fragmentos brillantes grandes", where = "elsewhere", hint = "Encantamiento o subasta" },
                { text = "Costura de abominación deshilachada", where = "elsewhere", hint = "De las abominaciones de Stratholme" },
            },
            summary = "Lydros está en el Ateneo. Hace falta Elven Legends antes.",
            verified = false,
        },
        {
            id = 7507,
            title = "Nostro's Compendium",
            level = 60,
            classes = { "PALADIN", "WARRIOR" },
            startsFrom = { item = "Compendio de Nostro sobre cazar dragones", zone = IN },
            turnIn = { npc = "Lorekeeper Lydros", zone = IN },
            objectives = {
                { text = "Devolver el libro al Ateneo", where = "inside" },
            },
            summary = "El libro lo sueltan los jefes de La Masacre o sale de un Tomo polvoriento. "
                .. "Sigue The Forging of Quel'Serrar, que termina con el aliento de Onyxia.",
            verified = false,
        },

        -- Alianza
        {
            id = 7482,
            title = "Elven Legends",
            level = 60,
            faction = "Alliance",
            giver = { npc = "Scholar Runethorn", zone = "Feralas", x = 31.7, y = 43.5 },
            objectives = {
                { text = "Encontrar a Telmius Dreamseeker", where = "inside",
                  hint = "Sus restos están junto a Lorekeeper Lydros, en el Ateneo; elige \"Llorar la gran pérdida\"" },
            },
            summary = "Runethorn patrulla el camino del Bastión Plumaluna. Necesaria para los "
                .. "librams de Lydros. Se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 7481,
            title = "Elven Legends",
            level = 60,
            faction = "Horde",
            giver = { npc = "Sage Korolusk", zone = "Feralas", x = 74.4, y = 44.0 },
            objectives = {
                { text = "Encontrar a Telmius Dreamseeker", where = "inside",
                  hint = "Sus restos están junto a Lorekeeper Lydros, en el Ateneo; elige \"Llorar la gran pérdida\"" },
            },
            summary = "Korolusk está en el Campamento Mojache. Necesaria para los librams de "
                .. "Lydros. Se puede compartir.",
            verified = false,
        },
    },
}
