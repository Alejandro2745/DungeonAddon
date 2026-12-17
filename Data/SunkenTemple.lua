-- El Templo de Atal'Hakkar (Templo Sumergido) - Pantano de las Penas
-- Fuente: guías de Forever de Warcraft Tavern (sunken-temple-quests y sunken-temple).
-- Las dos avisan que se basan en Classic porque la instancia no estaba en la beta,
-- así que todo sigue sin verificar en el juego.
-- - IDs: los enlaces de la guía a forever.warcraftdb.com (nombre e ID coinciden).
-- - `level` es el nivel REQUERIDO que da la guía; no da el nivel de la misión.
-- - Entrada (70, 52), comprobada en el juego. Coordenadas de NPCs: las de
--   warcraft.wiki.gg (versión de Classic; no hay páginas de Forever), sin comprobar,
--   salvo Marvon (52.6, 46.0), Angelas (31.8, 45.6) y Yeh'kinya (67.0, 22.4),
--   comprobados en el juego.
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
            id = 3444,
            title = "The Stone Circle",
            level = 46,
            giver = { npc = "Marvon Rivetseeker", zone = "Tanaris", x = 52.6, y = 46.0 },
            prereq = { 3445, 3380 },
            chain = { 3445, 3380, 3444 },
            objectives = {
                { text = "Círculo de piedra", where = "elsewhere",
                  hint = "En el Cofre de Marvon, una caja dorada junto a una casa goblin en Ratchet (Los Baldíos)" },
            },
            summary = "Marvon no la ofrece hasta que le entregas The Sunken Temple: Alianza, de "
                .. "Angelas Moonbreeze en el Bastión Plumaluna (Feralas); Horda, de Witch Doctor "
                .. "Uzer'i en el Campamento Mojache. Sin eso solo ofrece Gahz'ridian, que no es "
                .. "del templo. Marvon está en el Pilar Roto, en medio del desierto de Tanaris. "
                .. "Al entregarla da Into the Depths y Secret of the Circle. No se puede compartir.",
            verified = false,
        },
        {
            id = 3446,
            title = "Into the Depths",
            level = 46,
            giver = { npc = "Marvon Rivetseeker", zone = "Tanaris", x = 52.6, y = 46.0 },
            prereq = { 3444 },
            chain = { 3445, 3380, 3444, 3446 },
            objectives = {
                { text = "Encontrar el Altar de Hakkar", where = "inside",
                  hint = "En el nivel de abajo del foso central, arriba de los escalones" },
            },
            summary = "Se completa al usar el altar dentro del templo. No se puede compartir.",
            verified = false,
        },
        {
            id = 3447,
            title = "Secret of the Circle",
            level = 46,
            giver = { npc = "Marvon Rivetseeker", zone = "Tanaris", x = 52.6, y = 46.0 },
            prereq = { 3444 },
            chain = { 3445, 3380, 3444, 3447 },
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
            verified = false,
        },
        {
            id = 1446,
            title = "Jammal'an the Prophet",
            level = 38,
            giver = { npc = "Atal'ai Exile", zone = "The Hinterlands" },
            objectives = {
                { text = "Cabeza de Jammal'an", where = "inside",
                  hint = "La suelta Jammal'an el Profeta; antes hay que matar a los seis trolls de los balcones" },
            },
            summary = "El Exiliado atal'ai está en Shadra'Alor (Tierras del Interior), en una "
                .. "plataforma junto a los escalones de la pirámide del sur, no arriba. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 3528,
            title = "The God Hakkar",
            level = 40,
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
            verified = false,
        },
        {
            id = 3373,
            title = "The Essence of Eranikus",
            level = 48,
            startsFrom = { item = "Esencia de Eranikus", zone = "El Templo Sumergido" },
            turnIn = { npc = "Fuente de esencia", zone = "El Templo Sumergido" },
            objectives = {
                { text = "Llevar la esencia a la Fuente de esencia", where = "inside",
                  hint = "Un brasero en la esquina del fondo de la sala de la Sombra de Eranikus" },
            },
            summary = "La Sombra de Eranikus suelta la esencia que inicia la misión. Se entrega "
                .. "ahí mismo, sin salir. No se puede compartir.",
            verified = false,
        },

        -- Alianza
        {
            id = 1475,
            title = "Into The Temple of Atal'Hakkar",
            level = 41,
            faction = "Alliance",
            giver = { npc = "Brohann Caskbelly", zone = "Stormwind", x = 69.5, y = 40.4 },
            prereq = { 1448 },
            objectives = {
                { text = "10 Tablillas atal'ai", where = "both",
                  hint = "Tres están en el Broken Hall, antes del portal (una bajo el agua); el resto adentro" },
            },
            summary = "Brohann está en el Distrito de los Enanos. Cadena larga: In Search of The "
                .. "Temple (encontrar el templo y volver), luego Falstad Wildhammer y Gryphon "
                .. "Master Talonaxe en el Pico Nidal, Rhapsody Shindigger al este del Pico "
                .. "(3 Mollejas de roc de Tanaris, 3 Hígados de Ironfur y 3 de Groddoc de "
                .. "Feralas) y de vuelta con Brohann. Las tablillas reaparecen. No se puede compartir.",
            verified = false,
        },
        {
            id = 4143,
            title = "Haze of Evil",
            level = 47,
            faction = "Alliance",
            giver = { npc = "Gregan Brewspewer", zone = "Feralas", x = 45.0, y = 25.0 },
            turnIn = { npc = "Muigin", zone = "Un'Goro Crater", x = 43.0, y = 9.5 },
            prereq = { 4141 },
            chain = { 4141, 4142, 4143 },
            chainSteps = {
                [4141] = { npc = "Muigin", zone = "Un'Goro Crater", x = 43.0, y = 9.5,
                           note = "Muigin and Larion: 15 Pétalos de sangre en Un'Goro" },
                [4142] = { note = "Visitar a Gregan: sale al entregar los 15 pétalos; "
                           .. "te manda con Gregan en Feralas" },
            },
            objectives = {
                { text = "5 Brumas atal'ai", where = "inside",
                  hint = "Las sueltan Acechadores de las profundidades, Gusanos de lodo y Babosas saturadas" },
            },
            summary = "Empieza con Muigin and Larion (15 Pétalos de sangre en Un'Goro) de Muigin, "
                .. "en el Refugio del Mariscal. Muigin te manda con Gregan, en un campamento "
                .. "cerca de los Colosos Gemelos (Feralas). No se puede compartir.",
            verified = false,
        },
        {
            id = 3445,
            title = "The Sunken Temple",
            level = 46,
            faction = "Alliance",
            giver = { npc = "Angelas Moonbreeze", zone = "Feralas", x = 31.8, y = 45.6 },
            turnIn = { npc = "Marvon Rivetseeker", zone = "Tanaris", x = 52.6, y = 46.0 },
            objectives = {
                { text = "Encontrar a Marvon Rivetseeker", where = "elsewhere",
                  hint = "Pilar Roto, en medio del desierto de Tanaris" },
            },
            summary = "Angelas está en el Bastión Plumaluna (isla frente a Feralas, "
                .. "en barco desde la Costa Olvidada). Es la previa de The Stone Circle: sin "
                .. "entregarla, Marvon no te da esa misión. Se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 1445,
            title = "The Temple of Atal'Hakkar",
            level = 38,
            faction = "Horde",
            giver = { npc = "Fel'zerul", zone = "Swamp of Sorrows" },
            prereq = { 1424 },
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
            level = 47,
            faction = "Horde",
            giver = { npc = "Liv Rizzlefix", zone = "The Barrens" },
            turnIn = { npc = "Larion", zone = "Un'Goro Crater" },
            prereq = { 4145 },
            objectives = {
                { text = "5 Brumas atal'ai", where = "inside",
                  hint = "Las sueltan Acechadores de las profundidades, Gusanos de lodo y Babosas saturadas" },
            },
            summary = "Empieza con Larion and Muigin de Larion, en el Refugio del Mariscal "
                .. "(5 de cada Pétalo de sangre: Flayer, Lasher, Thresher y Trapper). Larion te "
                .. "manda con Liv en Ratchet. No se puede compartir.",
            verified = false,
        },
        {
            id = 3380,
            title = "The Sunken Temple",
            level = 46,
            faction = "Horde",
            giver = { npc = "Witch Doctor Uzer'i", zone = "Feralas", x = 74.4, y = 43.4 },
            turnIn = { npc = "Marvon Rivetseeker", zone = "Tanaris", x = 52.6, y = 46.0 },
            objectives = {
                { text = "Encontrar a Marvon Rivetseeker", where = "elsewhere",
                  hint = "Pilar Roto, en medio del desierto de Tanaris" },
            },
            summary = "Uzer'i está en el Campamento Mojache. Sigue con The Stone Circle. "
                .. "Se puede compartir.",
            verified = false,
        },

        -- Clase (la guía no dice facción; todas piden nivel 50)
        {
            id = 9053,
            title = "A Better Ingredient",
            level = 50,
            classes = { "DRUID" },
            giver = { npc = "Torwa Pathfinder", zone = "Un'Goro Crater" },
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
            level = 50,
            classes = { "HUNTER" },
            giver = { npc = "Ogtinc", zone = "Azshara" },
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
            level = 50,
            classes = { "MAGE" },
            giver = { npc = "Archmage Xylem", zone = "Azshara" },
            objectives = {
                { text = "Fragmento arcano", where = "inside", hint = "Lo suelta Morphaz" },
            },
            summary = "Empieza con los instructores de mago. Xylem está en su torre; Sanath "
                .. "Lim-yo te teletransporta. Antes: 10 Polvos brillantes y 6 Corales "
                .. "encantados (Azshara). No se puede compartir.",
            verified = false,
        },
        {
            id = 8418,
            title = "Forging the Mightstone",
            level = 50,
            classes = { "PALADIN" },
            giver = { npc = "Commander Ashlam Valorfist", zone = "Western Plaguelands" },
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
            level = 50,
            classes = { "PRIEST" },
            giver = { npc = "Ogtinc", zone = "Azshara" },
            turnIn = { npc = "Greta Mosshoof", zone = "Felwood" },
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
            level = 50,
            classes = { "ROGUE" },
            giver = { npc = "Archmage Xylem", zone = "Azshara" },
            turnIn = { npc = "Lord Jorach Ravenholdt", zone = "Alterac Mountains" },
            objectives = {
                { text = "Llave azur", where = "inside", hint = "La suelta Morphaz" },
            },
            summary = "Empieza con los instructores de pícaro (no en Cima del Trueno). Antes: "
                .. "Bolsa azur sellada (Chamán Timbermaw) y 10 Fragmentos codificados en "
                .. "Azshara. Se entrega en la Mansión Ravenholdt. No se puede compartir.",
            verified = false,
        },
        {
            id = 8413,
            title = "Da Voodoo",
            level = 50,
            classes = { "SHAMAN" },
            giver = { npc = "Bath'rah the Windwatcher", zone = "Alterac Mountains" },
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
            level = 50,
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
            level = 50,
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
