-- Monasterio Escarlata - Claros de Tirisfal (rincón noreste)
-- Fuentes de Forever: Warcraft Tavern (scarlet-monastery-quests y scarlet-monastery;
-- IDs de forever.warcraftdb.com) y Method (una página por ala). Warcraft Tavern dice
-- que las misiones son casi las mismas de Classic, salvo botín y recompensas.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Entrada general (82.6, 32.6), comprobada en el juego.
-- - No se agregaron A Brother In Need (paladín, 79946) ni The Eye of Bhossca (pícaro,
--   78676): solo Method las menciona y no da sus objetivos.
--
-- Alas (portales de izquierda a derecha): Cementerio (30-38), Catedral (38-46),
-- Armería (36-44) y Biblioteca (33-41).
--   Cementerio: Interrogator Vishas, Bloodmage Thalnos.
--   Biblioteca: Houndmaster Loksey, Arcanist Doan (tras él, el cofre con la Llave
--   escarlata, que abre Armería y Catedral).
--   Armería: Herod.
--   Catedral: High Inquisitor Fairbanks, Scarlet Commander Mograine y High Inquisitor
--   Whitemane.
local _, ns = ...

local THREE_WINGS = {
    { text = "Matar a Houndmaster Loksey", where = "inside", hint = "Biblioteca (puerta de más a la derecha), primer jefe" },
    { text = "Matar a Herod", where = "inside", hint = "Armería (segunda puerta desde la derecha; necesita la Llave escarlata)" },
    { text = "Matar a Scarlet Commander Mograine", where = "inside", hint = "Catedral (segunda puerta desde la izquierda; necesita la Llave escarlata)" },
    { text = "Matar a High Inquisitor Whitemane", where = "inside", hint = "Catedral, al final (segunda puerta desde la izquierda)" },
}

ns.RegisterDungeon{
    key = "sm",
    name = "Monasterio Escarlata",
    names = { enUS = "Scarlet Monastery" },
    aliases = { "monasterio escarlata", "monasterio", "escarlata", "scarlet monastery", "scarlet" },
    minLevel = 30,
    maxLevel = 46,
    entrance = { npc = "Rincón noreste", zone = "Tirisfal Glades", x = 82.6, y = 32.6,
                 note = "Dentro del edificio principal hay cuatro puertas. De izquierda a "
                     .. "derecha: Cementerio, Catedral, Armería y Biblioteca. Armería y "
                     .. "Catedral se abren con la Llave escarlata (cofre detrás de Arcanist "
                     .. "Doan, al final de la Biblioteca). Orden según Warcraft Tavern y Method." },

    quests = {
        -- Alianza
        {
            id = 1050,
            title = "Mythology of the Titans",
            level = 38,
            faction = "Alliance",
            giver = { npc = "Librarian Mae Paledust", zone = "Ironforge", x = 74.9, y = 12.5 },
            objectives = {
                { text = "Libro Mitología de los Titanes", where = "inside",
                  hint = "Biblioteca (puerta de más a la derecha): en el piso de un pasillo, bajo una ventana" },
            },
            summary = "Mae está en el Salón de los Exploradores de Ironforge. Se puede compartir.",
            verified = false,
        },
        {
            id = 96800,
            title = "Past Due",
            level = 38,
            faction = "Alliance",
            giver = { npc = "Magus Olvek", zone = "Dalaran", x = 9.5, y = 62.2 },
            objectives = {
                { text = "La magia perdida de los maestros rúnicos", where = "inside",
                  hint = "Biblioteca (puerta de más a la derecha): la suelta Arcanist Doan, el último jefe" },
            },
            summary = "Olvek está en el Enclave de Plata de Dalaran. Se puede compartir.",
            verified = false,
        },
        {
            id = 1053,
            title = "In the Name of the Light",
            level = 40,
            faction = "Alliance",
            giver = { npc = "Raleigh the Devout", zone = "Hillsbrad Foothills", x = 51.5, y = 58.4 },
            prereq = { 6141 },
            chainSteps = {
                [6141] = { npc = "Brother Crowley", zone = "Stormwind", x = 52.6, y = 43.2, note = "Brother Anton (opcional): ve con él a Desolace" },
            },
            objectives = THREE_WINGS,
            summary = "Raleigh está en la posada de Costasur. Antes: Brother Anton, que da "
                .. "Brother Crowley en la Catedral de la Luz (Stormwind): matar 30 Asoladores "
                .. "no-muertos en Desolace junto al Hermano Anton (Method dice que la cadena "
                .. "empieza con Down the Scarlet Path, de Anton). Toca tres alas. No se puede "
                .. "compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 1051,
            title = "Vorrel's Revenge",
            level = 33,
            faction = "Horde",
            giver = { npc = "Vorrel Sengutz", zone = "Monasterio Escarlata" },
            turnIn = { npc = "Monika Sengutz", zone = "Hillsbrad Foothills", x = 62.7, y = 18.9 },
            objectives = {
                { text = "Anillo de bodas de Vorrel", where = "elsewhere",
                  hint = "Lo tiene Nancy Vishas (élite), en una casita de la Costa Brumosa, Montañas de Alterac" },
            },
            summary = "Vorrel está en el potro de tortura del Cementerio (puerta de más a la izquierda), en la sala de "
                .. "Interrogator Vishas. El anillo se entrega a Monika en Molino Tarren. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 1048,
            title = "Into the Scarlet Monastery",
            level = 42,
            faction = "Horde",
            giver = { npc = "Varimathras", zone = "Undercity", x = 56.3, y = 92.2 },
            objectives = THREE_WINGS,
            summary = "Varimathras está en la sala de Sylvanas (Barrio Real de Entrañas). "
                .. "Toca tres alas. Se puede compartir.",
            verified = false,
        },
        {
            id = 1113,
            title = "Hearts of Zeal",
            level = 33,
            faction = "Horde",
            giver = { npc = "Master Apothecary Faranell", zone = "Undercity", x = 48.4, y = 69.4 },
            prereq = { 1109 },
            objectives = {
                { text = "20 Corazones de fervor", where = "both",
                  hint = "Los sueltan los Escarlatas de cualquier ala (el Cementerio, puerta de más a la izquierda, es el más bajo) y los de afuera" },
            },
            summary = "Viene después de Going, Going, Guano! (Zahúrda Rajacieno). Se completa "
                .. "sola mientras limpias. No se puede compartir.",
            verified = false,
        },
        {
            id = 1049,
            title = "Compendium of the Fallen",
            level = 38,
            faction = "Horde",
            giver = { npc = "Sage Truthseeker", zone = "Thunder Bluff", x = 34.4, y = 46.9 },
            objectives = {
                { text = "Compendio de los Caídos", where = "inside",
                  hint = "Biblioteca (puerta de más a la derecha): en una estantería del cuarto de la esquina, entre los dos últimos pasillos" },
            },
            summary = "Solo para tauren, trols y orcos: los no-muertos no pueden hacerla. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 1160,
            title = "Test of Lore",
            level = 36,
            faction = "Horde",
            giver = { npc = "Parqual Fintallas", zone = "Undercity", x = 57.8, y = 65.4 },
            prereq = { 1149 },
            chainSteps = {
                [1149] = { npc = "Dorn Plainstalker", zone = "Thousand Needles", x = 54.0, y = 41.5, note = "Test of Faith" },
            },
            objectives = {
                { text = "Los inicios de la amenaza no-muerta", where = "inside",
                  hint = "Biblioteca (puerta de más a la derecha): en una mesa de un cuarto pequeño junto al pasillo de alfombra roja, pasando el patio" },
            },
            summary = "Parqual está en el Apothecarium. Antes: Test of Faith, de Dorn "
                .. "Plainstalker (cueva al noreste de Freewind Post, Las Mil Agujas); luego "
                .. "Braug Dimspirit en Risco Cortaviento (Sierra Espolón), un libro en el "
                .. "Túmulo Dor'Danil (Vallefresno) y su pregunta: la respuesta es Neltharion. "
                .. "Method pide nivel 26. No se puede compartir.",
            verified = false,
        },

        -- Clase
        {
            id = 1951,
            title = "Rituals of Power",
            level = 40,
            classes = { "MAGE" },
            giver = { npc = "Magus Tirth", zone = "Thousand Needles", x = 78.3, y = 75.7 },
            turnIn = { npc = "Tabetha", zone = "Dustwallow Marsh", x = 46.1, y = 57.1 },
            objectives = {
                { text = "Rituales de poder", where = "inside",
                  hint = "Biblioteca (puerta de más a la derecha): al entrar al último pasillo, cerca del Compendio" },
            },
            summary = "Empieza con los instructores de mago (Journey to the Marsh) y Tabetha en "
                .. "el Lodazal (Marjal Revolcafango). Ella te manda con Tirth (Las Salinas "
                .. "Brillantes): haz /beckon al pollo \"Plucky\" Johnson y habla con él "
                .. "cuando se vuelva humano. Se entrega a Tabetha. No se puede compartir.",
            verified = false,
        },
    },
}
