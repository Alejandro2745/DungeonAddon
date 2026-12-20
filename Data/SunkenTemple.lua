-- El Templo de Atal'Hakkar (Templo Sumergido) - Pantano de las Penas
-- Fuente: guías de Forever de Warcraft Tavern (sunken-temple-quests y sunken-temple).
-- Las dos avisan que se basan en Classic porque la instancia no estaba en la beta,
-- así que se marca `verified = true` solo en lo comprobado en el juego: las misiones
-- generales, las de Alianza y la de mago. Faltan las de la Horda y las otras de clase.
-- - IDs: los enlaces de la guía a forever.warcraftdb.com (nombre e ID coinciden).
-- - `level`: nivel de la misión, visto en el juego, en 1475, 3446, 3447, 3528, 1446,
--   4143 y 8253; el de 3373 (55) es de warcraft.wiki.gg y classicdb. En las demás
--   sale de QuestieDB, igual que las coordenadas de NPCs que faltaban.
-- - Entrada (70, 52), comprobada en el juego. Coordenadas de NPCs: las de
--   warcraft.wiki.gg (versión de Classic; no hay páginas de Forever), sin comprobar,
--   salvo Marvon (52.6, 46.0), Angelas (31.8, 45.6), Yeh'kinya (67.0, 22.4),
--   Muigin (42.9, 9.6), Gregan (45, 25), Brohann (69.5, 40.4) y Fallen Hero of the
--   Horde (34, 66), Atal'ai Exile (33.7, 75.2), Gryphon Master Talonaxe (9.8, 44.4),
--   Falstad Wildhammer (11.8, 46.7), Rhapsody Shindigger (26.9, 48.5), Archmage
--   Xylem (29.7, 40.4) y Sanath Lim-yo (28.1, 50.2), comprobados en el juego. Larion
--   no aparece en el Refugio del Mariscal con la Alianza.
--   Los que no tienen coordenada no la traen en la wiki.
-- - De las cadenas largas solo se conocen algunos IDs; los pasos intermedios se
--   explican en el `summary` en vez de inventar IDs.
--
-- Partes del templo que usan las pistas:
--   "Antes del portal": el lago y las salas exteriores del templo (Broken Hall,
--   Hall of Masks...), fuera de la instancia.
--   Balcones de arriba: los seis trolls (Zolo, Gasher, Loro, Hukku, Mijan, Zul'Lor).
--   Foso central (Pit of Refuse): estatuas, Atal'alarion, Altar de Hakkar.
--   Abajo: Jammal'an el Profeta, Morphaz, Avatar de Hakkar, Sombra de Eranikus.
local _, ns = ...

-- Previas de Into the Depths y Secret of the Circle. Ya no son misiones propias
-- de la lista: van como pasos de la cadena de esas dos.
local circleSteps = {
    [3445] = { npc = "Angelas Moonbreeze", zone = "Feralas", x = 31.8, y = 45.6,
               faction = "Alliance",
               note = "The Sunken Temple (Alianza): en el Bastión Plumaluna, isla frente "
               .. "a Feralas (en barco desde la Costa Olvidada). Te manda con Marvon" },
    [3380] = { npc = "Witch Doctor Uzer'i", zone = "Feralas", x = 74.4, y = 43.4,
               faction = "Horde",
               note = "The Sunken Temple (Horda): en el Campamento Mojache. Te manda con Marvon" },
    [3444] = { npc = "Marvon Rivetseeker", zone = "Tanaris", x = 52.6, y = 46.0,
               note = "The Stone Circle: el Círculo de piedra está en el Cofre de Marvon, una caja dorada junto a una casa "
               .. "goblin en Trinquete (Los Baldíos)" },
}

ns.RegisterDungeon{
    key = "st",
    name = "El Templo Sumergido",
    names = { enUS = "Sunken Temple" },
    aliases = { "templo sumergido", "templo", "sunken temple", "atal'hakkar", "atalhakkar" },
    minLevel = 50,
    maxLevel = 60,
    entrance = { npc = "Centro del lago", zone = "Swamp of Sorrows", x = 70.0, y = 52.0 },

    quests = {
        -- General (ambas facciones)
        {
            id = 3446,
            title = "Into the Depths",
            level = 51,
            giver = { npc = "Marvon Rivetseeker", zone = "Tanaris", x = 52.6, y = 46.0 },
            prereq = { 3444 },
            chain = { 3445, 3380, 3444, 3446 },
            chainSteps = circleSteps,
            objectives = {
                { text = "Encontrar el Altar de Hakkar", where = "inside",
                  hint = "En el nivel de abajo del foso central, arriba de los escalones" },
            },
            summary = "Se completa al usar el altar dentro del templo. No se puede compartir.",
            verified = true,
        },
        {
            id = 3447,
            title = "Secret of the Circle",
            level = 51,
            giver = { npc = "Marvon Rivetseeker", zone = "Tanaris", x = 52.6, y = 46.0 },
            prereq = { 3444 },
            chain = { 3445, 3380, 3444, 3447 },
            chainSteps = circleSteps,
            objectives = {
                { text = "Activar las 6 estatuas atal'ai en orden", where = "inside",
                  hint = "Balcones sobre el foso: Sur, Norte, Suroeste, Sureste, Noroeste, Noreste. Si te equivocas, te maldice" },
                { text = "Derrotar a Atal'alarion", where = "inside",
                  hint = "Aparece en el foso central al activar las estatuas" },
                { text = "Usar el Ídolo de Hakkar", where = "inside",
                  hint = "La última estatua de serpiente, detrás de Atal'alarion en el agua" },
            },
            summary = "Cada estatua brilla en verde al activarla. Se entrega en el mismo Ídolo. "
                .. "No se puede compartir.",
            verified = true,
        },
        {
            id = 1446,
            title = "Jammal'an the Prophet",
            level = 53,
            giver = { npc = "Atal'ai Exile", zone = "The Hinterlands", x = 33.7, y = 75.2 },
            objectives = {
                { text = "Cabeza de Jammal'an", where = "inside",
                  hint = "La suelta Jammal'an el Profeta; antes hay que matar a los seis trolls de los balcones" },
            },
            summary = "El Exiliado atal'ai está en Shadra'Alor (Tierras del Interior), en una "
                .. "plataforma junto a los escalones de la pirámide del sur, no arriba. "
                .. "Se puede compartir.",
            verified = true,
        },
        {
            id = 3528,
            title = "The God Hakkar",
            level = 53,
            giver = { npc = "Yeh'kinya", zone = "Tanaris", x = 67.0, y = 22.4 },
            prereq = { 4787 },
            chain = { 3520, 3527, 4787, 3528 },
            chainSteps = {
                [3520] = { npc = "Yeh'kinya", zone = "Tanaris", x = 67.0, y = 22.4,
                           note = "Screecher Spirits (nivel 44): en Feralas (centro y sur), "
                           .. "usa la Zarza de Yeh'kinya sobre 3 Vale Screecher muertos "
                           .. "y toca el espíritu que aparece" },
                [3527] = { note = "The Prophecy of Mosh'aru: dentro de Zul'Farrak; las "
                           .. "tablillas las sueltan Theka el Mártir e Hidromántica Velratha" },
                [4787] = { npc = "Yeh'kinya", zone = "Tanaris", x = 67.0, y = 22.4,
                           note = "The Ancient Egg (nivel 50, de grupo): el huevo está en "
                           .. "Jintha'Alor (Tierras del Interior), en una cueva detrás del "
                           .. "anfiteatro de la parte alta de la ciudad" },
            },
            objectives = {
                { text = "Huevo de Hakkar lleno", where = "inside",
                  hint = "Invoca al Avatar de Hakkar en su círculo del Santuario del Dios Caído y derrótalo" },
            },
            summary = "Yeh'kinya está en Puerto Bonvapor. La cadena empieza afuera, en Feralas "
                .. "(Screecher Spirits), pasa por Zul'Farrak y Jintha'Alor, y Yeh'kinya te da "
                .. "el Huevo de Hakkar para llenarlo con la esencia del Avatar. Sigue después en "
                .. "Cumbre de Roca Negra inferior. No se puede compartir.",
            verified = true,
        },
        {
            id = 3373,
            title = "The Essence of Eranikus",
            level = 55,
            startsFrom = { item = "Esencia de Eranikus", zone = "El Templo Sumergido" },
            turnIn = { npc = "Fuente de esencia", zone = "El Templo Sumergido" },
            objectives = {
                { text = "Llevar la esencia a la Fuente de esencia", where = "inside",
                  hint = "Un brasero en la esquina del fondo de la sala de la Sombra de Eranikus" },
            },
            summary = "La Sombra de Eranikus suelta la esencia que inicia la misión. Se entrega "
                .. "ahí mismo, sin salir. No se puede compartir.",
            verified = true,
        },

        -- Alianza
        {
            id = 1475,
            title = "Into The Temple of Atal'Hakkar",
            level = 50,
            faction = "Alliance",
            giver = { npc = "Brohann Caskbelly", zone = "Stormwind", x = 69.5, y = 40.4 },
            prereq = { 1469 },
            chain = { 1448, 1449, 1450, 1451, 1452, 1469, 1475 },
            chainSteps = {
                [1448] = { npc = "Brohann Caskbelly", zone = "Stormwind", x = 69.5, y = 40.4,
                           note = "In Search of The Temple: busca el templo en el lago del "
                           .. "este del Pantano de las Penas y vuelve con Brohann" },
                [1449] = { npc = "Brohann Caskbelly", zone = "Stormwind", x = 69.5, y = 40.4,
                           note = "To The Hinterlands: habla con Falstad Wildhammer en el "
                           .. "Pico Nidal (Tierras del Interior)" },
                [1450] = { npc = "Falstad Wildhammer", zone = "The Hinterlands", x = 11.8, y = 46.7,
                           note = "Gryphon Master Talonaxe: Falstad, en el Pico Nidal, te "
                           .. "manda con Talonaxe" },
                [1451] = { npc = "Gryphon Master Talonaxe", zone = "The Hinterlands", x = 9.8, y = 44.4,
                           note = "Rhapsody Shindigger: Talonaxe te manda con Rhapsody, en "
                           .. "su campamento al este del Pico Nidal" },
                [1452] = { npc = "Rhapsody Shindigger", zone = "The Hinterlands", x = 26.9, y = 48.5,
                           note = "Rhapsody's Kalimdor Kocktail: 3 Mollejas de roc (Tanaris), "
                           .. "3 Hígados de Groddoc (Feralas) y 3 Hígados de Cueracero "
                           .. "(Feralas)" },
                [1469] = { npc = "Rhapsody Shindigger", zone = "The Hinterlands", x = 26.9, y = 48.5,
                           note = "Rhapsody's Tale: Rhapsody te da un fragmento de tablilla "
                           .. "para llevarle a Brohann" },
            },
            objectives = {
                { text = "10 Tablillas atal'ai", where = "both",
                  hint = "Tres están en el Broken Hall, antes del portal (una bajo el agua); el resto adentro" },
            },
            summary = "Brohann está en el Distrito de los Enanos. Las tablillas reaparecen. "
                .. "No se puede compartir.",
            verified = true,
        },
        {
            id = 4143,
            title = "Haze of Evil",
            level = 52,
            faction = "Alliance",
            giver = { npc = "Gregan Brewspewer", zone = "Feralas", x = 45.0, y = 25.0 },
            turnIn = { npc = "Muigin", zone = "Un'Goro Crater", x = 42.9, y = 9.6 },
            prereq = { 4141 },
            chain = { 4141, 4142, 4143 },
            chainSteps = {
                [4141] = { npc = "Muigin", zone = "Un'Goro Crater", x = 42.9, y = 9.6,
                           note = "Muigin and Larion: 15 Pétalos de sangre en Un'Goro" },
                [4142] = { npc = "Muigin", zone = "Un'Goro Crater", x = 42.9, y = 9.6,
                           note = "Visitar a Gregan: Muigin te la da al entregar los 15 "
                           .. "pétalos; te manda con Gregan en Feralas" },
            },
            objectives = {
                { text = "5 Brumas atal'ai", where = "inside",
                  hint = "Las sueltan Acechadores de las profundidades, Gusanos de lodo y Babosas saturadas" },
            },
            summary = "Empieza con Muigin and Larion (15 Pétalos de sangre en Un'Goro) de Muigin, "
                .. "en el Refugio del Mariscal. Muigin te manda con Gregan, en un campamento "
                .. "cerca de los Colosos Gemelos (Feralas). No se puede compartir.",
            verified = true,
        },

        -- Horda
        {
            id = 1445,
            title = "The Temple of Atal'Hakkar",
            level = 50,
            faction = "Horde",
            giver = { npc = "Fel'zerul", zone = "Swamp of Sorrows", x = 47.9, y = 54.8 },
            prereq = { 1424 },
            chainSteps = {
                [1424] = { npc = "Fel'zerul", zone = "Swamp of Sorrows", x = 47.9, y = 54.8, note = "Pool of Tears" },
            },
            objectives = {
                { text = "20 Fetiches de Hakkar", where = "both",
                  hint = "Los sueltan casi todos los trolls, dentro y antes del portal" },
            },
            summary = "Fel'zerul está en Stonard. Antes: Pool of Tears (Artefactos atal'ai del "
                .. "fondo del lago), y una visita al Exiliado atal'ai en Shadra'Alor "
                .. "(Tierras del Interior), que también da Jammal'an the Prophet. "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 4146,
            title = "Zapper Fuel",
            level = 52,
            faction = "Horde",
            giver = { npc = "Liv Rizzlefix", zone = "The Barrens", x = 62.5, y = 38.7 },
            turnIn = { npc = "Larion", zone = "Un'Goro Crater", x = 45.5, y = 8.7 },
            prereq = { 4145 },
            chainSteps = {
                [4145] = { npc = "Larion", zone = "Un'Goro Crater", x = 45.5, y = 8.7, note = "Larion and Muigin" },
            },
            objectives = {
                { text = "5 Brumas atal'ai", where = "inside",
                  hint = "Las sueltan Acechadores de las profundidades, Gusanos de lodo y Babosas saturadas" },
            },
            summary = "Empieza con Larion and Muigin de Larion, en el Refugio del Mariscal "
                .. "(5 de cada Pétalo de sangre: Flayer, Lasher, Thresher y Trapper). Larion te "
                .. "manda con Liv en Ratchet. No se puede compartir.",
            verified = false,
        },

        -- Clase (la guía no dice facción; todas piden nivel 50)
        {
            id = 9053,
            title = "A Better Ingredient",
            level = 52,
            classes = { "DRUID" },
            giver = { npc = "Torwa Pathfinder", zone = "Un'Goro Crater", x = 71.6, y = 76.0 },
            objectives = {
                { text = "Enredadera pútrida", where = "inside",
                  hint = "La suelta Atal'alarion (se invoca con las estatuas, ver Secret of the Circle)" },
            },
            summary = "Empieza con los instructores de druida. Torwa está en la entrada de "
                .. "Un'Goro desde Tanaris. Antes: 8 Bloodcap (vainas verdes en Un'Goro), "
                .. "8 Aguijones gorishi y usar la Púa de demosaurio en un demosaurio "
                .. "(no hace falta matarlo; Hibernar ayuda). No se puede compartir.",
            verified = false,
        },
        {
            id = 8232,
            title = "The Green Drake",
            level = 52,
            classes = { "HUNTER" },
            giver = { npc = "Ogtinc", zone = "Azshara", x = 42.4, y = 42.6 },
            objectives = {
                { text = "Diente de Morphaz", where = "inside", hint = "Lo suelta Morphaz" },
            },
            summary = "Empieza con los instructores de cazador. Ogtinc es un furbolg en un "
                .. "acantilado al noreste de las Ruinas de Eldarath. Antes: 2 Astas de corcel "
                .. "perfectas y 6 Escamas de azotaolas (Azshara). No se puede compartir.",
            verified = false,
        },
        {
            id = 8253,
            title = "Destroy Morphaz",
            level = 52,
            classes = { "MAGE" },
            giver = { npc = "Archmage Xylem", zone = "Azshara", x = 29.7, y = 40.4 },
            prereq = { 8252 },
            chain = { 8250, 8251, 8252, 8253 },
            chainSteps = {
                [8250] = { note = "Magecraft: te la da un instructor de mago y te manda con "
                           .. "Sanath Lim-yo, en Azshara (28.1, 50.2)" },
                [8251] = { npc = "Archmage Xylem", zone = "Azshara", x = 29.7, y = 40.4,
                           note = "Magic Dust: 10 Polvos brillantes; los sueltan los elfos de "
                           .. "sangre de los acantilados de Azshara. Para subir a la torre, "
                           .. "habla con Sanath Lim-yo (28.1, 50.2)" },
                [8252] = { npc = "Archmage Xylem", zone = "Azshara", x = 29.7, y = 40.4,
                           note = "The Siren's Coral: 6 Corales encantados; los sueltan las "
                           .. "Spitelash Siren de Azshara" },
            },
            objectives = {
                { text = "Fragmento arcano", where = "inside", hint = "Lo suelta Morphaz" },
            },
            summary = "Xylem está en su torre; Sanath Lim-yo (Azshara 28.1, 50.2) te "
                .. "teletransporta. No se puede compartir.",
            verified = true,
        },
        {
            id = 8418,
            title = "Forging the Mightstone",
            level = 52,
            classes = { "PALADIN" },
            giver = { npc = "Commander Ashlam Valorfist", zone = "Western Plaguelands", x = 42.7, y = 84.0 },
            objectives = {
                { text = "2 Plumas vudú ámbar", where = "inside", hint = "Las sueltan Gasher y Zul'Lor (balcones)" },
                { text = "2 Plumas vudú azules", where = "inside", hint = "Las sueltan Hukku y Mijan (balcones)" },
                { text = "2 Plumas vudú verdes", where = "inside", hint = "Las sueltan Loro y Zolo (balcones)" },
            },
            summary = "Empieza con los instructores de paladín. Valorfist está en el Campamento "
                .. "Viento Frío. Antes: 20 Piedras de Plaga de esbirro (con la Comisión del "
                .. "Alba Argenta equipada) para el Sumo Sacerdote Thel'danis en la Tumba de "
                .. "Uther. No se puede compartir.",
            verified = false,
        },
        {
            id = 8257,
            title = "Blood of Morphaz",
            level = 52,
            classes = { "PRIEST" },
            giver = { npc = "Ogtinc", zone = "Azshara", x = 42.4, y = 42.6 },
            turnIn = { npc = "Greta Mosshoof", zone = "Felwood", x = 51.2, y = 82.1 },
            objectives = {
                { text = "Sangre de Morphaz", where = "inside", hint = "La suelta Morphaz" },
            },
            summary = "Empieza con los instructores de sacerdote. Antes: 4 Glándulas de corcel "
                .. "sanas (Azshara) e Icor de no-muerte. Greta está en el Santuario Esmeralda "
                .. "(Frondavil). No se puede compartir.",
            verified = false,
        },
        {
            id = 8236,
            title = "The Azure Key",
            level = 52,
            classes = { "ROGUE" },
            giver = { npc = "Archmage Xylem", zone = "Azshara", x = 29.7, y = 40.4 },
            turnIn = { npc = "Lord Jorach Ravenholdt", zone = "Alterac Mountains", x = 86.0, y = 78.9 },
            objectives = {
                { text = "Llave azur", where = "inside", hint = "La suelta Morphaz" },
            },
            summary = "Empieza con los instructores de pícaro (no en Cima del Trueno). Antes: "
                .. "Bolsa azur sellada (Chamán Timbermaw) y 10 Fragmentos codificados en "
                .. "Azshara. Para subir a la torre de Xylem, habla con Sanath Lim-yo "
                .. "(28.1, 50.2). Se entrega en la Mansión Ravenholdt. No se puede compartir.",
            verified = false,
        },
        {
            id = 8413,
            title = "Da Voodoo",
            level = 52,
            classes = { "SHAMAN" },
            giver = { npc = "Bath'rah the Windwatcher", zone = "Alterac Mountains", x = 80.5, y = 66.9 },
            objectives = {
                { text = "2 Plumas vudú ámbar", where = "inside", hint = "Las sueltan Gasher y Zul'Lor (balcones)" },
                { text = "2 Plumas vudú azules", where = "inside", hint = "Las sueltan Hukku y Mijan (balcones)" },
                { text = "2 Plumas vudú verdes", where = "inside", hint = "Las sueltan Loro y Zolo (balcones)" },
            },
            summary = "Empieza con los instructores de chamán. Antes: un elemental de aire, "
                .. "tierra, fuego y agua, 8 Ojos de araña inyectados y 8 Garras negras "
                .. "gruesas. No se puede compartir.",
            verified = false,
        },
        {
            id = 8422,
            title = "Trolls of a Feather",
            level = 52,
            classes = { "WARLOCK" },
            giver = { npc = "Impsy", zone = "Felwood", x = 48.0, y = 73.0 },
            objectives = {
                { text = "2 Plumas vudú ámbar", where = "inside", hint = "Las sueltan Gasher y Zul'Lor (balcones)" },
                { text = "2 Plumas vudú azules", where = "inside", hint = "Las sueltan Hukku y Mijan (balcones)" },
                { text = "2 Plumas vudú verdes", where = "inside", hint = "Las sueltan Loro y Zolo (balcones)" },
            },
            summary = "Empieza con los instructores de brujo. Impsy está en las Cascadas "
                .. "Sangrevenenosa (Frondavil). Antes: 1 Tela vil, 4 Esencias sangrevenenosas "
                .. "y 10 Maderas podridas. No se puede compartir.",
            verified = false,
        },
        {
            id = 8425,
            title = "Voodoo Feathers",
            level = 52,
            classes = { "WARRIOR" },
            giver = { npc = "Fallen Hero of the Horde", zone = "Swamp of Sorrows", x = 34.0, y = 66.0 },
            objectives = {
                { text = "2 Plumas vudú ámbar", where = "inside", hint = "Las sueltan Gasher y Zul'Lor (balcones)" },
                { text = "2 Plumas vudú azules", where = "inside", hint = "Las sueltan Hukku y Mijan (balcones)" },
                { text = "2 Plumas vudú verdes", where = "inside", hint = "Las sueltan Loro y Zolo (balcones)" },
            },
            summary = "Empieza con los instructores de guerrero. El Héroe caído está cerca de la "
                .. "entrada a las Tierras Devastadas y es amistoso con ambas facciones. Antes: "
                .. "7 Jabalíes infernales y 10/20/20 cultistas Shadowsworn en el Serpent's Coil "
                .. "(Tierras Devastadas). No se puede compartir.",
            verified = false,
        },
    },
}
