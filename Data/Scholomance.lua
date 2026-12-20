-- Scholomance - Caer Darrow, Tierras de la Peste del Oeste
-- Fuentes: Warcraft Tavern (scholomance-quests y scholomance), comprobada con Wowhead
-- Forever (todos los IDs usados existen) y warcraft.wiki.gg (páginas Classic). Method da 404.
-- - Warcraft Tavern dice que la guía está basada en Classic porque la dungeon no se
--   podía jugar en la beta de Forever.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - The Last Barov: la guía da 5342 para la Alianza, pero en Wowhead 5342 es la de la
--   Horda y 5344 la de la Alianza. Van como nota en Barov Family Fortune.
-- - Krastinov's Bag of Horrors: se usa 5515 (la de la guía); 5383 también existe en
--   Wowhead y no está claro qué es.
-- - Imp Delivery (brujos) no está en la guía; su cadena previa no coincide entre Wowhead
--   y la wiki, así que no lleva `prereq`. Las de paladín y chamán (Darkreaver) no se
--   agregaron: sus IDs no están comprobados.
-- - Sin coordenadas.
--
-- Jefes: Kirtonos the Herald (invocado en el brasero del balcón), Jandice Barov
-- (opcional), Rattlegore (suelta la Llave de la Sala de Observación), Marduk Blackpool y
-- Vectus, Ras Frostwhisper (Laboratorio), y en el piso de abajo Instructor Malicia, Doctor
-- Theolen Krastinov, Lorekeeper Polkelt, The Ravenian, Lord Alexei Barov y Lady Illucia
-- Barov; al matarlos aparece Darkmaster Gandling en la Cripta de los Barov.
local _, ns = ...

local IN = "Scholomance"

local DEEDS = {
    { text = "Escritura de Costasur", where = "inside", hint = "En una mesa del Relicario (primera sala grande, atrás a la izquierda)" },
    { text = "Escritura de Molino Tarren", where = "inside", hint = "En la sala después de la Cámara de Invocación" },
    { text = "Escritura de Rémol", where = "inside", hint = "En el Laboratorio, junto a Ras Frostwhisper" },
    { text = "Escritura de Caer Darrow", where = "inside", hint = "En la Cripta de los Barov, junto a Lord Alexei Barov" },
}

ns.RegisterDungeon{
    key = "scholo",
    name = "Scholomance",
    names = { enUS = "Scholomance" },
    aliases = { "scholomance", "scholo", "escolomancia" },
    minLevel = 58,
    maxLevel = 60,
    -- Entrada general, comprobada en el juego.
    entrance = { npc = "Isla de Caer Darrow", zone = "Western Plaguelands", x = 68.5, y = 80.0,
                 note = "Está en la isla de Caer Darrow, en el sureste de las Tierras de la Peste "
                     .. "del Oeste. La puerta se abre con la Llave esqueleto (misión The Key to "
                     .. "Scholomance). Eva Sarkhoff y Magistrate Marduke son fantasmas de la isla: "
                     .. "para ver a Marduke hay que llevar la Esencia espectral (premio de Kirtonos "
                     .. "the Herald). Adentro, la Sala de Observación se abre con la llave que "
                     .. "suelta Rattlegore." },

    quests = {
        -- General (ambas facciones)
        {
            id = 5382,
            title = "Doctor Theolen Krastinov, the Butcher",
            level = 60,
            giver = { npc = "Eva Sarkhoff", zone = "Western Plaguelands", x = 70.2, y = 73.7, where = "outside" },
            chain = { 5382, 5515, 5384 },
            objectives = {
                { text = "Matar a Doctor Theolen Krastinov", where = "inside", hint = "En el piso de abajo, la sala central de la fila de arriba" },
                { text = "Quemar los restos de Eva Sarkhoff", where = "inside", hint = "En la sala de Krastinov" },
                { text = "Quemar los restos de Lucien Sarkhoff", where = "inside", hint = "En la sala de Krastinov" },
            },
            summary = "Eva es un fantasma junto a la entrada. Toma también las siguientes antes de "
                .. "matar a Jandice y a Kirtonos. Se puede compartir.",
            verified = false,
        },
        {
            id = 5515,
            title = "Krastinov's Bag of Horrors",
            level = 60,
            giver = { npc = "Eva Sarkhoff", zone = "Western Plaguelands", x = 70.2, y = 73.7, where = "outside" },
            prereq = { 5382 },
            chain = { 5382, 5515, 5384 },
            objectives = {
                { text = "Bolsa de los horrores de Krastinov", where = "inside", hint = "La suelta Jandice Barov" },
            },
            summary = "No se puede compartir.",
            verified = false,
        },
        {
            id = 5384,
            title = "Kirtonos the Herald",
            level = 60,
            giver = { npc = "Eva Sarkhoff", zone = "Western Plaguelands", x = 70.2, y = 73.7, where = "outside" },
            prereq = { 5515 },
            chain = { 5382, 5515, 5384 },
            objectives = {
                { text = "Matar a Kirtonos the Herald", where = "inside",
                  hint = "Usa la Sangre de inocentes en el Brasero del Heraldo, en el balcón al norte de la Cámara de Invocación" },
            },
            summary = "Recompensa: la Esencia espectral (para ver a Marduke) y un objeto. No se "
                .. "puede compartir.",
            verified = false,
        },
        {
            id = 5466,
            title = "The Lich, Ras Frostwhisper",
            level = 60,
            giver = { npc = "Magistrate Marduke", zone = "Western Plaguelands", x = 70.6, y = 74.1, where = "outside" },
            prereq = { 5465 },
            chain = { 5461, 5462, 5463, 5464, 5465, 5466 },
            chainSteps = {
                [5461] = { npc = "Magistrate Marduke", zone = "Western Plaguelands", x = 70.6, y = 74.1,
                           note = "The Human, Ras Frostwhisper: el Recuerdo, frente a una chimenea del Castillo de Stromgarde" },
                [5462] = { npc = "Magistrate Marduke", zone = "Western Plaguelands", x = 70.6, y = 74.1,
                           note = "The Dying, Ras Frostwhisper: muéstraselo a Leonid en la Capilla de la Esperanza de la Luz" },
                [5463] = { npc = "Leonid Barthalomew the Revered", zone = "Eastern Plaguelands", x = 71.9, y = 48.3,
                           note = "Menethil's Gift: en Stratholme (Entrada de servicio), frente al Barón" },
                [5464] = { npc = "Menethil's Gift (objeto)", zone = "Eastern Plaguelands", note = "Lleva el Recuerdo vinculado a Leonid" },
                [5465] = { npc = "Leonid Barthalomew the Revered", zone = "Eastern Plaguelands", x = 71.9, y = 48.3, note = "Soulbound Keepsake: vuelve con Marduke" },
            },
            objectives = {
                { text = "Cabeza humana de Ras Frostwhisper", where = "inside",
                  hint = "Usa el Recuerdo vinculado en Ras (10 s de canalización) y mátalo en forma humana" },
            },
            summary = "Marduke es un fantasma de Caer Darrow (lleva la Esencia espectral para verlo). "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 5529,
            title = "Plagued Hatchlings",
            level = 58,
            giver = { npc = "Betina Bigglezink", zone = "Eastern Plaguelands", x = 71.7, y = 49.9 },
            objectives = {
                { text = "Matar 20 Plagued Hatchling", where = "inside", hint = "En el Gran Osario" },
            },
            summary = "Betina está en la Capilla de la Esperanza de la Luz. Se puede compartir.",
            verified = false,
        },
        {
            id = 5582,
            title = "Healthy Dragon Scale",
            level = 58,
            startsFrom = { item = "Escama de dragón sana", zone = IN },
            turnIn = { npc = "Betina Bigglezink", zone = "Eastern Plaguelands", x = 71.7, y = 49.9 },
            objectives = {
                { text = "Llevar la escama a Betina", where = "elsewhere", hint = "Capilla de la Esperanza de la Luz" },
            },
            summary = "La escama la sueltan los Plagued Hatchling. Repetible.",
            verified = false,
        },
        {
            id = 4771,
            title = "Dawn's Gambit",
            level = 60,
            giver = { npc = "Betina Bigglezink", zone = "Eastern Plaguelands", x = 71.7, y = 49.9 },
            prereq = { 5531 },
            chain = { 4734, 4735, 5522, 5531, 4771 },
            chainSteps = {
                [4734] = { npc = "Tinkee Steamboil", zone = "Burning Steppes", x = 65.2, y = 24.0,
                           note = "Egg Freezing: usa el prototipo en un huevo del Nidal (Cumbre de Roca Negra superior)" },
                [4735] = { npc = "Tinkee Steamboil", zone = "Burning Steppes", x = 65.2, y = 24.0, note = "Egg Collection: 8 huevos de dragón del Nidal" },
                [5522] = { npc = "Tinkee Steamboil", zone = "Burning Steppes", x = 65.2, y = 24.0, note = "Leonid Barthalomew: lleva los huevos congelados a Leonid" },
                [5531] = { npc = "Leonid Barthalomew the Revered", zone = "Eastern Plaguelands", x = 71.9, y = 48.3, note = "Betina Bigglezink: llévaselos a Betina" },
            },
            objectives = {
                { text = "Colocar el Gambito del Alba en la Sala de Observación", where = "inside" },
                { text = "Matar a Vectus", where = "inside" },
            },
            summary = "Betina está en la Capilla de la Esperanza de la Luz. No se puede compartir.",
            verified = false,
        },
        {
            id = 7629,
            title = "Imp Delivery",
            level = 60,
            classes = { "WARLOCK" },
            giver = { npc = "Gorzeeki Wildeyes", zone = "Burning Steppes", x = 12.4, y = 31.6 },
            objectives = {
                { text = "Llevar el diablillo en frasco al laboratorio de alquimia", where = "inside" },
            },
            summary = "Gorzeeki está en el Altar de las Tormentas. Paso de la montura épica de brujo.",
            verified = false,
        },

        -- Alianza
        {
            id = 5505,
            title = "The Key to Scholomance",
            level = 60,
            faction = "Alliance",
            giver = { npc = "Alchemist Arbington", zone = "Western Plaguelands", x = 42.7, y = 83.8 },
            prereq = { 5803 },
            chain = { 5092, 5097, 5533, 5537, 5538, 5801, 5803, 5505 },
            chainSteps = {
                [5092] = { npc = "Commander Ashlam Valorfist", zone = "Western Plaguelands", x = 42.7, y = 84.0,
                           note = "Clear the Way: 10 Skeletal Flayer y 10 Slavering Ghoul en la Colina de las Penas" },
                [5097] = { npc = "Commander Ashlam Valorfist", zone = "Western Plaguelands", x = 42.7, y = 84.0,
                           note = "All Along the Watchtowers: marca las 4 torres de Andorhal con la antorcha" },
                [5533] = { npc = "Commander Ashlam Valorfist", zone = "Western Plaguelands", x = 42.7, y = 84.0, note = "Scholomance: habla con el Alquimista Arbington" },
                [5537] = { npc = "Alchemist Arbington", zone = "Western Plaguelands", x = 42.7, y = 83.8, note = "Skeletal Fragments: 15 fragmentos de los esqueletos de Scholomance" },
                [5538] = { npc = "Alchemist Arbington", zone = "Western Plaguelands", x = 42.7, y = 83.8, note = "Mold Rhymes With...: Krinkle Goodsteel en Gadgetzan, con 15 de oro" },
                [5801] = { npc = "Krinkle Goodsteel", zone = "Tanaris", x = 51.5, y = 28.8, note = "Fire Plume Forged: 2 barras de torio; usa el molde en el lago de lava del Risco de la Pluma de Fuego (Un'Goro)" },
                [5803] = { npc = "Alchemist Arbington", zone = "Western Plaguelands", x = 42.7, y = 83.8, note = "Araj's Scarab: mata a Araj the Summoner (élite, centro de Andorhal) y toma el escarabajo de su filacteria" },
            },
            objectives = {
                { text = "Hablar con Arbington", where = "elsewhere", hint = "Campamento Viento Helado" },
            },
            summary = "Arbington está en el Campamento Viento Helado. Recompensa: la Llave esqueleto "
                .. "para entrar. Aviso opcional: A Call to Arms en Stormwind, Forjaz o Darnassus.",
            verified = false,
        },
        {
            id = 5343,
            title = "Barov Family Fortune",
            level = 60,
            faction = "Alliance",
            giver = { npc = "Weldon Barov", zone = "Western Plaguelands", x = 43.5, y = 83.7 },
            objectives = DEEDS,
            summary = "Weldon está en el Campamento Viento Helado. Después sigue The Last Barov "
                .. "(5344): matar a Alexi Barov en el Baluarte (Claros de Tirisfal). Se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 5511,
            title = "The Key to Scholomance",
            level = 60,
            faction = "Horde",
            giver = { npc = "Apothecary Dithers", zone = "Tirisfal Glades", x = 83.3, y = 69.2 },
            prereq = { 5804 },
            chain = { 5096, 5098, 838, 964, 5514, 5802, 5804, 5511 },
            chainSteps = {
                [5096] = { npc = "High Executor Derrington", zone = "Tirisfal Glades", x = 83.1, y = 68.9,
                           note = "Scarlet Diversions: quema la tienda de mando Escarlata y planta el estandarte (toma antes el fuego embotellado de la caja)" },
                [5098] = { npc = "High Executor Derrington", zone = "Tirisfal Glades", x = 83.1, y = 68.9,
                           note = "All Along the Watchtowers: marca las 4 torres de Andorhal con la antorcha" },
                [838] = { npc = "High Executor Derrington", zone = "Tirisfal Glades", x = 83.1, y = 68.9, note = "Scholomance: habla con el Boticario Dithers" },
                [964] = { npc = "Apothecary Dithers", zone = "Tirisfal Glades", x = 83.3, y = 69.2, note = "Skeletal Fragments: 15 fragmentos de los esqueletos de Scholomance" },
                [5514] = { npc = "Apothecary Dithers", zone = "Tirisfal Glades", x = 83.3, y = 69.2, note = "Mold Rhymes With...: Krinkle Goodsteel en Gadgetzan, con 15 de oro" },
                [5802] = { npc = "Krinkle Goodsteel", zone = "Tanaris", x = 51.5, y = 28.8, note = "Fire Plume Forged: 2 barras de torio; usa el molde en el lago de lava del Risco de la Pluma de Fuego (Un'Goro)" },
                [5804] = { npc = "Apothecary Dithers", zone = "Tirisfal Glades", x = 83.3, y = 69.2, note = "Araj's Scarab: mata a Araj the Summoner (élite, centro de Andorhal) y toma el escarabajo de su filacteria" },
            },
            objectives = {
                { text = "Hablar con Dithers", where = "elsewhere", hint = "El Baluarte (Claros de Tirisfal)" },
            },
            summary = "Dithers está en el Baluarte. Recompensa: la Llave esqueleto para entrar. "
                .. "Aviso opcional: A Call to Arms en Cima del Trueno, Entrañas u Orgrimmar.",
            verified = false,
        },
        {
            id = 5341,
            title = "Barov Family Fortune",
            level = 60,
            faction = "Horde",
            giver = { npc = "Alexi Barov", zone = "Tirisfal Glades", x = 83.1, y = 71.6 },
            objectives = DEEDS,
            summary = "Alexi está en el Baluarte. Después sigue The Last Barov (5342): matar a "
                .. "Weldon Barov en el Campamento Viento Helado. Se puede compartir.",
            verified = false,
        },
    },
}
