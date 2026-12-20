-- Castillo de Colmillo Oscuro (Shadowfang Keep) - Bosque de Argénteos (Silverpine)
-- Fuentes de Forever: Warcraft Tavern (shadowfang-keep-quests y shadowfang-keep; IDs
-- de forever.warcraftdb.com) y Method. Warcraft Tavern dice que las misiones son las
-- de Classic salvo recompensas, más una de pícaro que viene de Season of Discovery.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - La Alianza no tiene misiones propias aquí.
-- - Las dos de paladín (The Test of Righteousness y A Moon-Kissed Blade) están en
--   Data/Deadmines.lua: piden piezas de varias dungeons y una misión solo puede estar
--   en una. Sus pistas dicen qué se saca de aquí.
-- - Entrada: coordenadas de Warcraft Tavern.
--
-- Jefes en orden: Rethilgore (abre la puerta del patio), Razorclaw the Butcher (se
-- puede saltar subiendo desde el patio), Baron Silverlaine, Commander Springvale,
-- Odo the Blindwatcher, Fenrus the Devourer (en la biblioteca redonda), Wolf Master
-- Nandos y Archmage Arugal. Raro: Deathsworn Captain.
local _, ns = ...

ns.RegisterDungeon{
    key = "sfk",
    name = "Castillo de Colmillo Oscuro",
    names = { enUS = "Shadowfang Keep" },
    aliases = { "castillo de colmillo oscuro", "colmillo oscuro", "colmillo",
                "shadowfang keep", "shadowfang" },
    minLevel = 20,
    maxLevel = 30,
    entrance = { npc = "En las montañas al norte de Pyrewood", zone = "Silverpine Forest", x = 44.5, y = 68.0 },

    quests = {
        -- Horda
        {
            id = 1098,
            title = "Deathstalkers in Shadowfang",
            level = 25,
            faction = "Horde",
            giver = { npc = "High Executor Hadrec", zone = "Silverpine Forest", x = 43.4, y = 40.9 },
            turnIn = { npc = "Deathstalker Vincent", zone = "Castillo de Colmillo Oscuro" },
            objectives = {
                { text = "Encontrar a Deathstalker Adamant", where = "inside",
                  hint = "En una celda de la sala de Rethilgore" },
                { text = "Encontrar a Deathstalker Vincent", where = "inside",
                  hint = "Su cadáver está bajando las escaleras a la derecha, al abrir la puerta del patio" },
            },
            summary = "Hadrec está en el Sepulcro. Se entrega adentro, en el cadáver de Vincent. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 1013,
            title = "The Book of Ur",
            level = 26,
            faction = "Horde",
            giver = { npc = "Keeper Bel'dugur", zone = "Undercity", x = 53.7, y = 54.5 },
            objectives = {
                { text = "El Libro de Ur", where = "inside",
                  hint = "En un estante de la biblioteca redonda donde está Fenrus the Devourer" },
            },
            summary = "Bel'dugur está en el Apothecarium de Entrañas. Se puede compartir.",
            verified = false,
        },
        {
            id = 1014,
            title = "Arugal Must Die",
            level = 27,
            faction = "Horde",
            giver = { npc = "Dalar Dawnweaver", zone = "Silverpine Forest", x = 44.2, y = 39.8 },
            objectives = {
                { text = "Cabeza de Arugal", where = "inside",
                  hint = "La suelta Archmage Arugal, el último jefe" },
            },
            summary = "Dalar está en el Sepulcro. Recompensa: Sello de Sylvanas. "
                .. "Se puede compartir.",
            verified = false,
        },

        -- Clase
        {
            id = 1740,
            title = "The Orb of Soran'ruk",
            level = 25,
            classes = { "WARLOCK" },
            giver = { npc = "Doan Karhan", zone = "The Barrens", x = 49.3, y = 57.2 },
            objectives = {
                { text = "Fragmento grande de Soran'ruk", where = "inside",
                  hint = "Lo sueltan los Shadowfang Darksoul (élite)" },
                { text = "Fragmentos de Soran'ruk", where = "elsewhere",
                  hint = "La otra mitad se consigue en las Cavernas de Brazanegra" },
            },
            summary = "Doan está en el cruce de caminos cerca del Campamento Taurajo. "
                .. "Para ambas facciones (Method).",
            verified = false,
        },
        {
            id = 78261,
            title = "The Horn of Xelthos (Solo)",
            level = 23,
            classes = { "ROGUE" },
            giver = { npc = "Dead Drop", zone = "Silverpine Forest", x = 47.1, y = 71.0 },
            objectives = {
                { text = "Cuerno de Xelthos", where = "inside",
                  hint = "Las fuentes no dicen quién lo suelta ni dónde está" },
            },
            summary = "Viene de Season of Discovery. Se toma y se entrega en el Dead Drop de "
                .. "Pyrewood. Hay que hacerla solo: no se completa en un grupo normal.",
            verified = false,
        },
    },
}
