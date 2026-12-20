-- Prisión de Alcaz (Alcaz Island Prison) - exclusiva de WoW Forever
-- Isla de Alcaz, al noreste de Dustwallow Marsh.
-- Fuentes: guías de Warcraft Tavern y warcraft.wiki.gg. Los IDs vienen de la
-- base de datos de Forever que enlaza Warcraft Tavern. Las misiones de Alianza y las
-- generales las comprobó el usuario en el juego; las de Horda no.
-- Nivel: las comprobadas por el usuario tienen 48 (el requerido); las de Horda, 53, el
-- nivel de la misión según QuestieDB. Quién da los pasos de la Horda también sale de ahí.
--
-- Jefes (ruta sugerida):
--   1. Tidemistress Ca'zass - de frente desde la entrada
--   2. Overseer Wrex - a la izquierda; suelta el Llavero del capataz
--   3. The Questioner - tras la puerta con barrotes a la derecha (necesita el llavero).
--      Mejor dejarlo para el final: la llave de Mason Connery solo sirve si ya tienes
--      su misión, que se acepta en la sala de Zarla (dato del usuario)
--   4. Katerina the Cleaner - pasillo inferior; Commander Folkar encadenado detrás
--   5. Zarla Ober / Blazeroar - la sala más grande
local _, ns = ...

local QUESTIONER_HINT = "The Questioner está tras la puerta con barrotes a la derecha de la "
    .. "entrada. Primero mata a Overseer Wrex (izquierda): suelta el llavero que la abre"

ns.RegisterDungeon{
    key = "alcaz",
    name = "Prisión de Alcaz",
    names = { enUS = "Alcaz Island Prison" },
    aliases = { "alcaz", "prision", "prisión", "alcaz prison" },
    minLevel = 48,
    maxLevel = 55,
    entrance = { npc = "Sótano del edificio grande", zone = "Dustwallow Marsh", x = 75.0, y = 15.0 },

    quests = {
        -- General (ambas facciones)
        {
            id = 96335,
            title = "The Man in the Iron Chains",
            level = 48,
            giver = { npc = "Mason Connery", zone = "Prisión de Alcaz" },
            chain = { 96335, 96337 },
            objectives = {
                { text = "Llave de grilletes ornamentada", where = "inside",
                  hint = "La suelta The Questioner. No lo mates antes de tener esta misión. "
                      .. QUESTIONER_HINT },
            },
            summary = "Mason Connery está encerrado en una celda de la sala de Zarla. Conviene "
                .. "dejar a The Questioner para el final: primero mata a Zarla (último jefe), "
                .. "acepta la misión de Mason y recién ahí ve por The Questioner; vuelve con la "
                .. "llave y libéralo. No se puede compartir.",
            verified = true,
        },
        {
            id = 96337,
            title = "More Valuable Than Gold",
            level = 48,
            giver = { npc = "Mason Connery", zone = "Prisión de Alcaz" },
            turnIn = { npc = "Posada de Moonbrook", zone = "Westfall", x = 43.4, y = 67.9 },
            prereq = { 96335 },
            chain = { 96335, 96337 },
            objectives = {
                { text = "Ir a la posada de Moonbrook", where = "elsewhere",
                  hint = "Westfall, fuera de la dungeon" },
            },
            summary = "Mason Connery te la da DENTRO de la prisión al liberarlo, pero se completa "
                .. "en la posada de Moonbrook, en Westfall. Recompensa: Caja de documentos. La "
                .. "cadena sigue después con State Secrets.",
            verified = true,
        },

        -- Alianza
        {
            id = 96381,
            title = "A Bit of Wet Work",
            level = 48,
            faction = "Alliance",
            giver = { npc = "Sully McCleary", zone = "Dustwallow Marsh", x = 63.5, y = 42.4 },
            prereq = { 95198 },
            chain = { 95194, 95196, 95198, 96381 },
            chainSteps = {
                [95194] = { npc = "Master Mathias Shaw", zone = "Stormwind", x = 78.4, y = 70.7,
                            note = "Te manda a Theramore" },
                [95196] = { npc = "Sully McCleary", zone = "Dustwallow Marsh", x = 66.3, y = 45.1,
                            note = "En la posada de Theramore" },
                [95198] = { npc = "Sully McCleary", zone = "Dustwallow Marsh", x = 63.5, y = 42.4,
                            note = "The Return of the King?: te espera junto al cementerio de "
                                .. "Theramore. Usa el Kit de disfraz del SI:7 ANTES de entrar a "
                                .. "la torre de magos y habla con el otro guardia para que se "
                                .. "vaya; luego escucha a Jaina sin acercarte demasiado" },
                [96381] = { note = "Entra a la prisión" },
            },
            objectives = {
                { text = "15 Soldados Strashaz", where = "inside" },
                { text = "8 Encantadoras Strashaz", where = "inside" },
                { text = "Cabeza de Ca'zass", where = "inside",
                  hint = "Tidemistress Ca'zass, de frente desde la entrada" },
            },
            summary = "La cadena empieza con Mathias Shaw en Stormwind (78.4, 70.7) y sigue en "
                .. "Theramore. Hazla hasta el final antes de ir a la isla. Los naga salen por "
                .. "toda la prisión, así que se completa mientras avanzas.",
            verified = true,
        },
        {
            id = 95262,
            title = "The Secret Prison",
            level = 48,
            faction = "Alliance",
            giver = { npc = "Sully McCleary", zone = "Dustwallow Marsh", x = 63.5, y = 42.4 },
            turnIn = { item = "Nota perfumada", zone = "Prisión de Alcaz" },
            objectives = {
                { text = "Encontrar la Nota perfumada", where = "inside",
                  hint = "En el suelo junto al cuerpo de Zarla Ober (último jefe)" },
            },
            summary = "Se entrega haciendo clic en la nota que queda junto a Zarla al morir. "
                .. "Sigue con Somber News y Shaw Needs To Know. No se puede compartir.",
            verified = true,
        },
        {
            id = 96772,
            title = "The Dragon's Journal",
            level = 48,
            faction = "Alliance",
            giver = { npc = "Archmage Lan'dalock", zone = "Dalaran", x = 15.4, y = 73.9 },
            objectives = {
                { text = "Diario de Zarla", where = "inside",
                  hint = "Lo suelta Zarla Ober / Blazeroar, en la sala más grande" },
            },
            summary = "Se recoge en Dalaran y no necesita misiones previas. Fácil de llevar si "
                .. "pasas por Dalaran antes de ir a la isla.",
            verified = true,
        },

        -- Horda
        {
            id = 96332,
            title = "A Little Payback",
            level = 53,
            faction = "Horde",
            giver = { npc = "Sergeant Ulka", zone = "Dustwallow Marsh", x = 70.3, y = 19.0, where = "outside" },
            prereq = { 95285 },
            chain = { 95283, 95284, 95285, 96332 },
            chainSteps = {
                [95283] = { npc = "Eitrigg", zone = "Orgrimmar", x = 34.3, y = 39.1,
                            note = "Te habla de los Kor'kron desaparecidos" },
                [95284] = { npc = "Nazeer Bloodpike", zone = "Dustwallow Marsh", x = 35.2, y = 30.7,
                           note = "Sigue la pista de los Kor'kron" },
                [95285] = { npc = "Sergeant Ulka", zone = "Dustwallow Marsh", x = 70.3, y = 19.0,
                           note = "Te lleva hasta el Sargento Ulka en la isla de Alcaz" },
                [96332] = { note = "Entra a la prisión" },
            },
            objectives = {
                { text = "15 Soldados Strashaz", where = "inside" },
                { text = "8 Encantadoras Strashaz", where = "inside" },
                { text = "Cabeza de Ca'zass", where = "inside",
                  hint = "Tidemistress Ca'zass, de frente desde la entrada" },
            },
            summary = "La cadena empieza con Eitrigg en Orgrimmar (34.3, 39.1). Ulka espera en la "
                .. "isla, cerca de la entrada. Los naga salen por toda la prisión.",
            verified = false,
        },
        {
            id = 96334,
            title = "Blood Red Bandanas",
            level = 53,
            faction = "Horde",
            giver = { npc = "Sergeant Ulka", zone = "Dustwallow Marsh", x = 70.3, y = 19.0, where = "outside" },
            turnIn = { npc = "Eitrigg", zone = "Orgrimmar", x = 34.3, y = 39.1 },
            prereq = { 95285 },
            chainSteps = {
                [95285] = { npc = "Sergeant Ulka", zone = "Dustwallow Marsh", x = 70.3, y = 19.0,
                            note = "Right Place, Wrong Time" },
            },
            objectives = {
                { text = "8 Pañuelos rojo sangre", where = "inside",
                  hint = "Los sueltan los guardias humanos de la prisión" },
            },
            summary = "Ulka está en la isla, cerca de la entrada. Se entrega a Eitrigg en Orgrimmar.",
            verified = false,
        },
        {
            id = 95309,
            title = "No Orc Left Behind",
            level = 53,
            faction = "Horde",
            giver = { npc = "Sergeant Ulka", zone = "Dustwallow Marsh", x = 70.3, y = 19.0, where = "outside" },
            chain = { 95309, 95454, 96369, 95483 },
            chainSteps = {
                [95309] = { note = "Encuentra a Commander Folkar dentro de la prisión" },
                [95454] = { note = "Derrota a Zarla y trae la Nota perfumada" },
                [96369] = { item = "Nota perfumada", zone = "Prisión de Alcaz",
                            note = "Bad News for Folkar: llévasela a Folkar" },
                [95483] = { npc = "Commander Folkar", zone = "Prisión de Alcaz",
                            note = "Thrall Needs to Know: avísale a Thrall en Orgrimmar (32.0, 37.8)" },
            },
            objectives = {
                { text = "Encontrar a Commander Folkar", where = "inside",
                  hint = "Encadenado detrás de Katerina the Cleaner, en el pasillo inferior" },
            },
            summary = "Ulka está en la isla, cerca de la entrada. Al encontrar a Folkar te da "
                .. "The Honor of the Kor'kron, que se hace en la misma visita.",
            verified = false,
        },
        {
            id = 95454,
            title = "The Honor of the Kor'kron",
            level = 53,
            faction = "Horde",
            giver = { npc = "Commander Folkar", zone = "Prisión de Alcaz" },
            prereq = { 95309 },
            chain = { 95309, 95454, 96369, 95483 },
            chainSteps = {
                [95309] = { note = "Encuentra a Commander Folkar dentro de la prisión" },
                [95454] = { note = "Derrota a Zarla y trae la Nota perfumada" },
                [96369] = { item = "Nota perfumada", zone = "Prisión de Alcaz",
                            note = "Bad News for Folkar: llévasela a Folkar" },
                [95483] = { npc = "Commander Folkar", zone = "Prisión de Alcaz",
                            note = "Thrall Needs to Know: avísale a Thrall en Orgrimmar (32.0, 37.8)" },
            },
            objectives = {
                { text = "Derrotar a Zarla Ober / Blazeroar", where = "inside",
                  hint = "La sala más grande" },
                { text = "Nota perfumada", where = "inside",
                  hint = "En el suelo junto al cuerpo de Zarla" },
            },
            summary = "Te la da Folkar al encontrarlo. Mata a Zarla, recoge la nota y vuelve con "
                .. "él. La cadena termina con Thrall en Orgrimmar.",
            verified = false,
        },
    },
}
