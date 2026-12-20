-- Horado Rajacieno (Razorfen Downs) - Los Baldíos, frontera con Las Mil Agujas
-- Fuentes de Forever: Warcraft Tavern (razorfen-downs-quests y razorfen-downs; IDs de
-- forever.warcraftdb.com) y Method. Warcraft Tavern dice que las misiones no
-- cambiaron respecto a Classic, salvo recompensas. Las dos The Coldbringer's Eye son
-- nuevas: solo las lista Method y sus IDs existen en Wowhead Forever.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Entrada: (44, 90.1) en el mapa 1413, comprobada en el juego.
-- - An Unholy Alliance: el primer paso (6522, el Pergamino pequeño que suelta Charlga
--   Razorflank) está en Data/RazorfenKraul.lua. Warcraft Tavern dice aquí que el
--   pergamino lo suelta Amnennar; la guía de Zahúrda dice Charlga.
--
-- Jefes: Tuten'kash (se invoca con el gong: dos oleadas de arañas y sale él), Mordresh
-- Fire Eye, Glutton, Plaguemaw (solo con la escolta de Belnistrasz), Ragglesnout
-- (raro, puede salir en la sala de Amnennar) y Amnennar the Coldbringer al final.
local _, ns = ...

local IN = "Horado Rajacieno"

ns.RegisterDungeon{
    key = "rfd",
    name = "Horado Rajacieno",
    names = { enUS = "Razorfen Downs" },
    aliases = { "horado rajacieno", "horado", "razorfen downs", "downs" },
    minLevel = 37,
    maxLevel = 46,
    entrance = { npc = "Rincón sureste de Los Baldíos", zone = "The Barrens", x = 44.0, y = 90.1,
                 note = "Está en el extremo sur de Los Baldíos, frente a Zahúrda Rajacieno. Para "
                     .. "llegar al portal se cruza un laberinto de zarzas con jabaespines élite; "
                     .. "ahí afuera están Myriam Moonsinger (A Host of Evil) y el Embajador "
                     .. "Malcin (An Unholy Alliance)." },

    quests = {
        -- General (ambas facciones)
        {
            id = 6626,
            title = "A Host of Evil",
            level = 35,
            giver = { npc = "Myriam Moonsinger", zone = "The Barrens", x = 49.0, y = 94.9, where = "outside" },
            objectives = {
                { text = "Matar 8 Razorfen Battleguard", where = "outside" },
                { text = "Matar 8 Razorfen Thornweaver", where = "outside" },
                { text = "Matar 8 Death's Head Cultist", where = "outside" },
            },
            summary = "Myriam está en una colina afuera de la dungeon. Todo se hace en las "
                .. "zarzas, antes del portal. Se puede compartir.",
            verified = false,
        },
        {
            id = 3523,
            title = "Scourge of the Downs",
            level = 37,
            giver = { npc = "Belnistrasz", zone = IN },
            chain = { 3523, 3525 },
            objectives = {
                { text = "Devolverle a Belnistrasz su Piedra de juramento", where = "inside",
                  hint = "Él te la da con la misión" },
            },
            summary = "Belnistrasz está en una celda adentro. Todos los del grupo deben "
                .. "entregarla antes de que alguien tome Extinguishing the Idol. "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 3525,
            title = "Extinguishing the Idol",
            level = 37,
            giver = { npc = "Belnistrasz", zone = IN },
            prereq = { 3523 },
            chain = { 3523, 3525 },
            objectives = {
                { text = "Escoltar a Belnistrasz hasta el Ídolo jabaespín", where = "inside",
                  hint = "Protégelo mientras hace el ritual; al final aparece Plaguemaw" },
            },
            summary = "Se entrega a Belnistrasz en su brasero. No se puede compartir.",
            verified = false,
        },

        -- Alianza
        {
            id = 3636,
            title = "Bring the Light",
            level = 42,
            faction = "Alliance",
            giver = { npc = "Archbishop Benedictus", zone = "Stormwind", x = 50.3, y = 45.4 },
            objectives = {
                { text = "Matar a Amnennar the Coldbringer", where = "inside", hint = "El último jefe" },
            },
            summary = "Benedictus está en la Catedral de la Luz. No se puede compartir.",
            verified = false,
        },
        {
            id = 96773,
            title = "The Coldbringer's Eye",
            level = 41,
            faction = "Alliance",
            giver = { npc = "Archmage Lan'dalock", zone = "Dalaran", x = 15.4, y = 73.9 },
            objectives = {
                { text = "El Ojo del Traefrío", where = "inside", hint = "En la guarida de Amnennar" },
            },
            summary = "Nueva en Forever (solo la lista Method). Lan'dalock está en Dalaran "
                .. "(Montañas de Alterac); coordenadas tomadas de Prisión de Alcaz.",
            verified = false,
        },

        -- Horda
        {
            id = 3341,
            title = "Bring the End",
            level = 42,
            faction = "Horde",
            giver = { npc = "Andrew Brownell", zone = "Undercity", x = 74.1, y = 33.3 },
            objectives = {
                { text = "Cráneo del Traefrío", where = "inside", hint = "Lo suelta Amnennar the Coldbringer" },
            },
            summary = "Andrew está en el Barrio de la Magia de Entrañas. Se puede compartir.",
            verified = false,
        },
        {
            id = 6521,
            title = "An Unholy Alliance",
            level = 36,
            faction = "Horde",
            giver = { npc = "Varimathras", zone = "Undercity", x = 56.3, y = 92.2 },
            prereq = { 6522 },
            chain = { 6522, 6521 },
            objectives = {
                { text = "Cabeza del Embajador Malcin", where = "outside",
                  hint = "Ambassador Malcin (élite) aparece en uno de tres lugares afuera, en las zarzas" },
            },
            summary = "Viene del Pergamino pequeño de Zahúrda Rajacieno (primer paso). "
                .. "Varimathras está en la sala de Sylvanas. No se puede compartir.",
            verified = false,
        },
        {
            id = 97196,
            title = "The Coldbringer's Eye",
            level = 41,
            faction = "Horde",
            giver = { npc = "Sutara Plainstalker", zone = "Mulgore", x = 34.6, y = 23.0 },
            objectives = {
                { text = "El Ojo del Traefrío", where = "inside", hint = "En la guarida de Amnennar" },
            },
            summary = "Nueva en Forever (solo la lista Method). Sutara está en la Meseta Vigía "
                .. "del Cielo (Mulgore).",
            verified = false,
        },
    },
}
