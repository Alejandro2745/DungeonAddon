-- Maraudon - Desolace
-- Datos de la versión clásica (IDs tomados de warcraft.wiki.gg). Todo queda
-- sin verificar hasta comprobarlo en WoW Forever. Las coordenadas que no
-- aparecían en las fuentes se dejaron vacías para no marcar puntos falsos.
--
-- Partes de Maraudon que usan las pistas:
--   "Antes del portal": las cuevas abiertas, fuera de la instancia.
--   Ala naranja (Foulspore Cavern): Noxxion, Razorlash.
--   Ala morada (Wicked Grotto): Lord Vyletongue, Celebras el Maldito.
--   Interior (Earth Song Falls): Landslide, Rotgrip, Princesa Theradras.
local _, ns = ...

ns.RegisterDungeon{
    key = "mara",
    name = "Maraudon",
    aliases = { "maraudon" },
    minLevel = 45,
    maxLevel = 52,
    entrance = { npc = "Valle de las Lanzas", zone = "Desolace", x = 29.1, y = 62.5 },

    quests = {
        -- General (ambas facciones)
        {
            id = 7028,
            title = "Twisted Evils",
            level = 47,
            giver = { npc = "Willow", zone = "Desolace", x = 62.0, y = 40.0 },
            objectives = {
                { text = "15 Tallas de cristal theradriano", where = "both",
                  hint = "Las sueltan muchos enemigos de Maraudon; el Profeta sin nombre siempre la suelta" },
            },
            summary = "Willow está en la Cabaña de Kormek. Las tallas caen casi de cualquier enemigo, "
                .. "así que se completa sola mientras limpias. Los diablillos justo al entrar por el "
                .. "lado morado son una buena fuente.",
            verified = false,
        },
        {
            id = 7067,
            title = "The Pariah's Instructions",
            level = 48,
            giver = { npc = "Centauro Paria", zone = "Desolace", x = 45.0, y = 86.0 },
            objectives = {
                { text = "Profeta sin nombre", where = "outside",
                  hint = "En las cuevas antes del portal" },
                { text = "1er Khan", where = "outside", hint = "Zona central, antes del portal" },
                { text = "2do Khan", where = "outside", hint = "Lado morado, antes del portal" },
                { text = "3er Khan", where = "outside", hint = "Lado naranja, antes del portal" },
                { text = "4to Khan", where = "inside", hint = "Dentro del ala morada" },
                { text = "5to Khan", where = "inside", hint = "Dentro del ala naranja" },
            },
            summary = "Hay que derrotar al Profeta sin nombre y a los cinco Khanes para formar el "
                .. "Amuleto de la Unión. Tres Khanes y el Profeta están AFUERA, en las cuevas antes "
                .. "del portal: hazlos antes de entrar. El Paria camina en el sur de Desolace, "
                .. "entre (43, 85) y (50, 86).",
            verified = false,
        },
        {
            id = 7044,
            title = "Legends of Maraudon",
            level = 49,
            giver = { npc = "Cavindra", zone = "Maraudon" },
            turnIn = { npc = "Celebras el Redimido", zone = "Maraudon" },
            chain = { 7044, 7046 },
            objectives = {
                { text = "Vara celebriana", where = "inside",
                  hint = "La suelta Noxxion, en el ala naranja" },
                { text = "Diamante celebriano", where = "inside",
                  hint = "Lo suelta Lord Vyletongue, en el ala morada" },
                { text = "Derrotar a Celebras el Maldito", where = "inside",
                  hint = "En el puente entre el ala naranja y la morada" },
            },
            summary = "Cavindra es una dríade que está en un estanque de las cuevas AFUERA, del lado "
                .. "naranja, antes del portal. Junta las dos piezas, mata a Celebras el Maldito y "
                .. "habla con su espíritu (Celebras el Redimido) para entregarla.",
            verified = false,
        },
        {
            id = 7046,
            title = "The Scepter of Celebras",
            level = 49,
            giver = { npc = "Celebras el Redimido", zone = "Maraudon" },
            prereq = { 7044 },
            chain = { 7044, 7046 },
            objectives = {
                { text = "Esperar a que Celebras cree el cetro", where = "inside",
                  hint = "Justo después de entregar Legends of Maraudon" },
            },
            summary = "Celebras arma el Cetro de Celebras con las piezas. En la versión clásica el "
                .. "cetro abre un portal directo a la parte interior (Earth Song Falls), usándolo "
                .. "donde está el primer Khan, antes del portal. Comprueba si en WoW Forever "
                .. "sigue funcionando como llave.",
            verified = false,
        },
        {
            id = 7066,
            title = "Seed of Life",
            level = 51,
            giver = { npc = "Espíritu de Zaetar", zone = "Maraudon" },
            turnIn = { npc = "Remulos", zone = "Moonglade", x = 36.2, y = 41.8 },
            objectives = {
                { text = "Llevar la Semilla de la vida a Remulos", where = "elsewhere",
                  hint = "Santuario de Remulos, Moonglade" },
            },
            summary = "El Espíritu de Zaetar aparece después de matar a la Princesa Theradras, el "
                .. "último jefe. Habla con él antes de salir de la dungeon.",
            verified = false,
        },

        -- Alianza
        {
            id = 7070,
            title = "Shadowshard Fragments",
            level = 42,
            faction = "Alliance",
            giver = { npc = "Archmage Tervosh", zone = "Dustwallow Marsh" },
            objectives = {
                { text = "10 Fragmentos sombríos", where = "outside",
                  hint = "Los elementales de piedra morada de las cuevas antes del portal (por verificar)" },
            },
            summary = "Tervosh está en Theramore. Los fragmentos salen de los elementales de piedra "
                .. "morada; en la versión clásica están en las cuevas de afuera, del lado morado.",
            verified = false,
        },
        {
            id = 7041,
            title = "Vyletongue Corruption",
            level = 47,
            faction = "Alliance",
            giver = { npc = "Talendria", zone = "Desolace" },
            objectives = {
                { text = "Llenar el vial cerúleo", where = "outside",
                  hint = "En cualquier estanque de cristales naranjas, camino de la derecha antes del portal naranja" },
                { text = "Curar 8 Enredaderas de Vylestem", where = "inside",
                  hint = "Dentro del ala naranja; cada una suelta un Vástago nocivo que hay que matar" },
            },
            summary = "Talendria está en Nijel's Point. Ojo: el vial se llena AFUERA, antes de entrar. "
                .. "Si entras sin llenarlo tendrás que salir. Los Vástagos son inmunes a naturaleza.",
            verified = false,
        },
        {
            id = 7065,
            title = "Corruption of Earth and Seed",
            level = 51,
            faction = "Alliance",
            giver = { npc = "Keeper Marandis", zone = "Desolace" },
            objectives = {
                { text = "Matar a la Princesa Theradras", where = "inside",
                  hint = "Último jefe, en Earth Song Falls" },
            },
            summary = "Keeper Marandis está en Nijel's Point. Al matar a la Princesa aparece el "
                .. "Espíritu de Zaetar con la misión Seed of Life.",
            verified = false,
        },

        -- Horda
        {
            id = 7068,
            title = "Shadowshard Fragments",
            level = 42,
            faction = "Horde",
            giver = { npc = "Uthel'nay", zone = "Orgrimmar" },
            objectives = {
                { text = "10 Fragmentos sombríos", where = "outside",
                  hint = "Los elementales de piedra morada de las cuevas antes del portal (por verificar)" },
            },
            summary = "Uthel'nay está en el Valle de los Espíritus de Orgrimmar. Los fragmentos salen "
                .. "de los elementales de piedra morada; en la versión clásica están en las cuevas de "
                .. "afuera, del lado morado.",
            verified = false,
        },
        {
            id = 7029,
            title = "Vyletongue Corruption",
            level = 47,
            faction = "Horde",
            giver = { npc = "Vark Battlescar", zone = "Desolace" },
            objectives = {
                { text = "Llenar el vial cerúleo", where = "outside",
                  hint = "En cualquier estanque de cristales naranjas, camino de la derecha antes del portal naranja" },
                { text = "Curar 8 Enredaderas de Vylestem", where = "inside",
                  hint = "Dentro del ala naranja; cada una suelta un Vástago nocivo que hay que matar" },
            },
            summary = "Vark está en Shadowprey Village. Ojo: el vial se llena AFUERA, antes de entrar. "
                .. "Si entras sin llenarlo tendrás que salir. Los Vástagos son inmunes a naturaleza.",
            verified = false,
        },
        {
            id = 7064,
            title = "Corruption of Earth and Seed",
            level = 51,
            faction = "Horde",
            giver = { npc = "Selendra", zone = "Desolace" },
            objectives = {
                { text = "Matar a la Princesa Theradras", where = "inside",
                  hint = "Último jefe, en Earth Song Falls" },
            },
            summary = "Selendra está cerca de Shadowprey Village. Al matar a la Princesa aparece el "
                .. "Espíritu de Zaetar con la misión Seed of Life.",
            verified = false,
        },
    },
}
