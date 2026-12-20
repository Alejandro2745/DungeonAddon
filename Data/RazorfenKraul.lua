-- Zahúrda Rajacieno (Razorfen Kraul) - Los Baldíos
-- Fuentes de Forever: Warcraft Tavern (razorfen-kraul-quests y razorfen-kraul; IDs de
-- forever.warcraftdb.com) y Method (wow-forever/dungeons/razorfen-kraul; IDs iguales,
-- no trae las dos misiones de guerrero). Warcraft Tavern dice que en Forever la
-- dungeon casi no cambió respecto a Classic, salvo botín y recompensas.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Entrada: (45.5, 89.6) en el mapa 1413, comprobada en el juego.
--
-- Jefes (el orden cambia según la fuente): Roogug, Aggem Thorncurse, Death Speaker
-- Jargba, Overlord Ramtusk, Agathelos the Raging y Charlga Razorflank (la última, en
-- su choza). Raros: Earthcaller Halmgar y Blind Hunter.
local _, ns = ...

ns.RegisterDungeon{
    key = "rfk",
    name = "Zahúrda Rajacieno",
    names = { enUS = "Razorfen Kraul" },
    aliases = { "zahurda rajacieno", "zahúrda rajacieno", "zahurda", "zahúrda",
                "rajacieno", "razorfen kraul", "kraul" },
    minLevel = 29,
    maxLevel = 38,
    entrance = { npc = "Junto al Gran Elevador", zone = "The Barrens", x = 45.5, y = 89.6 },

    quests = {
        -- General (ambas facciones)
        {
            id = 1221,
            title = "Blueleaf Tubers",
            level = 26,
            giver = { npc = "Mebok Mizzyrix", zone = "The Barrens", x = 62.4, y = 37.6 },
            objectives = {
                { text = "6 Tubérculos de hoja azul", where = "inside",
                  hint = "Saca la tuza con la Caja con agujeros y usa la Vara de mando para que busque" },
            },
            summary = "Mebok está en Ratchet. Antes de salir, toma la Caja con agujeros, la Vara "
                .. "de mando y el Manual del dueño que están junto a él. No se puede compartir.",
            verified = false,
        },
        {
            id = 1144,
            title = "Willix the Importer",
            level = 30,
            giver = { npc = "Willix the Importer", zone = "Zahúrda Rajacieno" },
            objectives = {
                { text = "Escoltar a Willix hasta la salida", where = "inside",
                  hint = "No te alejes de él o falla" },
                { text = "Entregarla a Willix", where = "outside",
                  hint = "Justo afuera del portal; asegúrate de que diga completa antes de salir" },
            },
            summary = "Willix está en una tienda cerca de Charlga, al final. Conviene tomarla "
                .. "cuando ya limpiaste el camino de vuelta. No se puede compartir.",
            verified = false,
        },

        -- Alianza
        {
            id = 1142,
            title = "Mortality Wanes",
            level = 30,
            faction = "Alliance",
            giver = { npc = "Heralath Fallowbrook", zone = "Zahúrda Rajacieno" },
            turnIn = { npc = "Treshala Fallowbrook", zone = "Darnassus", x = 69.5, y = 67.8 },
            objectives = {
                { text = "Colgante de Treshala", where = "inside",
                  hint = "Puede soltarlo cualquier jabaespín de la dungeon" },
                { text = "Llevarlo a Treshala Fallowbrook", where = "elsewhere",
                  hint = "Bancal de los Artesanos, Darnassus" },
            },
            summary = "Heralath está tirado en el suelo cerca de la zona del último jefe. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 1101,
            title = "The Crone of the Kraul",
            level = 34,
            faction = "Alliance",
            giver = { npc = "Falfindel Waywarder", zone = "Feralas", x = 89.6, y = 46.6 },
            prereq = { 1100 },
            chain = { 1100, 1101 },
            chainSteps = {
                [1100] = { item = "Diario de Henrig Lonebrow", zone = "Thousand Needles", x = 31.3, y = 28.1,
                           note = "Lonebrow's Journal: empieza con el Diario de Henrig Lonebrow, junto a un enano muerto al pie del Gran Elevador" },
            },
            objectives = {
                { text = "Medallón de Razorflank", where = "inside",
                  hint = "Lo suelta Charlga Razorflank, la última jefa" },
            },
            summary = "Falfindel está en Thalanaar (Feralas, en la frontera con Las Mil Agujas). "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 1701,
            title = "Fire Hardened Mail",
            level = 28,
            faction = "Alliance",
            classes = { "WARRIOR" },
            giver = { npc = "Furen Longbeard", zone = "Stormwind", x = 64.6, y = 37.2 },
            objectives = {
                { text = "Vial de flogisto", where = "inside", hint = "Lo suelta Roogug, el primer jefe" },
                { text = "Cuerno galvanizado", where = "elsewhere",
                  hint = "Matriarca quimera, Sierra Espolón" },
                { text = "12 Cuernos chamuscados", where = "elsewhere",
                  hint = "Quimeras jóvenes y crías, Sierra Espolón" },
                { text = "50 Colmillos de araña chamuscados", where = "elsewhere",
                  hint = "Acechadores de sanguijuelas y de cueva, Los Humedales" },
            },
            summary = "Empieza con Wu Shen (instructor de guerreros, Stormwind): habla con Yorus "
                .. "Barleybrew en Lakeshire, trae el Barril de Escaldador de las Cavernas "
                .. "Rethban (tienes una hora) y llévaselo a Furen en el Distrito de los Enanos. "
                .. "Después sigue una cadena con piezas de armadura. No se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 1109,
            title = "Going, Going, Guano!",
            level = 33,
            faction = "Horde",
            giver = { npc = "Master Apothecary Faranell", zone = "Undercity", x = 48.4, y = 69.4 },
            objectives = {
                { text = "Guano de Kraul", where = "inside",
                  hint = "Lo sueltan los Murciélagos de Kraul, pasando a Overlord Ramtusk (silencian)" },
            },
            summary = "Faranell está en el Apothecarium. Sigue con Hearts of Zeal, para el "
                .. "Monasterio Escarlata. Se puede compartir. Las coordenadas son las de "
                .. "Unending Torment (Ruinas de Lordaeron).",
            verified = false,
        },
        {
            id = 1102,
            title = "A Vengeful Fate",
            level = 34,
            faction = "Horde",
            giver = { npc = "Auld Stonespire", zone = "Thunder Bluff", x = 36.0, y = 59.9 },
            objectives = {
                { text = "Corazón de Razorflank", where = "inside",
                  hint = "Lo suelta Charlga Razorflank, la última jefa" },
            },
            summary = "Auld está en la Elevación Inferior de Cima del Trueno. Se puede compartir.",
            verified = false,
        },
        {
            id = 6522,
            title = "An Unholy Alliance",
            level = 36,
            faction = "Horde",
            startsFrom = { item = "Pergamino pequeño", zone = "Zahúrda Rajacieno" },
            turnIn = { npc = "Varimathras", zone = "Undercity", x = 56.3, y = 92.2 },
            objectives = {
                { text = "Llevar el pergamino a Varimathras", where = "elsewhere",
                  hint = "En la sala de Sylvanas, Entrañas" },
            },
            chain = { 6522, 6521 },
            summary = "Charlga Razorflank suelta el pergamino que inicia la misión. Sigue la "
                .. "segunda parte en Horado Rajacieno (la cabeza del Embajador Malcin). "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 1838,
            title = "Brutal Armor",
            level = 30,
            faction = "Horde",
            classes = { "WARRIOR" },
            giver = { npc = "Thun'grim Firegaze", zone = "The Barrens", x = 57.2, y = 30.3 },
            objectives = {
                { text = "Vial de flogisto", where = "inside", hint = "Lo suelta Roogug, el primer jefe" },
                { text = "10 Barras de hierro", where = "elsewhere", hint = "Minería o casa de subastas" },
                { text = "10 Azurita en polvo", where = "elsewhere",
                  hint = "Mineros de Trabalomas, Mina Azurelode (Laderas de Trabalomas)" },
                { text = "15 Lingotes de hierro ahumado", where = "elsewhere",
                  hint = "Kóbolds de Risco Cortaviento, Sierra Espolón" },
            },
            summary = "Empieza con Sorek (instructor de guerreros, Orgrimmar): habla con Ruga "
                .. "Ragetotem en Campamento Taurajo, junta 5 Antenas temblorosas de los "
                .. "silítidos al sur y ve con Thun'grim, en las colinas al este del Cruce. "
                .. "No se puede compartir.",
            verified = false,
        },
    },
}
