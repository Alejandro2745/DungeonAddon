-- El Salón de Señores Feudales (Hall of Thanes) - Ironforge antigua
-- Dungeon exclusiva de Forever. Fuentes: Warcraft Tavern (hall-of-thanes-quests,
-- IDs de forever.warcraftdb.com) y Method (wow-forever/dungeons/hall-of-thanes,
-- actualizada el 17 de noviembre de 2026). Los IDs coinciden en las dos.
-- - Nombre en español: "El Salón de Señores Feudales", como lo llama el cliente (usuario).
-- - Única coordenada: Earthseer Farsen (Warcraft Tavern). La entrada no tiene.
-- - Las misiones de Alianza las comprobó el usuario en el juego (verified = true).
-- - Horda: Warcraft Tavern dice que no tiene misiones; Method dice que puede hacer
--   The Restless Dead y An Ancient Grudge. Esas dos quedan sin facción.
--
-- Jefes en orden: Faldrim Anvilmar, Magmatus, Plunder y Durgen Dirgehammer (en el
-- Relicario de los Reyes, al final).
local _, ns = ...

ns.RegisterDungeon{
    key = "thanes",
    name = "El Salón de Señores Feudales",
    names = { enUS = "Hall of Thanes" },
    aliases = { "el salón de señores feudales", "el salon de señores feudales",
                "salón de señores feudales", "salon de señores feudales", "salon de senores feudales",
                "salón de los señores feudales", "salon de los señores feudales",
                "señores feudales", "senores feudales", "hall of thanes", "thanes" },
    minLevel = 13,
    maxLevel = 20,
    -- Zona sellada bajo el Alto Trono de Ironforge. La coordenada es la entrada al
    -- sótano (comprobada en el juego); el salón está más abajo.
    entrance = { npc = "Entrada al sótano del Alto Trono", zone = "Ironforge", x = 44.4, y = 51.9 },

    quests = {
        -- General (Method dice que la Horda también puede hacerlas)
        {
            id = 96394,
            title = "The Restless Dead",
            level = 15,
            giver = { npc = "Afadra Dunwall", zone = "Ironforge", x = 33.0, y = 48.2, where = "outside" },
            objectives = {
                { text = "Matar 15 Apariciones enfurecidas", where = "inside",
                  hint = "Fantasmas de las primeras salas" },
                { text = "Matar 10 Almas atormentadas", where = "inside",
                  hint = "Fantasmas de las primeras salas" },
            },
            summary = "Afadra está AFUERA, cerca de la entrada (comprobado en el juego). Se entrega a "
                .. "ella misma. Warcraft Tavern la marca solo para Alianza; Method dice que "
                .. "la Horda también puede hacerla. Se puede compartir.",
            verified = true,
        },
        {
            id = 96395,
            title = "An Ancient Grudge",
            level = 15,
            giver = { npc = "Ghostly Attendant", zone = "El Salón de Señores Feudales" },
            objectives = {
                { text = "Derrotar a Faldrim Anvilmar", where = "inside", hint = "El primer jefe" },
            },
            summary = "El Asistente fantasmal está en la segunda sala. Se puede entregar a la "
                .. "salida. Warcraft Tavern la marca solo para Alianza; Method dice que la "
                .. "Horda también puede hacerla. Se puede compartir.",
            verified = true,
        },

        -- Alianza
        {
            id = 96403,
            title = "Important Heirlooms",
            level = 15,
            faction = "Alliance",
            giver = { npc = "Thom Filch", zone = "Ironforge", x = 32.2, y = 44.5, where = "outside" },
            objectives = {
                { text = "8 Reliquias enanas", where = "inside",
                  hint = "En plataformas elevadas con velas, en los pasillos de toda la dungeon" },
            },
            summary = "Thom Filch está AFUERA, junto al puente que lleva a la entrada. Se "
                .. "entrega a él mismo. Se puede compartir.",
            verified = true,
        },
        {
            id = 96393,
            title = "Old Ironforge Incursion",
            level = 16,
            faction = "Alliance",
            giver = { npc = "Earthseer Farsen", zone = "Dun Morogh", x = 64.8, y = 58.5 },
            turnIn = { npc = "King Magni Bronzebeard", zone = "Ironforge", x = 39.1, y = 56.2 },
            -- Según el usuario, Nip 'Em in the Bud (96390) no hace falta: basta Farsen's
            -- Watch y el mapa que suelta un espía. ID 96392 de la guía RestedXP.
            prereq = { 96391 },
            chain = { 96392, 96391, 96393 },
            chainSteps = {
                [96392] = { npc = "Earthseer Farsen", zone = "Dun Morogh", x = 64.8, y = 58.5,
                            note = "Farsen's Watch: habla con Farsen para mirar con su pájaro" },
                [96391] = { item = "Mapa Hierro Negro (lo suelta un Espía Hierro Negro)",
                            zone = "Dun Morogh", x = 76.7, y = 60.7,
                            note = "Underground Map: mata espías en esa zona hasta que uno suelte el mapa; "
                                .. "úsalo y vuelve con Farsen. Nip 'Em in the Bud (96390, matar 10 "
                                .. "espías) es opcional" },
            },
            objectives = {
                { text = "Cabeza de Durgen Dirgehammer", where = "inside",
                  hint = "La suelta Durgen Dirgehammer, el último jefe" },
            },
            summary = "Farsen está en la Cantera de Gol'Bolar (Dun Morogh). Empieza con Farsen's "
                .. "Watch; después solo hace falta el mapa que suelta un espía. Se entrega al Rey "
                .. "Magni en Ironforge. Se puede compartir.",
            verified = true,
        },
        {
            id = 98423,
            title = "The Treaty of Understanding",
            level = 16,
            faction = "Alliance",
            startsFrom = { item = "Tratado de Entendimiento", zone = "El Salón de Señores Feudales" },
            turnIn = { npc = "King Magni Bronzebeard", zone = "Ironforge", x = 39.1, y = 56.2 },
            objectives = {
                { text = "Llevar el Tratado al Rey Magni", where = "elsewhere",
                  hint = "En Ironforge" },
            },
            summary = "Empieza en la tablilla del Tratado, detrás de una puerta de bóveda en la "
                .. "sala del último jefe. No se puede compartir.",
            verified = true,
        },
    },
}
