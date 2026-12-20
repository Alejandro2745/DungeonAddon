-- La Masacre: Norte (Dire Maul North, Ejido Gordok) - Feralas
-- Fuentes: Warcraft Tavern (dire-maul-north-quests y dire-maul-north), comprobada con
-- Wowhead Forever (los 4 IDs existen) y warcraft.wiki.gg (Gordok_Commons y misiones).
-- Method da 404.
-- - Warcraft Tavern dice que la guía está basada en Classic porque la dungeon no se
--   podía jugar en la beta de Forever.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Repetibles que no van aparte: The Gordok Ogre Suit (5519) y Free Knot! (7429).
-- - No se agregaron The Gordok Taste Test ni King of the Gordok: los IDs de la wiki dan
--   404 en Wowhead Forever.
-- - Sin coordenadas.
--
-- Jefes: Guard Mol'dar (suelta la Llave de la puerta interior), Stomper Kreeg, Guard
-- Fengus (su cofre tiene la Llave del patio), Guard Slip'kik, Captain Kromcrush y King
-- Gordok con Cho'Rush the Observer.
-- Ruta del tributo: matar solo a King Gordok (Cho'Rush vivo); a Slip'kik se lo atrapa con
-- la trampa reparada y a Kromcrush se lo engaña con el traje de ogro. Mizzle the Crafty da
-- el título de rey, los guardias vivos dan beneficios y aparece el cofre del tributo.
local _, ns = ...

local IN = "La Masacre: Norte"

ns.RegisterDungeon{
    key = "dmn",
    name = "La Masacre: Norte",
    names = { enUS = "Dire Maul: North" },
    aliases = { "la masacre norte", "masacre norte", "dire maul north", "dmn", "tributo" },
    minLevel = 56,
    maxLevel = 60,
    -- Entrada general a La Masacre (comprobada en el juego), no la de esta ala.
    entrance = { npc = "La Masacre, patio central", zone = "Feralas", x = 59.0, y = 44.0,
                 note = "Se entra por el muro norte del patio central de La Masacre con la Llave "
                     .. "creciente (la suelta Pusillin en La Masacre: Este). Para la ruta del "
                     .. "tributo lleva 1 Aceite de escarcha, 1 Artilugio de torio, 8 Cuero basto, "
                     .. "4 Rollos de paño rúnico y 2 Hilos rúnicos: arreglan la trampa de Slip'kik "
                     .. "y el traje de ogro para pasar a Kromcrush." },

    quests = {
        {
            id = 5518,
            title = "The Gordok Ogre Suit",
            level = 60,
            giver = { npc = "Knot Thimblejack", zone = IN },
            objectives = {
                { text = "4 Rollos de paño rúnico", where = "elsewhere", hint = "Sastrería o subasta" },
                { text = "8 Cueros bastos", where = "elsewhere", hint = "Peletería o subasta" },
                { text = "2 Hilos rúnicos", where = "elsewhere", hint = "Vendedores de sastrería" },
                { text = "Tanino de ogro", where = "inside",
                  hint = "Una canasta arriba, en la esquina tras la primera rampa; al tomarla viene un Gordok Bushwacker" },
            },
            summary = "Knot está encadenado adentro. Recompensa: el traje de ogro, que engaña a "
                .. "Captain Kromcrush. Después se repite (5519). No hagas Free Knot! antes: "
                .. "Knot se va y se pierde esta misión. Se puede compartir.",
            verified = false,
        },
        {
            id = 5525,
            title = "Free Knot!",
            level = 60,
            giver = { npc = "Knot Thimblejack", zone = IN },
            objectives = {
                { text = "Llave de grilletes Gordok", where = "inside", hint = "La sueltan los ogros, sobre todo los Gordok Bushwacker" },
            },
            summary = "Al entregarla Knot se va (deja un cofre) y ya no da The Gordok Ogre Suit "
                .. "en esa partida. Después se repite (7429).",
            verified = false,
        },
        {
            id = 1193,
            title = "A Broken Trap",
            level = 60,
            startsFrom = { item = "Trampa rota (objeto)", zone = IN },
            objectives = {
                { text = "Aceite de escarcha", where = "elsewhere", hint = "Alquimia o subasta" },
                { text = "Artilugio de torio", where = "elsewhere", hint = "Ingeniería o subasta" },
            },
            summary = "La trampa está en la sala de Guard Slip'kik; repararla lo atrapa sin "
                .. "matarlo (ruta del tributo).",
            verified = false,
        },
        {
            id = 7703,
            title = "Unfinished Gordok Business",
            level = 60,
            giver = { npc = "Captain Kromcrush", zone = IN },
            objectives = {
                { text = "Guantelete de poder Gordok", where = "elsewhere",
                  hint = "En el Cofre del Príncipe, detrás de Prince Tortheldrin (La Masacre: Oeste)" },
            },
            summary = "Kromcrush solo la da si llevas puesto el traje de ogro o después de una "
                .. "ruta del tributo exitosa.",
            verified = false,
        },
    },
}
