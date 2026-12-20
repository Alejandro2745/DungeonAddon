-- Profundidades de Roca Negra (Blackrock Depths) - Montaña Roca Negra
-- Fuentes: Warcraft Tavern (blackrock-depths-quests y blackrock-depths), comprobada
-- misión por misión con Wowhead Forever (todos los IDs existen) y warcraft.wiki.gg.
-- Method da 404. Correcciones de esa revisión: Heart of the Mountain no dice cuántas
-- llaves; en A Taste of Flame la muda la da la misión; Angerforge pide antes la escolta
-- de Grark Lorkrub.
-- - Las dos guías dicen que están basadas en Classic porque la dungeon no se podía
--   jugar en la beta de Forever: puede haber cambios.
-- - `level` es el nivel de la misión (QuestieDB). Entrada aproximada del usuario (29, 64).
-- - Coordenadas de QuestieDB (Forever), salvo Jalinda Sprig (83, 68, de la wiki),
--   Ragnar y Enohar (vistos en el juego), Thrall, Magni y Archesonus.
-- - Las misiones que solo mandan a hablar con alguien van como pasos de la cadena.
--
-- Recorrido: Bloque de Detención (Gerstahn suelta la Llave de celda; Lord Roccor,
-- Houndmaster Grebmar), Anillo de la Ley (jefe al azar), Autopista Hierro Negro
-- (Bael'gar), Ciudad Forjatiniebla (Lord Incendius en el puente), Sala de Artesanía
-- (Fineous Darkvire), Cámara Negra (Warder Stilgiss, Verek, Watchman Doomgrip),
-- Santuario de Thaurissan (Pyromancer Loregrain), Guarnición Oeste (General
-- Angerforge), Manufactoría (Golem Lord Argelmach), Tragapinta Sombrío (Hurley,
-- Phalanx, Ribbly, Plugger), Ambassador Flamelash, Panzor (raro), Los Siete, Magmus
-- y Emperor Dagran Thaurissan (con Princess Moira).
local _, ns = ...

local IN = "Profundidades de Roca Negra"

ns.RegisterDungeon{
    key = "brd",
    name = "Profundidades de Roca Negra",
    names = { enUS = "Blackrock Depths" },
    aliases = { "profundidades de roca negra", "profundidades", "roca negra", "blackrock depths", "brd" },
    minLevel = 52,
    maxLevel = 60,
    -- Coordenada aproximada del usuario: no está seguro de que sea la entrada exacta.
    entrance = { npc = "Montaña Roca Negra", zone = "Searing Gorge", x = 29.0, y = 64.0,
                 note = "Entra a la Montaña Roca Negra por la Garganta de Fuego o las Estepas "
                     .. "Ardientes, sube por la gran cadena al centro, baja por la Tumba de "
                     .. "Forjador y otra cadena, cruza la Cantera y entra a la Mampostería: el "
                     .. "portal está al fondo. La Llave Forjatiniebla (Dark Iron Legacy) abre "
                     .. "la puerta a la Guarnición y la ciudad; la Llave de celda que suelta "
                     .. "Gerstahn abre las celdas de Kharan y Gor'shak." },

    quests = {
        -- General (ambas facciones)
        {
            id = 3802,
            title = "Dark Iron Legacy",
            level = 52,
            giver = { npc = "Franclorn Forgewright", zone = "Burning Steppes", x = 29.0, y = 28.9, where = "outside" },
            turnIn = { npc = "Monumento de Franclorn Forgewright", zone = IN },
            prereq = { 3801 },
            chain = { 3801, 3802 },
            chainSteps = {
                [3801] = { npc = "Franclorn Forgewright", zone = "Burning Steppes", x = 29.0, y = 28.9,
                           note = "Dark Iron Legacy (1): solo se le ve muerto, sobre el sarcófago de la estructura colgante sobre el Puente Fundido" },
            },
            objectives = {
                { text = "Hierrofiel", where = "inside", hint = "Lo suelta Fineous Darkvire (Sala de Artesanía)" },
            },
            summary = "Franclorn es un fantasma dentro de la Montaña, fuera del portal: hay que "
                .. "morir para verlo. Se entrega en su monumento, detrás de Pyromancer "
                .. "Loregrain. Recompensa: la Llave Forjatiniebla.",
            verified = false,
        },
        {
            id = 7848,
            title = "Attunement to the Core",
            level = 60,
            giver = { npc = "Lothos Riftwaker", zone = "Searing Gorge", x = 32.1, y = 94.7, where = "outside" },
            objectives = {
                { text = "Fragmento del Núcleo", where = "inside", hint = "Junto al portal de Núcleo de Magma, al final del Puente Fundido" },
            },
            summary = "Lothos está dentro de la Montaña, fuera del portal. Permite entrar a "
                .. "Núcleo de Magma sin cruzar la dungeon. Se puede compartir.",
            verified = false,
        },
        {
            id = 4201,
            title = "The Love Potion",
            level = 54,
            giver = { npc = "Mistress Nagmara", zone = IN },
            objectives = {
                { text = "4 Sangrecita", where = "elsewhere", hint = "Herboristería o subasta" },
                { text = "10 Vetas de plata gigante", where = "elsewhere", hint = "De los gigantes de Azshara (Cliff Breaker, Thunderer, Walker)" },
                { text = "Vial lleno de Nagmara", where = "elsewhere",
                  hint = "Usa el vial en el estanque de lo alto de las Termas Golakka (Cráter de Un'Goro)" },
            },
            summary = "Nagmara está en el Tragapinta Sombrío. No se puede compartir.",
            verified = false,
        },
        {
            id = 4136,
            title = "Ribbly Screwspigot",
            level = 53,
            giver = { npc = "Yuka Screwspigot", zone = "Burning Steppes", x = 66.1, y = 22.0 },
            prereq = { 4324 },
            chain = { 4324, 4136 },
            chainSteps = {
                [4324] = { npc = "Yorba Screwspigot", zone = "Tanaris", x = 67.0, y = 24.0, note = "Yuka Screwspigot: en Puerto Bonvapor; te manda con Yuka en la Cresta de la Llama" },
            },
            objectives = {
                { text = "Cabeza de Ribbly", where = "inside",
                  hint = "Ribbly está en el Tragapinta Sombrío; provócalo con el diálogo (vienen sus compinches)" },
            },
            summary = "Yuka está en la Cresta de la Llama. No se puede compartir.",
            verified = false,
        },
        {
            id = 4123,
            title = "The Heart of the Mountain",
            level = 55,
            giver = { npc = "Maxwort Uberglint", zone = "Burning Steppes", x = 65.2, y = 23.9 },
            objectives = {
                { text = "Abrir todos los cofres de reliquias", where = "inside",
                  hint = "Cámara Negra; las Llaves de cofre de reliquias las sueltan los enanos de adentro" },
                { text = "Corazón de la Montaña", where = "inside",
                  hint = "Mata a los Warbringer Construct y a Watchman Doomgrip; está en la caja secreta bajo el Cofre Oscuro" },
            },
            summary = "Maxwort está en la Cresta de la Llama. Se puede compartir.",
            verified = false,
        },
        {
            id = 4024,
            title = "A Taste of Flame",
            level = 58,
            giver = { npc = "Cyrus Therepentous", zone = "Burning Steppes", x = 95.1, y = 31.6 },
            prereq = { 4023 },
            chain = { 4023, 4024 },
            chainSteps = {
                [4023] = { npc = "Cyrus Therepentous", zone = "Burning Steppes", x = 95.1, y = 31.6,
                           note = "A Taste of Flame: una Muda de dragón negro (Frenzied Black Drake, afuera de la cueva de Cyrus)" },
            },
            objectives = {
                { text = "Matar a Bael'gar", where = "inside", hint = "Al oeste de la Autopista Hierro Negro" },
                { text = "Esencia ígnea encerrada", where = "inside", hint = "Usa la Muda alterada (te la da la misión) sobre sus restos" },
            },
            summary = "Cyrus está en la Roca Deslizante. Antes de 4023 va la cadena Divine "
                .. "Retribution (3441). No se puede compartir.",
            verified = false,
        },

        -- Alianza
        {
            id = 4286,
            title = "The Good Stuff",
            level = 56,
            faction = "Alliance",
            giver = { npc = "Oralius", zone = "Burning Steppes", x = 84.6, y = 68.7 },
            objectives = {
                { text = "20 Riñoneras Hierro Negro", where = "inside", hint = "Las sueltan los enanos Hierro Negro" },
            },
            summary = "Oralius está en las Estepas Ardientes. Se puede compartir.",
            verified = false,
        },
        {
            id = 4262,
            title = "Overmaster Pyron",
            level = 52,
            faction = "Alliance",
            giver = { npc = "Jalinda Sprig", zone = "Burning Steppes", x = 83.0, y = 68.0 },
            objectives = {
                { text = "Matar a Overmaster Pyron", where = "outside", hint = "En la Cantera, dentro de la Montaña, junto al portal" },
            },
            summary = "Jalinda está en las Estepas Ardientes. Sigue Incendius!. Se puede compartir.",
            verified = false,
        },
        {
            id = 4263,
            title = "Incendius!",
            level = 56,
            faction = "Alliance",
            giver = { npc = "Jalinda Sprig", zone = "Burning Steppes", x = 83.0, y = 68.0 },
            prereq = { 4262 },
            objectives = {
                { text = "Matar a Lord Incendius", where = "inside", hint = "En el puente central de la Ciudad Forjatiniebla" },
            },
            summary = "No se puede compartir.",
            verified = false,
        },
        {
            id = 4341,
            title = "Kharan Mighthammer",
            level = 59,
            faction = "Alliance",
            giver = { npc = "King Magni Bronzebeard", zone = "Ironforge", x = 39.1, y = 56.2 },
            turnIn = { npc = "Kharan Mighthammer", zone = IN },
            prereq = { 3701 },
            chain = { 3702, 3701, 4341, 4342, 4361 },
            chainSteps = {
                [3702] = { npc = "Royal Historian Archesonus", zone = "Ironforge", x = 38.4, y = 55.2,
                           note = "The Smoldering Ruins of Thaurissan: escucha su historia" },
                [3701] = { npc = "Royal Historian Archesonus", zone = "Ironforge", x = 38.4, y = 55.2,
                           note = "The Smoldering Ruins of Thaurissan (2): revisa las reliquias de las Ruinas de Thaurissan (Estepas Ardientes) y vuelve con él" },
                [4342] = { npc = "Kharan Mighthammer", zone = IN, note = "Kharan's Tale: agota su diálogo" },
                [4361] = { npc = "Kharan Mighthammer", zone = IN, note = "The Bearer of Bad News: habla con Magni en Forjaz" },
            },
            objectives = {
                { text = "Encontrar a Kharan Mighthammer", where = "inside",
                  hint = "En una celda del pasillo cerca de la entrada; abre con la Llave de celda de Gerstahn" },
            },
            summary = "Después sigue The Fate of the Kingdom. No se puede compartir.",
            verified = false,
        },
        {
            id = 4362,
            title = "The Fate of the Kingdom",
            level = 59,
            faction = "Alliance",
            giver = { npc = "King Magni Bronzebeard", zone = "Ironforge", x = 39.1, y = 56.2 },
            turnIn = { npc = "Princess Moira Bronzebeard", zone = IN },
            prereq = { 4361 },
            chain = { 4361, 4362, 4363 },
            chainSteps = {
                [4361] = { npc = "Kharan Mighthammer", zone = IN, note = "The Bearer of Bad News: habla con Magni en Forjaz" },
                [4363] = { npc = "Princess Moira Bronzebeard", zone = IN, note = "The Princess's Surprise: habla con Magni en Forjaz" },
            },
            objectives = {
                { text = "Matar a Emperor Dagran Thaurissan sin matar a Moira", where = "inside",
                  hint = "Moira ataca hasta que muere el emperador" },
            },
            summary = "No se puede compartir.",
            verified = false,
        },
        {
            id = 4126,
            title = "Hurley Blackbreath",
            level = 55,
            faction = "Alliance",
            giver = { npc = "Ragnar Thunderbrew", zone = "Dun Morogh", x = 46.8, y = 52.4 },
            chain = { 4128, 4126 },
            chainSteps = {
                [4128] = { npc = "Enohar Thunderbrew", zone = "Blasted Lands", x = 63.6, y = 20.6,
                           note = "Ragnar Thunderbrew (opcional): Enohar, en el Bastión de "
                           .. "Nethergarde, te manda a hablar con Ragnar en Kharanos" },
            },
            objectives = {
                { text = "Receta perdida de Cebatruenos", where = "inside",
                  hint = "La suelta Hurley Blackbreath: rompe los 3 barriles de Cebatruenos del Tragapinta Sombrío" },
            },
            summary = "Ragnar está en Kharanos. El paso de Enohar es opcional: Ragnar también "
                .. "te la da sin él. Se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 4134,
            title = "Lost Thunderbrew Recipe",
            level = 55,
            faction = "Horde",
            giver = { npc = "Shadowmage Vivian Lagrave", zone = "Badlands", x = 2.9, y = 47.8 },
            prereq = { 4133 },
            chain = { 4133, 4134 },
            chainSteps = {
                [4133] = { npc = "Apothecary Zinge", zone = "Undercity", x = 50.1, y = 68.0, note = "Vivian Lagrave: en el Apothecarium; te manda a Kargath" },
            },
            objectives = {
                { text = "Receta perdida de Cebatruenos", where = "inside",
                  hint = "La suelta Hurley Blackbreath: rompe los 3 barriles de Cebatruenos del Tragapinta Sombrío" },
            },
            summary = "Vivian está en Kargath. No se puede compartir.",
            verified = false,
        },
        {
            id = 3906,
            title = "Disharmony of Flame",
            level = 52,
            faction = "Horde",
            giver = { npc = "Thunderheart", zone = "Badlands", x = 3.3, y = 48.3 },
            objectives = {
                { text = "Matar a Overmaster Pyron", where = "outside", hint = "Patrulla junto a la entrada de la dungeon" },
            },
            summary = "Thunderheart está en Kargath. Abre Disharmony of Fire, The Last Element "
                .. "y Commander Gor'shak. Se puede compartir.",
            verified = false,
        },
        {
            id = 3907,
            title = "Disharmony of Fire",
            level = 56,
            faction = "Horde",
            giver = { npc = "Thunderheart", zone = "Badlands", x = 3.3, y = 48.3 },
            prereq = { 3906 },
            objectives = {
                { text = "Tablilla de Kurniya", where = "inside", hint = "La suelta Lord Incendius" },
            },
            summary = "No se puede compartir.",
            verified = false,
        },
        {
            id = 7201,
            title = "The Last Element",
            level = 54,
            faction = "Horde",
            giver = { npc = "Shadowmage Vivian Lagrave", zone = "Badlands", x = 2.9, y = 47.8 },
            prereq = { 3906 },
            objectives = {
                { text = "10 Esencias de los elementos", where = "both",
                  hint = "Gólems y Fireguard de adentro, Incendius, Flamelash, Roccor; afuera, Overmaster Pyron" },
            },
            summary = "Vivian está en Kargath. Se puede compartir.",
            verified = false,
        },
        {
            id = 3981,
            title = "Commander Gor'shak",
            level = 52,
            faction = "Horde",
            giver = { npc = "Galamav the Marksman", zone = "Badlands", x = 6.0, y = 47.7 },
            turnIn = { npc = "Commander Gor'shak", zone = IN },
            prereq = { 3906 },
            objectives = {
                { text = "Encontrar a Commander Gor'shak", where = "inside",
                  hint = "En una celda cerca de la entrada; abre con la Llave de celda de Gerstahn" },
            },
            summary = "Galamav está en Kargath. Sigue What Is Going On?. No se puede compartir.",
            verified = false,
        },
        {
            id = 3982,
            title = "What Is Going On?",
            level = 54,
            faction = "Horde",
            giver = { npc = "Commander Gor'shak", zone = IN },
            prereq = { 3981 },
            chain = { 3982, 4001, 4002 },
            chainSteps = {
                [4001] = { npc = "Commander Gor'shak", zone = IN,
                           note = "What Is Going On? (2): agota el diálogo de Kharan en la celda de enfrente y ve con Thrall a Orgrimmar" },
                [4002] = { npc = "Thrall", zone = "Orgrimmar", x = 32.0, y = 37.8, note = "The Eastern Kingdom: habla con Thrall" },
            },
            objectives = {
                { text = "Defender a Gor'shak", where = "inside",
                  hint = "Salen 8 élites por el pasillo y luego 4 más; que el grupo entregue Commander Gor'shak antes" },
            },
            summary = "Después sigue The Royal Rescue. No se puede compartir.",
            verified = false,
        },
        {
            id = 4003,
            title = "The Royal Rescue",
            level = 59,
            faction = "Horde",
            giver = { npc = "Thrall", zone = "Orgrimmar", x = 32.0, y = 37.8 },
            turnIn = { npc = "Princess Moira Bronzebeard", zone = IN },
            prereq = { 4002 },
            chain = { 4003, 4004 },
            chainSteps = {
                [4002] = { npc = "Thrall", zone = "Orgrimmar", x = 31.7, y = 37.8, note = "The Eastern Kingdoms" },
                [4004] = { npc = "Princess Moira Bronzebeard", zone = IN, note = "The Princess Saved?: vuelve con Thrall" },
            },
            objectives = {
                { text = "Matar a Emperor Dagran Thaurissan sin matar a Moira", where = "inside",
                  hint = "Moira ataca hasta que muere el emperador" },
            },
            summary = "No se puede compartir.",
            verified = false,
        },
        {
            id = 4081,
            title = "KILL ON SIGHT: Dark Iron Dwarves",
            level = 52,
            faction = "Horde",
            startsFrom = { item = "Cartel de SE BUSCA", zone = "Badlands", x = 3.7, y = 47.4 },
            turnIn = { npc = "Warlord Goretooth", zone = "Badlands", x = 5.8, y = 47.5 },
            objectives = {
                { text = "Matar 10 Anvilrage Warden", where = "inside", hint = "Bloque de Detención" },
                { text = "Matar 15 Anvilrage Guardsman", where = "inside", hint = "Bloque de Detención" },
                { text = "Matar 5 Anvilrage Footman", where = "inside", hint = "Bloque de Detención" },
            },
            summary = "El cartel y Goretooth están en Kargath. Se puede compartir.",
            verified = false,
        },
        {
            id = 4082,
            title = "KILL ON SIGHT: High Ranking Dark Iron Officials",
            level = 54,
            faction = "Horde",
            startsFrom = { item = "Cartel de SE BUSCA", zone = "Badlands", x = 3.9, y = 46.7 },
            turnIn = { npc = "Warlord Goretooth", zone = "Badlands", x = 5.8, y = 47.5 },
            prereq = { 4081 },
            objectives = {
                { text = "Matar 10 Anvilrage Soldier", where = "inside", hint = "Autopista Hierro Negro, tras la Puerta Forjatiniebla" },
                { text = "Matar 10 Anvilrage Medic", where = "inside", hint = "Autopista Hierro Negro" },
                { text = "Matar 10 Anvilrage Officer", where = "inside", hint = "Autopista Hierro Negro" },
            },
            summary = "No se puede compartir.",
            verified = false,
        },
        {
            id = 4132,
            title = "Operation: Death to Angerforge",
            level = 58,
            faction = "Horde",
            giver = { npc = "Warlord Goretooth", zone = "Badlands", x = 5.8, y = 47.5 },
            prereq = { 4121 },
            chain = { 4081, 4082, 4122, 4121, 4132 },
            chainSteps = {
                [4122] = { npc = "Lexlort", zone = "Badlands", x = 5.9, y = 47.6,
                           note = "Grark Lorkrub: búscalo en las Estepas Ardientes y encadénalo con los Grilletes de torio" },
                [4121] = { npc = "Grark Lorkrub", zone = "Burning Steppes", x = 40.2, y = 34.2,
                           note = "Precarious Predicament: escóltalo por la Montaña hasta la Garganta de Fuego; se entrega a Lexlort en Kargath" },
            },
            objectives = {
                { text = "Matar a General Angerforge", where = "inside", hint = "Guarnición Oeste" },
            },
            summary = "Goretooth está en Kargath. No se puede compartir.",
            verified = false,
        },
        {
            id = 4063,
            title = "The Rise of the Machines",
            level = 58,
            faction = "Horde",
            giver = { npc = "Lotwil Veriatus", zone = "Badlands", x = 26.0, y = 44.9 },
            prereq = { 4062 },
            chain = { 4061, 4062, 4063 },
            chainSteps = {
                [4061] = { npc = "Hierophant Theodora Mulvadania", zone = "Badlands", x = 3.0, y = 47.8,
                           note = "10 Fragmentos elementales fracturados de elementales y autómatas de las Estepas Ardientes" },
                [4062] = { npc = "Hierophant Theodora Mulvadania", zone = "Badlands", x = 3.0, y = 47.8, note = "Ve con Lotwil Veriatus, al este de Kargath" },
            },
            objectives = {
                { text = "Cabeza de Argelmach", where = "inside", hint = "Golem Lord Argelmach, en la Manufactoría" },
                { text = "10 Núcleos elementales intactos", where = "inside", hint = "De los gólems de su taller" },
            },
            summary = "Lotwil está al este de Kargath. No se puede compartir.",
            verified = false,
        },
    },
}
