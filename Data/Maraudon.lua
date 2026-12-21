-- Maraudon - Desolace
-- Revisado contra la guía de misiones de Forever de Warcraft Tavern (IDs y niveles
-- de Forever). Esa guía avisa que se basó en Classic porque Maraudon no estaba en
-- la beta, así que todo sigue sin verificar en el juego. Las coordenadas que no
-- daba ninguna fuente se dejaron vacías para no marcar puntos falsos.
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
    names = { enUS = "Maraudon" },
    aliases = { "maraudon" },
    -- Las guías de Forever no coinciden (46-55, o 45-53 y 48-57 para el interior).
    minLevel = 45,
    maxLevel = 55,
    entrance = { npc = "Valle de las Lanzas", zone = "Desolace", x = 29.1, y = 62.5 },

    quests = {
        -- General (ambas facciones)
        {
            id = 7028,
            title = "Twisted Evils",
            level = 47,
            giver = { npc = "Willow", zone = "Desolace", x = 62.0, y = 40.0 },
            objectives = {
                { text = "25 Tallas de cristal theradriano", where = "both",
                  hint = "Las sueltan los enemigos de adentro; el Profeta sin nombre (afuera) siempre suelta una y reaparece" },
            },
            summary = "Willow está en la Cabaña de Kormek, cerca de la Fortaleza Thunderaxe. En "
                .. "Forever piden 25 tallas (en Classic eran 15). Se completa sola mientras limpias.",
            verified = false,
        },
        {
            id = 7067,
            title = "The Pariah's Instructions",
            level = 48,
            giver = { npc = "Centauro Paria", zone = "Desolace", x = 50.4, y = 86.7 },
            objectives = {
                { text = "Amuleto de los espíritus", where = "outside",
                  hint = "Lo suelta el Profeta sin nombre, en las cuevas antes del portal" },
                { text = "Gema del 1er Khan (Kolk)", where = "outside", hint = "Zona central, antes del portal" },
                { text = "Gema del 2do Khan (Gelk)", where = "outside", hint = "Lado morado, antes del portal" },
                { text = "Gema del 3er Khan (Magra)", where = "outside", hint = "Lado naranja, antes del portal" },
                { text = "Gema del 4to Khan (Maraudos)", where = "inside", hint = "Dentro del ala morada" },
                { text = "Gema del 5to Khan (Veng)", where = "inside", hint = "Dentro del ala naranja" },
            },
            summary = "Mata al Profeta sin nombre y usa su Amuleto de los espíritus sobre los cinco "
                .. "Khanes; las gemas forman el Amuleto de la Unión. Tres Khanes están AFUERA: "
                .. "hazlos antes de entrar. El Paria camina al sur de Mannoroc Coven. La ubicación "
                .. "de cada Khan viene de Classic. No se puede compartir.",
            verified = false,
        },
        {
            id = 7044,
            title = "Legends of Maraudon",
            level = 49,
            giver = { npc = "Cavindra", zone = "Desolace", x = 31.9, y = 63.8, where = "outside" },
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
                { text = "Seguir a Celebras hasta que termine el ritual", where = "inside",
                  hint = "Justo después de entregar Legends of Maraudon" },
            },
            summary = "Celebras arma el Cetro de Celebras con las piezas. El cetro sirve para "
                .. "entrar directo a la parte interior (Earth Song Falls) desde afuera, usándolo "
                .. "donde está el primer Khan. Ideal para repetir la dungeon. No se puede compartir.",
            verified = false,
        },
        {
            id = 7066,
            title = "Seed of Life",
            level = 51,
            giver = { npc = "Espíritu de Zaetar", zone = "Maraudon" },
            turnIn = { npc = "Keeper Remulos", zone = "Moonglade", x = 36.2, y = 41.8 },
            objectives = {
                { text = "Llevar la Semilla de la vida a Remulos", where = "elsewhere",
                  hint = "Santuario de Remulos, Moonglade" },
            },
            summary = "El Espíritu de Zaetar aparece después de matar a la Princesa Theradras, el "
                .. "último jefe. Habla con él antes de salir. La semilla te la da con la misión. "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 93404,
            title = "Rot and Regret",
            level = 49,
            giver = { npc = "Woodwyrd", zone = "Shen'dralas", x = 69.7, y = 71.8 },
            prereq = { 93594 },
            chainSteps = {
                [93594] = { npc = "Mithera", zone = "Shen'dralas", x = 53.3, y = 76.0, note = "Word of the Woods" },
            },
            objectives = {
                { text = "Vial de agua de Earth Song", where = "inside",
                  hint = "Se llena en un géiser cerca de la pelea con Rotgrip" },
                { text = "Apagar el Anciano en llamas de Woodwyrd", where = "elsewhere",
                  hint = "Al volver con Woodwyrd" },
            },
            summary = "Misión nueva de Forever. Requiere antes Word of the Woods, de Mithera. "
                .. "Woodwyrd está en el este de Shen'dralas; la zona exacta está por verificar.",
            verified = false,
        },

        -- Alianza
        {
            id = 7070,
            title = "Shadowshard Fragments",
            level = 42,
            faction = "Alliance",
            giver = { npc = "Archmage Tervosh", zone = "Dustwallow Marsh", x = 66.4, y = 49.3 },
            objectives = {
                { text = "10 Fragmentos sombríos", where = "outside",
                  hint = "Los sueltan los Retumbadores y Machacadores de fragmento sombrío (élite), justo afuera de la entrada" },
            },
            summary = "Tervosh está en Theramore. Los elementales están en las cuevas antes del "
                .. "portal: termínala antes de entrar.",
            verified = false,
        },
        {
            id = 7041,
            title = "Vyletongue Corruption",
            level = 47,
            faction = "Alliance",
            giver = { npc = "Talendria", zone = "Desolace", x = 68.5, y = 8.9 },
            objectives = {
                { text = "Llenar el vial cerúleo", where = "outside",
                  hint = "En un estanque de cristales naranjas, camino de la derecha donde se divide la cueva, antes del portal naranja" },
                { text = "Curar 8 Enredaderas de Vylestem", where = "inside",
                  hint = "Dentro del ala naranja; cada una suelta un Vástago nocivo que hay que matar" },
            },
            summary = "Talendria está en Nijel's Point. Ojo: el vial se llena AFUERA, antes de entrar, "
                .. "y el agua azul de Cavindra no sirve. Los Vástagos son inmunes a naturaleza. "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 7065,
            title = "Corruption of Earth and Seed",
            level = 51,
            faction = "Alliance",
            giver = { npc = "Keeper Marandis", zone = "Desolace", x = 63.8, y = 10.7 },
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
            giver = { npc = "Uthel'nay", zone = "Orgrimmar", x = 39.2, y = 86.3 },
            objectives = {
                { text = "10 Fragmentos sombríos", where = "outside",
                  hint = "Los sueltan los Retumbadores y Machacadores de fragmento sombrío (élite), justo afuera de la entrada" },
            },
            summary = "Uthel'nay está en el Valle de los Espíritus de Orgrimmar. Los elementales "
                .. "están en las cuevas antes del portal: termínala antes de entrar.",
            verified = false,
        },
        {
            id = 7029,
            title = "Vyletongue Corruption",
            level = 47,
            faction = "Horde",
            giver = { npc = "Vark Battlescar", zone = "Desolace", x = 23.2, y = 70.3 },
            objectives = {
                { text = "Llenar el vial cerúleo", where = "outside",
                  hint = "En un estanque de cristales naranjas, camino de la derecha donde se divide la cueva, antes del portal naranja" },
                { text = "Curar 8 Enredaderas de Vylestem", where = "inside",
                  hint = "Dentro del ala naranja; cada una suelta un Vástago nocivo que hay que matar" },
            },
            summary = "Vark está en Shadowprey Village. Ojo: el vial se llena AFUERA, antes de entrar, "
                .. "y el agua azul de Cavindra no sirve. Los Vástagos son inmunes a naturaleza. "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 7064,
            title = "Corruption of Earth and Seed",
            level = 51,
            faction = "Horde",
            giver = { npc = "Selendra", zone = "Desolace", x = 26.9, y = 77.7 },
            objectives = {
                { text = "Matar a la Princesa Theradras", where = "inside",
                  hint = "Último jefe, en Earth Song Falls" },
            },
            summary = "Selendra está en Shadowprey Village. Al matar a la Princesa aparece el "
                .. "Espíritu de Zaetar con la misión Seed of Life.",
            verified = false,
        },
        {
            id = 96776,
            title = "An'she's Radiance",
            level = 51,
            faction = "Horde",
            giver = { npc = "Olana Brighthoof", zone = "Mulgore", x = 32.6, y = 24.2 },
            objectives = {
                { text = "Resplandor de An'she", where = "inside",
                  hint = "En el Fragmento de luz pura (un objeto, no lo suelta nadie), detrás de Landslide" },
            },
            summary = "Misión nueva de Forever. Olana está en Skywatcher Plateau, Mulgore. Landslide "
                .. "está en la caverna central del interior.",
            verified = false,
        },
    },
}
