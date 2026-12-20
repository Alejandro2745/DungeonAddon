-- Stratholme: Entrada principal (Stratholme Living / Main Gate, lado Escarlata)
-- Tierras de la Peste del Este.
-- Fuentes: Warcraft Tavern (stratholme-living y stratholme-living-quests), comprobada con
-- Wowhead Forever (los IDs usados existen). Method da 404.
-- - Warcraft Tavern dice que la guía está basada en Classic porque la dungeon no se
--   podía jugar en la beta de Forever. La página "Stratholme Main Gate" de la wiki es la
--   versión de Cataclysm (IDs 27xxx que dan 404 en Forever): no se usó.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Las misiones del lado de la Entrada de servicio (Ramstein, Houses of the Holy, Above
--   and Beyond, Aurius' Reckoning, Menethil's Gift, The Flesh Does Not Lie, The Active
--   Agent) quedan para esa ala.
-- - Sin coordenadas.
--
-- Jefes: Skul (raro), The Unforgiven, Hearthsinger Forresten (raro), Postmaster Malown
-- (sale al abrir el tercer buzón con las llaves del Stratholme Courier), Timmy the Cruel,
-- Crimson Hammersmith, Cannon Master Willey, Archivist Galford y Grand Crusader Dathrohan
-- (Balnazzar). Jarien y Sothos se invocan con el brasero (conjunto 0.5).
local _, ns = ...

local IN = "Stratholme: Entrada principal"

ns.RegisterDungeon{
    key = "strat",
    name = "Stratholme: Entrada principal",
    names = { enUS = "Stratholme: Main Gate" },
    aliases = { "stratholme entrada principal", "stratholme", "strat", "strat live",
                "stratholme living", "main gate", "bastion escarlata" },
    minLevel = 58,
    maxLevel = 60,
    -- Comprobada en el juego.
    entrance = { npc = "Puerta principal de Stratholme", zone = "Eastern Plaguelands", x = 26.0, y = 14.0,
                 note = "La entrada principal está en el noroeste de las Tierras de la Peste del "
                     .. "Este. Según la guía de Forever, para el Bastión Escarlata alguien del "
                     .. "grupo necesita la Llave Escarlata (cofre de Arcanist Doan, en la "
                     .. "Biblioteca del Monasterio Escarlata). El ala de no-muertos se abre con la "
                     .. "Llave de la ciudad. Postmaster Malown: el Stratholme Courier suelta 3 "
                     .. "llaves de buzón; al abrir el tercer buzón aparece." },

    quests = {
        {
            id = 5214,
            title = "The Great Ezra Grimm",
            level = 60,
            giver = { npc = "Smokey LaRue", zone = "Eastern Plaguelands", x = 70.9, y = 48.4 },
            objectives = {
                { text = "Tabaco de primera de Grimm", where = "inside",
                  hint = "Desde la entrada a la izquierda, al fondo del callejón: abre la caja y mata a Ezra Grimm" },
            },
            summary = "Smokey está en la Capilla de la Esperanza de la Luz. Antes se llamaba The "
                .. "Great Fras Siabi. Limpia el callejón antes de abrir la caja: atrae a los de alrededor.",
            verified = false,
        },
        {
            id = 5251,
            title = "The Archivist",
            level = 60,
            giver = { npc = "Duke Nicholas Zverenhoff", zone = "Eastern Plaguelands", x = 71.6, y = 50.1 },
            chain = { 5251, 5262 },
            objectives = {
                { text = "Matar a Archivist Galford", where = "inside", hint = "En el Bastión Escarlata" },
                { text = "Quemar el Archivo Escarlata", where = "inside", hint = "En la sala de Galford" },
            },
            summary = "El duque está en la Capilla de la Esperanza de la Luz. Sigue The Truth "
                .. "Comes Crashing Down: si ya vas a matar a Dathrohan, toma antes las dos.",
            verified = false,
        },
        {
            id = 5262,
            title = "The Truth Comes Crashing Down",
            level = 60,
            giver = { npc = "Duke Nicholas Zverenhoff", zone = "Eastern Plaguelands", x = 71.6, y = 50.1 },
            prereq = { 5251 },
            chain = { 5251, 5262 },
            objectives = {
                { text = "Cabeza de Balnazzar", where = "inside", hint = "Mata a Grand Crusader Dathrohan (Balnazzar)" },
            },
            summary = "Sigue Above and Beyond, en el lado de la Entrada de servicio (Baron Rivendare).",
            verified = false,
        },
        {
            id = 5848,
            title = "Of Love and Family",
            level = 60,
            giver = { npc = "Artist Renfray", zone = "Western Plaguelands", x = 65.8, y = 75.4 },
            turnIn = { npc = "Tirion Fordring", zone = "Eastern Plaguelands", x = 5.2, y = 35.6 },
            prereq = { 5846 },
            chain = { 5742, 5781, 5845, 5846, 5848 },
            chainSteps = {
                [5742] = { npc = "Tirion Fordring", zone = "Eastern Plaguelands", x = 5.2, y = 35.6, note = "Redemption: junto al río Thondoril" },
                [5781] = { npc = "Tirion Fordring", zone = "Eastern Plaguelands", x = 5.2, y = 35.6, note = "Of Forgotten Memories" },
                [5845] = { npc = "Tirion Fordring", zone = "Eastern Plaguelands", x = 5.2, y = 35.6, note = "Of Lost Honor" },
                [5846] = { npc = "Tirion Fordring", zone = "Eastern Plaguelands", x = 5.2, y = 35.6, note = "Of Love and Family (1): busca pistas en Caer Darrow" },
            },
            objectives = {
                { text = "El cuadro", where = "inside", hint = "Un cuadro sin terminar en la sala de Archivist Galford" },
            },
            summary = "Renfray está en Caer Darrow. Se entrega a Tirion en el río Thondoril; "
                .. "la cadena sigue con Find Myranda. No se puede compartir.",
            verified = false,
        },
        {
            id = 5122,
            title = "The Medallion of Faith",
            level = 60,
            giver = { npc = "Aurius", zone = IN },
            objectives = {
                { text = "Medallón de la fe", where = "inside", hint = "Lo guarda Malor the Zealous, al fondo del Bastión Escarlata" },
            },
            summary = "Aurius está en la Capilla de Alonsus, del lado de la Entrada de servicio. "
                .. "En la misma partida sigue Aurius' Reckoning (Baron Rivendare). Repetible.",
            verified = false,
        },
        {
            id = 5282,
            title = "The Restless Souls",
            level = 60,
            giver = { npc = "Egan", zone = "Eastern Plaguelands", x = 11.4, y = 26.6 },
            prereq = { 5281 },
            chain = { 5281, 5282 },
            chainSteps = {
                [5281] = { npc = "Caretaker Alen", zone = "Eastern Plaguelands", x = 69.9, y = 53.7, note = "The Restless Souls (1): busca a Egan cerca de Stratholme" },
            },
            objectives = {
                { text = "Liberar 15 almas", where = "inside",
                  hint = "Usa el Desintegrador de Egan en los ciudadanos fantasmales (Plaza del Rey, Calle del Mercado)" },
            },
            summary = "Caretaker Alen está en la Capilla de la Esperanza de la Luz; Egan, afuera "
                .. "de Stratholme.",
            verified = false,
        },
    },
}
