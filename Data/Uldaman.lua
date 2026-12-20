-- Uldaman - Tierras Inhóspitas (Badlands)
-- Fuentes de Forever: Warcraft Tavern (uldaman-quests y uldaman; IDs de
-- forever.warcraftdb.com) y Method (IDs iguales). Warcraft Tavern dice que las
-- misiones son casi las mismas de Classic, con algunas recompensas nuevas.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Entrada principal: (43, 87) en el mapa de Loch Modan, comprobada en el juego.
--   La trasera (66, 43) es de Warcraft Tavern, sin decir de qué mapa.
-- - No se agregó Power Stones (2418): solo Method la lista, sin objetivos, y se hace
--   en las Tierras Inhóspitas.
--
-- Afuera (antes del portal): túneles de excavación con enanos Hierro Negro
-- (Shadowforge) y trogg élite. Ahí están el Cofre antiguo, el cofre de los Garrett,
-- el tesoro de Krom, las urnas y Magregan Deepshadow.
-- Jefes: The Lost Dwarves (Baelog, Eric y Olaf) y Revelosh (el orden de estos dos
-- cambia según la fuente), Ironaya, Obsidian Sentinel, Ancient Stone Keeper,
-- Galgann Firehammer, Grimlok y Archaedas.
local _, ns = ...

ns.RegisterDungeon{
    key = "ulda",
    name = "Uldaman",
    names = { enUS = "Uldaman" },
    aliases = { "uldaman", "ulda" },
    minLevel = 41,
    maxLevel = 51,
    entrance = { npc = "Entrada principal, al sur de Loch Modan", zone = "Loch Modan", x = 43.0, y = 87.0,
                 note = "Hay dos entradas. La principal está en el borde sur de Loch Modan, "
                     .. "pegada a las Tierras Inhóspitas (43, 87 en el mapa de Loch Modan): pasa "
                     .. "por túneles de excavación llenos de élites, donde están varios objetivos "
                     .. "AFUERA. La trasera está en una cueva con trogg élite en la Quebrada "
                     .. "Alapolvo (66, 43 en las Tierras Inhóspitas, según Warcraft Tavern)." },

    quests = {
        -- General (ambas facciones)
        {
            id = 709,
            title = "Solution to Doom",
            level = 40,
            giver = { npc = "Theldurin the Lost", zone = "Badlands", x = 51.2, y = 76.8 },
            objectives = {
                { text = "Tablilla de Ryun'eh", where = "outside",
                  hint = "En el Cofre antiguo, en la excavación antes del portal" },
            },
            summary = "Theldurin está en Agmond's End (Tierras Inhóspitas). Hazla antes de "
                .. "entrar. Se puede compartir.",
            verified = false,
        },
        {
            id = 2278,
            title = "The Platinum Discs",
            level = 47,
            startsFrom = { item = "Discos de Norgannon", zone = "Uldaman" },
            objectives = {
                { text = "Activar los Discos de Norgannon", where = "inside",
                  hint = "En la sala secreta detrás de la arena de Archaedas, al final" },
            },
            summary = "Empieza y termina en los Discos. Abre una cadena larga, un poco distinta "
                .. "para cada facción (las fuentes no dan sus pasos). No se puede compartir.",
            verified = false,
        },

        -- Alianza
        {
            id = 2398,
            title = "The Lost Dwarves",
            level = 40,
            faction = "Alliance",
            giver = { npc = "Prospector Stormpike", zone = "Ironforge", x = 74.6, y = 11.8 },
            turnIn = { npc = "Baelog", zone = "Uldaman" },
            chain = { 2398, 2240 },
            objectives = {
                { text = "Encontrar a Baelog", where = "inside",
                  hint = "Con los Enanos perdidos (Baelog, Eric y Olaf), al principio" },
            },
            summary = "Stormpike está en el Salón de los Exploradores de Ironforge. Al "
                .. "entregarla, Baelog da The Hidden Chamber. Se puede compartir.",
            verified = false,
        },
        {
            id = 2240,
            title = "The Hidden Chamber",
            level = 40,
            faction = "Alliance",
            giver = { npc = "Baelog", zone = "Uldaman" },
            turnIn = { npc = "Prospector Stormpike", zone = "Ironforge", x = 74.6, y = 11.8 },
            prereq = { 2398 },
            chain = { 2398, 2240 },
            objectives = {
                { text = "Medallón de Gni'kiv", where = "inside", hint = "En el cofre junto a Baelog" },
                { text = "La Vara de Tsol", where = "inside", hint = "La suelta Revelosh" },
                { text = "Usar el Bastón de Prehistoria", where = "inside",
                  hint = "Junta las dos piezas y úsalo en la máquina sobre el pueblo en miniatura: aparece Ironaya; mátala y entra a la cámara de donde salió" },
            },
            summary = "Se entrega a Stormpike en Ironforge. No se puede compartir.",
            verified = false,
        },
        {
            id = 2198,
            title = "The Shattered Necklace",
            level = 41,
            faction = "Alliance",
            startsFrom = { item = "Collar destrozado", zone = "Uldaman", where = "both" },
            turnIn = { npc = "Talvash del Kissel", zone = "Ironforge", x = 36.4, y = 3.6 },
            objectives = {
                { text = "Llevar el collar a Talvash del Kissel", where = "elsewhere",
                  hint = "Barrio Místico, Ironforge" },
            },
            summary = "El collar lo sueltan los enanos Shadowforge, afuera o adentro. Sigue "
                .. "Restoring the Necklace (5 Barras de plata para Talvash) y luego buscar los "
                .. "Restos de un paladín dentro de Uldaman; el Vial de adivinación de Talvash "
                .. "permite entregar desde adentro. No se puede compartir.",
            verified = false,
        },
        {
            id = 17,
            title = "Uldaman Reagent Run",
            level = 42,
            faction = "Alliance",
            giver = { npc = "Ghak Healtouch", zone = "Loch Modan", x = 37.1, y = 49.4 },
            prereq = { 2500 },
            chainSteps = {
                [2500] = { npc = "Ghak Healtouch", zone = "Loch Modan", x = 37.1, y = 49.4, note = "Badlands Reagent Run" },
            },
            objectives = {
                { text = "12 Sombreros de hongo magenta", where = "inside",
                  hint = "Hongos en el suelo, dentro de Uldaman" },
            },
            summary = "Ghak está en Thelsamar. Antes: Badlands Reagent Run, también de él. "
                .. "Method pide nivel 38. No se puede compartir.",
            verified = false,
        },
        {
            id = 1360,
            title = "Reclaimed Treasures",
            level = 43,
            faction = "Alliance",
            giver = { npc = "Krom Stoutarm", zone = "Ironforge", x = 74.3, y = 9.5 },
            objectives = {
                { text = "Tesoro de Krom Stoutarm", where = "outside",
                  hint = "En la excavación justo antes del portal" },
            },
            summary = "Krom está en el Salón de los Exploradores de Ironforge. Se puede compartir.",
            verified = false,
        },
        {
            id = 722,
            title = "Amulet of Secrets",
            level = 40,
            faction = "Alliance",
            giver = { npc = "Hammertoe Grez", zone = "Badlands", x = 37.9, y = 10.6, where = "outside" },
            prereq = { 721 },
            chain = { 720, 721, 722 },
            chainSteps = {
                [720] = { note = "A Sign of Hope: empieza con un Mapa arrugado en la Excavación de Hammertoe (Tierras Inhóspitas)" },
                [721] = { npc = "Prospector Ryedol", zone = "Badlands", x = 53.4, y = 43.4,
                           note = "Prospector Ryedol te manda con Hammertoe Grez" },
            },
            objectives = {
                { text = "Amuleto de Hammertoe", where = "outside",
                  hint = "Lo suelta Magregan Deepshadow, afuera del portal" },
            },
            summary = "Hammertoe está justo afuera de Uldaman. Después sigue la cadena hasta "
                .. "The Lost Tablets of Will. No se puede compartir.",
            verified = false,
        },
        {
            id = 1139,
            title = "The Lost Tablets of Will",
            level = 45,
            faction = "Alliance",
            giver = { npc = "Advisor Belgrum", zone = "Ironforge", x = 77.3, y = 9.8 },
            objectives = {
                { text = "Tablilla de la Voluntad", where = "inside",
                  hint = "Junto a Galgann Firehammer" },
            },
            summary = "Belgrum está en el Salón de los Exploradores de Ironforge. Viene después "
                .. "de Amulet of Secrets y algunos pasos más (las fuentes no los detallan). "
                .. "Method pide nivel 30. No se puede compartir.",
            verified = false,
        },
        {
            id = 704,
            title = "Agmond's Fate",
            level = 38,
            faction = "Alliance",
            giver = { npc = "Prospector Ironband", zone = "Loch Modan", x = 65.9, y = 65.6 },
            objectives = {
                { text = "4 Urnas de piedra talladas", where = "outside",
                  hint = "En la excavación justo antes del portal" },
            },
            summary = "Ironband está en su Excavación de Loch Modan. Antes van varias misiones "
                .. "de Loch Modan que empiezan con Ironband Wants You, de Prospector Stormpike. "
                .. "Method pide nivel 33. No se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 2202,
            title = "Uldaman Reagent Run",
            level = 42,
            faction = "Horde",
            giver = { npc = "Jarkal Mossmeld", zone = "Badlands", x = 2.4, y = 46.1 },
            prereq = { 2258 },
            chainSteps = {
                [2258] = { npc = "Jarkal Mossmeld", zone = "Badlands", x = 2.4, y = 46.1, note = "Badlands Reagent Run" },
            },
            objectives = {
                { text = "12 Sombreros de hongo magenta", where = "inside",
                  hint = "Hongos en el suelo, dentro de Uldaman" },
            },
            summary = "Jarkal está en Kargath. Antes: Badlands Reagent Run, también de él. "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 2342,
            title = "Reclaimed Treasures",
            level = 43,
            faction = "Horde",
            giver = { npc = "Patrick Garrett", zone = "Undercity", x = 62.3, y = 48.6 },
            objectives = {
                { text = "Tesoro de la familia Garrett", where = "outside",
                  hint = "En el Cofre de la familia Garrett, en la excavación justo antes del portal" },
            },
            summary = "Patrick está en Entrañas (Barrio del Comercio). Se puede compartir.",
            verified = false,
        },
        {
            id = 2283,
            title = "Necklace Recovery",
            level = 41,
            faction = "Horde",
            giver = { npc = "Dran Droffers", zone = "Orgrimmar", x = 59.5, y = 36.6 },
            objectives = {
                { text = "Collar destrozado", where = "both",
                  hint = "Lo sueltan los enanos Shadowforge, afuera y adentro" },
            },
            summary = "Dran está en La Calle Mayor (The Drag) de Orgrimmar. Puedes tomar la "
                .. "misión antes o después de conseguir el collar. No se puede compartir.",
            verified = false,
        },
    },
}
