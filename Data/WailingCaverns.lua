-- Cuevas de los Lamentos (Wailing Caverns) - Los Baldíos
-- Fuentes de Forever: Warcraft Tavern (wailing-caverns-quests y wailing-caverns; IDs de
-- forever.warcraftdb.com) y Method. Warcraft Tavern dice que las misiones vienen de
-- Classic sin cambios, salvo las recompensas.
-- - `level` es el nivel de Warcraft Tavern (Method da 15 para Leaders of the Fang).
-- - Las cantidades de Deviate Hides (20) y Smart Drinks (6) salen de una parte de la
--   guía que no se leyó textual; coinciden con Classic.
-- - Entrada: coordenadas de Warcraft Tavern. Ninguna fuente da coordenadas de NPCs.
--
-- Afuera: la cueva de entrada (Caverna de las Brumas) con élites, y arriba de la
-- entrada, en la montaña, Ebru, Nalpak y Falla Sagewind. Mad Magglish anda en sigilo
-- cerca de la entrada.
-- Jefes (ruta de Warcraft Tavern): Lady Anacondra, Lord Cobrahn, Kresh, Lord Pythas,
-- Lord Serpentis, Skum y Verdan the Everliving; después se escolta al Discípulo de
-- Naralex hasta Mutanus the Devourer. Raro: Deviate Faerie Dragon.
local _, ns = ...

ns.RegisterDungeon{
    key = "wc",
    name = "Cuevas de los Lamentos",
    names = { enUS = "Wailing Caverns" },
    aliases = { "cuevas de los lamentos", "cueva de los lamentos", "lamentos",
                "wailing caverns", "wailing" },
    minLevel = 15,
    maxLevel = 24,
    entrance = { npc = "Cueva junto a las Charcas Olvidadas", zone = "The Barrens", x = 46.0, y = 36.3,
                 note = "La boca de la cueva lleva a la Caverna de las Brumas, con élites; baja "
                     .. "hasta una caverna grande con agua donde está el portal. Ebru, Nalpak "
                     .. "y Falla Sagewind están arriba, en la montaña sobre la entrada." },

    quests = {
        -- General (ambas facciones)
        {
            id = 1487,
            title = "Deviate Eradication",
            level = 15,
            giver = { npc = "Ebru", zone = "Cuevas de los Lamentos", where = "outside" },
            objectives = {
                { text = "Matar 7 Deviate Ravager", where = "inside" },
                { text = "Matar 7 Deviate Viper", where = "inside" },
                { text = "Matar 7 Deviate Shambler", where = "inside" },
                { text = "Matar 7 Deviate Dreadfang", where = "inside" },
            },
            summary = "Ebru está en la cueva de arriba de la entrada, en la montaña. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 1486,
            title = "Deviate Hides",
            level = 13,
            giver = { npc = "Nalpak", zone = "Cuevas de los Lamentos", where = "outside" },
            objectives = {
                { text = "20 Pieles descarriadas", where = "both",
                  hint = "Las sueltan las bestias élite descarriadas, afuera y adentro (también Kresh)" },
            },
            summary = "Nalpak está en la cueva de arriba de la entrada, junto a Ebru. Method "
                .. "avisa que suele hacer falta más de una pasada. Se puede compartir.",
            verified = false,
        },
        {
            id = 959,
            title = "Trouble at the Docks",
            level = 14,
            giver = { npc = "Crane Operator Bigglefuzz", zone = "The Barrens", x = 63.1, y = 37.6 },
            objectives = {
                { text = "Oporto de 99 años", where = "outside",
                  hint = "Lo tiene Mad Magglish, en sigilo cerca de la entrada de la cueva" },
            },
            summary = "Bigglefuzz está en Ratchet. Se puede compartir.",
            verified = false,
        },
        {
            id = 1491,
            title = "Smart Drinks",
            level = 13,
            giver = { npc = "Mebok Mizzyrix", zone = "The Barrens", x = 62.4, y = 37.6 },
            prereq = { 865 },
            chain = { 865, 1491 },
            chainSteps = {
                [865] = { npc = "Mebok Mizzyrix", zone = "The Barrens", x = 62.4, y = 37.6,
                          note = "Raptor Horns: 5 Cuernos de raptor intactos de los Sunscale Scytheclaw alrededor de Ratchet" },
            },
            objectives = {
                { text = "6 Esencias de lamento", where = "both",
                  hint = "Las sueltan los Ectoplasmas en evolución, afuera y adentro" },
            },
            summary = "Mebok está en Ratchet. Method avisa que suele hacer falta más de una "
                .. "pasada. No se puede compartir.",
            verified = false,
        },
        {
            id = 6981,
            title = "The Glowing Shard",
            level = 15,
            startsFrom = { item = "Fragmento brillante", zone = "Cuevas de los Lamentos" },
            turnIn = { npc = "Falla Sagewind", zone = "Cuevas de los Lamentos", mapID = 1413, x = 48.2, y = 32.8 },
            objectives = {
                { text = "Hablar con Sputtervalve", where = "elsewhere",
                  hint = "En Ratchet, cerca del maestro de vuelo (solo diálogo)" },
                { text = "Llevar el fragmento a Falla Sagewind", where = "outside",
                  hint = "Arriba de la montaña sobre la entrada" },
            },
            summary = "Mutanus the Devourer suelta el fragmento que inicia la misión. Después "
                .. "sigue In Nightmares, que se entrega a Hamuul Runetotem (Cima del Trueno) o "
                .. "a Mathrengyl Bearwalker (Darnassus). No se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 962,
            title = "Serpentbloom",
            level = 14,
            faction = "Horde",
            giver = { npc = "Apothecary Zamah", zone = "Thunder Bluff", x = 22.8, y = 20.9 },
            objectives = {
                { text = "10 Serpenflores", where = "both",
                  hint = "Plantas que aparecen al azar, adentro y afuera" },
            },
            summary = "Zamah está en la cueva de la Elevación de los Espíritus, en Cima del "
                .. "Trueno (Method dice las Pozas de la Visión). Se puede compartir.",
            verified = false,
        },
        {
            id = 914,
            title = "Leaders of the Fang",
            level = 10,
            faction = "Horde",
            giver = { npc = "Nara Wildmane", zone = "Thunder Bluff", x = 75.7, y = 31.6 },
            prereq = { 1490 },
            chain = { 886, 870, 877, 880, 1489, 1490, 914 },
            chainSteps = {
                [886] = { npc = "Arch Druid Hamuul Runetotem", zone = "Thunder Bluff", x = 78.1, y = 28.6,
                          note = "The Barrens Oases: ve con Tonga Runetotem al Cruce" },
                [870] = { npc = "Tonga Runetotem", zone = "The Barrens", x = 52.2, y = 31.0,
                          note = "The Forgotten Pools: bucea en el estanque del oasis noroeste" },
                [877] = { npc = "Tonga Runetotem", zone = "The Barrens", x = 52.2, y = 31.0,
                          note = "The Stagnant Oasis: planta las semillas en la Fisura burbujeante del oasis sureste" },
                [880] = { npc = "Tonga Runetotem", zone = "The Barrens", x = 52.2, y = 31.0,
                          note = "Altered Beings: 8 Caparazones de tortuga alterados en el oasis sureste" },
                [1489] = { npc = "Tonga Runetotem", zone = "The Barrens", x = 52.2, y = 31.0,
                           note = "Hamuul Runetotem: vuelve con Hamuul a Cima del Trueno" },
                [1490] = { npc = "Arch Druid Hamuul Runetotem", zone = "Thunder Bluff", x = 78.1, y = 28.6,
                           note = "Nara Wildmane: habla con Nara, ahí cerca" },
            },
            objectives = {
                { text = "Matar a Lady Anacondra", where = "inside", hint = "Círculo ritual en las cornisas de la caverna central" },
                { text = "Matar a Lord Cobrahn", where = "inside", hint = "Ala izquierda, subiendo un camino" },
                { text = "Matar a Lord Pythas", where = "inside", hint = "Ala grande, después de Kresh" },
                { text = "Matar a Lord Serpentis", where = "inside", hint = "Ala grande" },
            },
            summary = "Nara y Hamuul están en la Elevación de los Ancianos de Cima del Trueno. "
                .. "Method dice que la cadena empieza en The Forgotten Pools y pide nivel 15. "
                .. "Matar a los cuatro Señores abre la escolta hacia Mutanus. "
                .. "No se puede compartir.",
            verified = false,
        },
    },
}
