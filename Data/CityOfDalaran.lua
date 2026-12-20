-- Ciudad de Dalaran (City of Dalaran) - Montañas de Alterac, junto al Bosque de Argénteos
-- Dungeon exclusiva de Forever. Fuentes: Warcraft Tavern (city-of-dalaran-quests y
-- city-of-dalaran), Method y warcraft.wiki.gg (página de la dungeon y de cada misión).
-- Los IDs coinciden en las tres.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Coordenadas de la wiki o Warcraft Tavern (difieren en décimas);
--   en Andromath se usa la de Warcraft Tavern, igual a la de QuestieDB.
-- - Entrada: Warcraft Tavern da (69.3, 45.6) en el Bosque de Argénteos; la wiki da
--   (8, 61) en las Montañas de Alterac. Es el mismo lugar visto en dos mapas.
-- - Las misiones que solo llevan algo a otro NPC después (Shrewd Negotiations, Friend
--   of the Kirin Tor) van como nota.
--
-- Jefes (ruta de Warcraft Tavern): Atrexis the Grave Knight (en las cloacas), Lyn the
-- Ignored (secreta), Mana Devourer (Bastión Violeta), Arcane Anomaly, Fel Ancient
-- (Plaza Runeweaver, con escudo), Arcanic Enigma, Unstable Sentinel y Shade of the
-- Archmage (Cámara Violeta, por el portal de Modera).
local _, ns = ...

local IN = "Ciudad de Dalaran"

ns.RegisterDungeon{
    key = "dala",
    name = "Ciudad de Dalaran",
    names = { enUS = "City of Dalaran" },
    aliases = { "ciudad de dalaran", "dalaran", "city of dalaran" },
    -- Warcraft Tavern y Method: 28-35; la wiki: 28-34.
    minLevel = 28,
    maxLevel = 35,
    entrance = { npc = "Reja de las cloacas, muro oeste", zone = "Silverpine Forest", x = 69.3, y = 45.6,
                 note = "Se entra por una reja de las cloacas en el muro oeste de Dalaran. Hace "
                     .. "falta la Llave de las cloacas de Dalaran: la Imagen de la Archimaga "
                     .. "Modera, junto a la entrada, la da con Heart of Disruption (antes hay que "
                     .. "hacer la sintonización: Horda con Magus Wordeen en Molino Tarren, "
                     .. "Alianza con el Emisario Jacques en Costasur). Jefe secreto: Lyn the "
                     .. "Ignored se invoca con el Tomo de Dalaran (el Tomo negro de la mesa de "
                     .. "Arugal, en Colmillo Oscuro, usado en el ayuntamiento de Ambermill)." },

    quests = {
        -- Alianza
        {
            id = 92458,
            title = "Heart of Disruption",
            level = 33,
            faction = "Alliance",
            giver = { npc = "Image of Archmage Modera", zone = "Silverpine Forest", x = 68.6, y = 45.1, where = "outside" },
            prereq = { 92432 },
            chain = { 92432, 92458 },
            chainSteps = {
                [92432] = { npc = "Emissary Jacques", zone = "Hillsbrad Foothills", x = 48.3, y = 60.1,
                            note = "An Alarming Request: en el ayuntamiento de Costasur; ve con Modera" },
            },
            objectives = {
                { text = "Mota arcana", where = "inside", hint = "La suelta Shade of the Archmage, el último jefe" },
            },
            summary = "Modera está junto a la entrada, en el lado del Bosque de Argénteos "
                .. "(68.6, 45.2). Recompensa: la Llave de las cloacas y un objeto. Después "
                .. "sigue Friend of the Kirin Tor (hablar con la Archimaga Celindra en el "
                .. "Bastión Violeta).",
            verified = false,
        },
        {
            id = 92457,
            title = "Starving Arcane",
            level = 33,
            faction = "Alliance",
            giver = { npc = "Image of Archmage Modera", zone = "Silverpine Forest", x = 68.6, y = 45.1, where = "outside" },
            prereq = { 92432 },
            chainSteps = {
                [92432] = { npc = "Emissary Jacques", zone = "Hillsbrad Foothills", x = 48.3, y = 60.0, note = "An Alarming Request" },
            },
            objectives = {
                { text = "8 Seeking Remnant", where = "inside", hint = "En las calles de la ciudad" },
                { text = "8 Saturated Remnant", where = "inside", hint = "En las calles de la ciudad" },
                { text = "8 Mana Echo", where = "inside", hint = "En las calles de la ciudad" },
            },
            summary = "Modera está junto a la entrada. Warcraft Tavern avisa que no siempre "
                .. "alcanzan en una sola pasada.",
            verified = false,
        },
        {
            id = 92489,
            title = "Power Overwhelming",
            level = 33,
            faction = "Alliance",
            giver = { npc = "High Sorcerer Andromath", zone = "Stormwind", x = 48.9, y = 87.7 },
            objectives = {
                { text = "Matar a Arcanic Enigma", where = "inside", hint = "Sexto jefe, en el Sendero de la Renovación" },
            },
            summary = "Andromath está arriba del Sanctum del Mago (Barrio de los Magos). La "
                .. "wiki lo pone en (37.6, 81.6).",
            verified = false,
        },
        {
            id = 92456,
            title = "A Green Sample",
            level = 33,
            faction = "Alliance",
            giver = { npc = "Shylamiir", zone = "Stormwind", x = 31.4, y = 63.0 },
            objectives = {
                { text = "Flor infundida de vil", where = "inside",
                  hint = "La planta vil de la Plaza Runeweaver (Fel Ancient); un mago de la zona baja el escudo" },
            },
            summary = "Shylamiir está en el Parque de Stormwind. Quién baja el escudo: Fansy "
                .. "Goodbringer según Warcraft Tavern, Grindle Firespark según Method.",
            verified = false,
        },

        -- Horda
        {
            id = 96984,
            title = "Heart of Disruption",
            level = 33,
            faction = "Horde",
            giver = { npc = "Image of Archmage Modera", zone = "Silverpine Forest", x = 68.6, y = 45.1, where = "outside" },
            turnIn = { npc = "Magus Wordeen Voidglare", zone = "Hillsbrad Foothills", x = 61.6, y = 20.8 },
            prereq = { 92434 },
            chain = { 544, 93680, 545, 92434, 96984 },
            chainSteps = {
                [544] = { npc = "Magus Wordeen Voidglare", zone = "Hillsbrad Foothills", x = 61.6, y = 20.8,
                          note = "Prison Break In: 4 piedras de sangre de Dermot, Ricter, Alina y Kegan, en el Campo de Internamiento de Lordamere" },
                [93680] = { npc = "Magus Wordeen Voidglare", zone = "Hillsbrad Foothills", x = 61.6, y = 20.8,
                            note = "Key to the City: la Llave mugrienta, en un baúl del primer piso de la casa de Kegan (cuidado con Warden Belamoore)" },
                [545] = { npc = "Magus Wordeen Voidglare", zone = "Hillsbrad Foothills", x = 61.6, y = 20.8,
                          note = "Dalaran Patrols: 6 Dalaran Summoner y 8 Esclavos elementales en las ruinas de Dalaran" },
                [92434] = { npc = "Magus Wordeen Voidglare", zone = "Hillsbrad Foothills", x = 61.6, y = 20.8,
                            note = "Blood in the Streets: busca la entrada por el lago Lordamere y habla con Modera" },
            },
            objectives = {
                { text = "Mota arcana", where = "inside", hint = "La suelta Shade of the Archmage, el último jefe" },
            },
            summary = "Modera está junto a la entrada (68.6, 45.2, Bosque de Argénteos) y te da "
                .. "la Llave de las cloacas. Al entregarla, los guardias de la ciudad dejan de "
                .. "atacar a la Horda. Después sigue Shrewd Negotiations (hablar con la "
                .. "Archimaga Celindra en el Bastión Violeta).",
            verified = false,
        },
        {
            id = 96986,
            title = "The Grave Knight",
            level = 33,
            faction = "Horde",
            giver = { npc = "Melisara", zone = "Hillsbrad Foothills", x = 62.6, y = 20.6 },
            objectives = {
                { text = "Matar a Atrexis the Grave Knight", where = "inside",
                  hint = "Primer jefe, en un círculo de invocación de las cloacas" },
            },
            summary = "Melisara está en Molino Tarren.",
            verified = false,
        },
        {
            id = 96988,
            title = "Source of Power",
            level = 33,
            faction = "Horde",
            giver = { npc = "Doctor Martin Felben", zone = "Undercity", x = 46.6, y = 74.4 },
            objectives = {
                { text = "6 Núcleos de centinela agrietados", where = "inside",
                  hint = "Los sueltan los Fragmented Sentry de las calles; algunos núcleos ya están rotos y basta con tocarlos" },
            },
            summary = "Felben está en el Apothecarium de Entrañas.",
            verified = false,
        },
        {
            id = 96987,
            title = "Opportunistic Education",
            level = 33,
            faction = "Horde",
            giver = { npc = "Rexxie Copperclutch", zone = IN },
            objectives = {
                { text = "La fundación de Dalaran", where = "inside",
                  hint = "En una estantería al fondo del Atrio de la Fortuna (pasando el Enclave de Plata, con Tomos furiosos)" },
            },
            summary = "Rexxie está adentro: al entrar, a la derecha. Se entrega al salir.",
            verified = false,
        },
    },
}
