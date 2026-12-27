-- Stratholme: Entrada de servicio (Stratholme Undead / Service Gate, lado no-muerto)
-- Tierras de la Peste del Este.
-- Fuentes: Warcraft Tavern (stratholme-undead y stratholme-undead-quests), comprobada con
-- Wowhead Forever (todos los IDs existen). Method da 404.
-- - Warcraft Tavern dice que la guía está basada en Classic porque la dungeon no se
--   podía jugar en la beta de Forever.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - The Flesh Does Not Lie: Warcraft Tavern dice 10 muestras; Wowhead Forever, 20.
-- - Dead Man's Plea no está en la guía: solo en Wowhead Forever.
-- - Ramstein: la guía da el orden de la cadena de Nathanos, pero no cuál es el requisito
--   exacto, así que no lleva `prereq`.
-- - Sin coordenadas.
--
-- Jefes: Nerub'enkan, Stonespine (raro), Black Guard Swordsmith (al tocar el patrón del
-- suelo), Baroness Anastari, Maleki the Pallid, Magistrate Barthilas (suelta la Llave de la
-- ciudad), Ramstein the Gorger y Baron Rivendare. Los tres primeros guardan los zigurats:
-- al matar a los Thuzadin Acolyte de cada uno se abre la Plaza del Matadero.
local _, ns = ...

local IN = "Stratholme: Entrada de servicio"

ns.RegisterDungeon{
    key = "stratud",
    name = "Stratholme: Entrada de servicio",
    names = { enUS = "Stratholme: Service Entrance" },
    aliases = { "stratholme entrada de servicio", "strat undead", "stratholme undead",
                "service gate", "baron", "rivendare" },
    minLevel = 58,
    maxLevel = 60,
    entrance = { npc = "Puerta de la Muralla Este", zone = "Eastern Plaguelands", x = 41.5, y = 17.7,
                 note = "La Puerta de la Muralla Este queda al este de la entrada principal y se "
                     .. "abre con la Llave de la ciudad (la suelta Magistrate Barthilas). Sin "
                     .. "llave, entra por la principal y cruza el lado Escarlata. Al abrir la "
                     .. "Puerta del Guantelete empiezan 45 minutos: si llegas a tiempo con el "
                     .. "Barón, el prisionero (Ysida Harmon) sobrevive." },

    quests = {
        -- General (ambas facciones)
        {
            id = 5263,
            title = "Above and Beyond",
            level = 60,
            giver = { npc = "Duke Nicholas Zverenhoff", zone = "Eastern Plaguelands", x = 71.6, y = 50.1 },
            prereq = { 5262 },
            chain = { 5251, 5262, 5263 },
            objectives = {
                { text = "Cabeza del Barón Rivendare", where = "inside", hint = "El último jefe" },
            },
            summary = "El duque está en la Capilla de la Esperanza de la Luz. Viene de The Truth "
                .. "Comes Crashing Down (Entrada principal). Se puede compartir.",
            verified = false,
        },
        {
            id = 5125,
            title = "Aurius' Reckoning",
            level = 60,
            giver = { npc = "Aurius", zone = IN },
            prereq = { 5122 },
            objectives = {
                { text = "Hablar con Aurius al final de la dungeon", where = "inside",
                  hint = "Si alguien entregó The Medallion of Faith en esta partida, Aurius pelea contra el Barón" },
            },
            summary = "Aurius está en la Capilla de Alonsus. Viene de The Medallion of Faith "
                .. "(Entrada principal), en la misma partida. No se puede compartir.",
            verified = false,
        },
        {
            id = 5212,
            title = "The Flesh Does Not Lie",
            level = 60,
            giver = { npc = "Betina Bigglezink", zone = "Eastern Plaguelands", x = 71.7, y = 49.9 },
            chain = { 5212, 5213 },
            objectives = {
                { text = "20 Muestras de carne apestada", where = "inside", hint = "De los no-muertos (los esqueletos no las sueltan)" },
            },
            summary = "Betina está en la Capilla de la Esperanza de la Luz. Se puede compartir.",
            verified = false,
        },
        {
            id = 5213,
            title = "The Active Agent",
            level = 60,
            giver = { npc = "Betina Bigglezink", zone = "Eastern Plaguelands", x = 71.7, y = 49.9 },
            prereq = { 5212 },
            chain = { 5212, 5213 },
            objectives = {
                { text = "Datos de la Plaga", where = "inside", hint = "Una cajita en uno de los tres zigurats" },
            },
            summary = "Conviene entregar The Flesh Does Not Lie antes de entrar para hacer las dos "
                .. "en la misma partida.",
            verified = false,
        },
        {
            id = 5243,
            title = "Houses of the Holy",
            level = 60,
            giver = { npc = "Leonid Barthalomew the Revered", zone = "Eastern Plaguelands", x = 71.9, y = 48.3 },
            objectives = {
                { text = "5 Aguas benditas de Stratholme", where = "inside",
                  hint = "En las cajas de suministros; algunas sueltan insectos apestados" },
            },
            summary = "Leonid está en la Capilla de la Esperanza de la Luz. Se puede compartir.",
            verified = false,
        },
        {
            id = 5463,
            title = "Menethil's Gift",
            level = 60,
            giver = { npc = "Leonid Barthalomew the Revered", zone = "Eastern Plaguelands", x = 71.9, y = 48.3 },
            prereq = { 5462 },
            chain = { 5461, 5462, 5463, 5464 },
            chainSteps = {
                [5461] = { npc = "Magistrate Marduke", zone = "Western Plaguelands", x = 70.6, y = 74.1,
                           note = "The Human, Ras Frostwhisper: busca el Recuerdo en Stromgarde (Tierras Altas de Arathi)" },
                [5462] = { npc = "Magistrate Marduke", zone = "Western Plaguelands", x = 70.6, y = 74.1,
                           note = "The Dying, Ras Frostwhisper: muéstrale el Recuerdo a Leonid" },
                [5464] = { npc = "Menethil's Gift (objeto)", zone = IN,
                           note = "Menethil's Gift (2): lleva el Recuerdo vinculado a Leonid" },
            },
            objectives = {
                { text = "Dejar el Recuerdo en el Regalo de Menethil", where = "inside",
                  hint = "Frente a la sala del Barón Rivendare" },
            },
            summary = "Leonid está en la Capilla de la Esperanza de la Luz. La cadena sigue en "
                .. "Scholomance (The Lich, Ras Frostwhisper).",
            verified = false,
        },
        {
            id = 8945,
            title = "Dead Man's Plea",
            level = 60,
            giver = { npc = "Anthion Harmon", zone = "Eastern Plaguelands", x = 26.1, y = 11.3 },
            objectives = {
                { text = "Rescatar a Ysida Harmon", where = "inside",
                  hint = "Mata al Barón Rivendare antes de que terminen los 45 minutos" },
            },
            summary = "Anthion está justo afuera de Stratholme. Viene de In Search of Anthion y "
                .. "sigue con Proof of Life (llevarle el relicario). Solo la lista Wowhead.",
            verified = false,
        },

        -- Horda
        {
            id = 6163,
            title = "Ramstein",
            level = 60,
            faction = "Horde",
            giver = { npc = "Nathanos Blightcaller", zone = "Eastern Plaguelands", x = 22.2, y = 63.5 },
            chain = { 6133, 6022, 6042, 6135, 6136, 6163 },
            chainSteps = {
                [6133] = { npc = "Nathanos Blightcaller", zone = "Eastern Plaguelands", x = 22.2, y = 63.5,
                           note = "The Ranger Lord's Behest: 8 Woodsman, 8 Ranger, 8 Pathstrider y el registro, en el Pabellón Quel'Lithien" },
                [6022] = { npc = "Nathanos Blightcaller", zone = "Eastern Plaguelands", x = 22.2, y = 63.5,
                           note = "To Kill With Purpose: 7 Podredumbres vivas en 10 minutos (Cruce de Corin)" },
                [6042] = { npc = "Nathanos Blightcaller", zone = "Eastern Plaguelands", x = 22.2, y = 63.5,
                           note = "Un-Life's Little Annoyances: 20 Noxious y 10 Monstrous Plaguebat" },
                [6135] = { npc = "Nathanos Blightcaller", zone = "Eastern Plaguelands", x = 22.2, y = 63.5,
                           note = "Duskwing, Oh How I Hate Thee...: el élite Duskwing" },
                [6136] = { npc = "Nathanos Blightcaller", zone = "Eastern Plaguelands", x = 22.2, y = 63.5,
                           note = "The Corpulent One: el élite Borelgore" },
            },
            objectives = {
                { text = "Cabeza de Ramstein the Gorger", where = "inside",
                  hint = "Plaza del Matadero: mata a los Venom Belcher y Bile Spewer para que salga" },
            },
            summary = "Nathanos está en la Granja Marris. Es la única misión de Horda del ala.",
            verified = false,
        },
    },
}
