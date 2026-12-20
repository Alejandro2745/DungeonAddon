-- La Ciudad Anegada (The Drowned City) - Vega de Tuercespina, bajo el mar
-- Dungeon exclusiva de Forever. Fuentes: Warcraft Tavern (the-drowned-city-quests y
-- the-drowned-city; IDs de forever.warcraftdb.com), Method (IDs iguales) y
-- warcraft.wiki.gg (Drowned_City, nivel de cada misión).
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Coordenadas de Warcraft Tavern.
-- - No se agregó Enemies in the Water (95773): se hace en Tuercespina, no en la dungeon.
--
-- Entrada: cueva submarina (Sunken Hollow) al oeste del Arrecife Vil, al sur de la
-- Isla Embrujada y al oeste del Campamento Grom'gol. Hay que nadar.
-- Jefes en orden (wiki y Method): Zul'Alai, Var'Taka, Elemental primigenio, Captain
-- Dreadrise, Deathless Marrow y Min'loth la Serpiente. Raros: Umbra, Gill y Braxton.
-- Tablillas de Take Two With Water / The Drowned City: 1) pasando el primer jefe,
-- junto a una gran calavera troll; 2) detrás de Var'Taka; 3) en la zona de Captain
-- Dreadrise, dentro de la boca de una serpiente; 4) detrás de Min'loth.
local _, ns = ...

local TABLETS_HINT = "1) Pasando el primer jefe, junto a la calavera troll gigante; "
    .. "2) detrás de Var'Taka; 3) en la boca de una serpiente, zona de Captain Dreadrise; "
    .. "4) detrás de Min'loth"

ns.RegisterDungeon{
    key = "anegada",
    name = "La Ciudad Anegada",
    names = { enUS = "The Drowned City" },
    aliases = { "ciudad anegada", "anegada", "drowned city", "the drowned city", "drowned" },
    -- Warcraft Tavern y la wiki dicen 35-42; Method 35-40.
    minLevel = 35,
    maxLevel = 42,
    entrance = { npc = "Cueva submarina (Sunken Hollow)", zone = "Stranglethorn Vale", x = 21.4, y = 27.9 },

    quests = {
        -- General (ambas facciones, Bahía del Botín)
        {
            id = 95789,
            title = "Shady Saltseers",
            level = 40,
            giver = { npc = "Krazek", zone = "Stranglethorn Vale", x = 27.0, y = 77.2 },
            objectives = {
                { text = "10 Artefactos imbuidos de vudú", where = "inside",
                  hint = "Los sueltan los piratas Saltseer, en la parte más al norte; caen poco" },
            },
            summary = "Krazek está en Bahía del Botín. Diaria.",
            verified = false,
        },
        {
            id = 95791,
            title = "The Saltseer Captain",
            level = 40,
            giver = { npc = "Krazek", zone = "Stranglethorn Vale", x = 27.0, y = 77.2 },
            objectives = {
                { text = "Matar 3 Saltseer Coroners", where = "inside" },
                { text = "Matar a Captain Dreadrise", where = "inside", hint = "Jefe de los piratas" },
            },
            summary = "Krazek está en Bahía del Botín. Diaria.",
            verified = false,
        },

        -- Alianza
        {
            id = 95788,
            title = "Magics of the Drowned City",
            level = 40,
            faction = "Alliance",
            giver = { npc = "Loremaster Dibbs", zone = "Hillsbrad Foothills", x = 50.5, y = 57.1 },
            prereq = { 95786 },
            chain = { 203, 204, 205, 95786, 95788 },
            chainSteps = {
                [203] = { npc = "Sergeant Yohwa", zone = "Stranglethorn Vale", x = 38.0, y = 3.2,
                          note = "The Second Rebellion, en el Campamento Rebelde" },
                [204] = { npc = "Sergeant Yohwa", zone = "Stranglethorn Vale", x = 38.0, y = 3.2,
                          note = "Bad Medicine; se puede hacer junto con la anterior" },
                [205] = { npc = "Brother Nimetz", zone = "Stranglethorn Vale", x = 37.9, y = 3.5,
                          note = "Troll Witchery; se abre al terminar las dos anteriores" },
                [95786] = { npc = "Brother Nimetz", zone = "Stranglethorn Vale", x = 37.9, y = 3.5,
                            note = "An Acquaintance in Southshore: te manda con Dibbs" },
            },
            objectives = {
                { text = "5 Fetiches de I'lalai", where = "inside", hint = "Los sueltan los trolls" },
            },
            summary = "Dibbs está en Costasur. Diaria. Después sigue The Web of Magic, que se "
                .. "entrega a Abra Cadabra en Dalaran (12.2, 70.3).",
            verified = false,
        },
        {
            id = 95787,
            title = "Take Two With Water",
            level = 40,
            faction = "Alliance",
            giver = { npc = "Loremaster Dibbs", zone = "Hillsbrad Foothills", x = 50.5, y = 57.1 },
            prereq = { 205 },
            chainSteps = {
                [205] = { npc = "Brother Nimetz", zone = "Stranglethorn Vale", x = 37.8, y = 3.6, note = "Troll Witchery" },
            },
            objectives = {
                { text = "Calcar las 4 tablillas", where = "inside", hint = TABLETS_HINT },
            },
            summary = "Dibbs está en Costasur. Pide la misma cadena del Campamento Rebelde que "
                .. "Magics of the Drowned City. Diaria. Después sigue Findings for the "
                .. "Explorer's League, para el Historiador Karnik en Ironforge (77.1, 11.8).",
            verified = false,
        },
        {
            id = 97130,
            title = "Ancient Gurubashi Secrets",
            level = 40,
            faction = "Alliance",
            giver = { npc = "Archmage Timear", zone = "Dalaran", x = 15.4, y = 73.9 },
            objectives = {
                { text = "Ídolo gurubashi antiguo", where = "inside",
                  hint = "Lo suelta Deathless Marrow (según Warcraft Tavern)" },
            },
            summary = "Timear está en Dalaran (Montañas de Alterac). Diaria.",
            verified = false,
        },

        -- Horda
        {
            id = 95775,
            title = "The Drowned City",
            level = 40,
            faction = "Horde",
            giver = { npc = "Kin'weelay", zone = "Stranglethorn Vale", x = 32.2, y = 27.7 },
            objectives = {
                { text = "Calcar las 4 tablillas", where = "inside", hint = TABLETS_HINT },
            },
            summary = "Kin'weelay está en el Campamento Grom'gol. Viene después de The Vile Reef "
                .. "y otras misiones (Locating the Lost City, The Gurubashi Legends of Old); "
                .. "el orden exacto no está claro. Diaria. Después sigue A Tale Spun Around "
                .. "the Fire, para Master Gadrin en Sen'jin (Durotar).",
            verified = false,
        },
        {
            id = 95776,
            title = "The Only Good Brinescale...",
            level = 38,
            faction = "Horde",
            giver = { npc = "Commander Aggro'gosh", zone = "Stranglethorn Vale", x = 32.2, y = 29.0 },
            prereq = { 95773 },
            chainSteps = {
                [95773] = { npc = "Commander Aggro'gosh", zone = "Stranglethorn Vale", x = 32.2, y = 28.9, note = "Enemies in the Water" },
            },
            objectives = {
                { text = "Matar a Var'Taka", where = "inside", hint = "El segundo jefe" },
            },
            summary = "Aggro'gosh está en el Campamento Grom'gol. Antes hay que hacer Enemies in "
                .. "the Water, también de él (después de The Vile Reef). Diaria.",
            verified = false,
        },
        {
            id = 96774,
            title = "Ancient Gurubashi Idol",
            level = 40,
            faction = "Horde",
            giver = { npc = "Mazu'kon", zone = "Mulgore", x = 32.5, y = 20.6 },
            objectives = {
                { text = "Ídolo gurubashi antiguo", where = "inside",
                  hint = "Lo suelta Deathless Marrow (según Warcraft Tavern)" },
            },
            summary = "Mazu'kon está en la Meseta Vigía del Cielo (Mulgore). Warcraft Tavern "
                .. "pide nivel 30 y Method 28. Diaria.",
            verified = false,
        },
    },
}
