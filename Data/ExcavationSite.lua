-- Sitio de Excavación: Los Humedales (Excavation Site: Wetlands)
-- Dungeon exclusiva de Forever. Fuentes: Warcraft Tavern
-- (excavation-site-wetlands-quests), Method (excavation-site-wetlands) y
-- warcraft.wiki.gg (página de la dungeon y de cada misión). Los IDs coinciden en las
-- tres.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Coordenadas de la wiki o de Warcraft Tavern (difieren en décimas).
-- - Se cargan las misiones que se toman o se hacen dentro. Las que solo llevan algo a
--   otro NPC después (Prehistoric Prism, Earthen Echo) van como nota.
--
-- Entrada: se sube por la Excavación de Whelgar; la piedra de encuentro está al pie
-- de la montaña, cerca de Dun Algaz.
-- Jefes en orden: Saltspine, Shadetooth (zona de raptores), Highland Horror (solo
-- para la misión de Alianza) y Relic Guardian (se activa con un panel titán a su lado).
-- Después de Shadetooth está el campamento Dragonmaw con la tienda de Daewyn.
local _, ns = ...

local RAPTORS = "Raptores Thicket (Hunter, Lurker, Matriarch) en la zona de Shadetooth"

ns.RegisterDungeon{
    key = "excav",
    name = "Sitio de Excavación: Los Humedales",
    names = { enUS = "Excavation Site: Wetlands" },
    aliases = { "sitio de excavacion", "sitio de excavación", "excavacion", "excavación",
                "excavation site", "excavation" },
    -- Warcraft Tavern y Method: 26-33; la wiki: 26-32.
    minLevel = 26,
    maxLevel = 33,
    entrance = { npc = "Sobre la Excavación de Whelgar", zone = "Wetlands", x = 53.4, y = 65.3,
                 note = "Sube por la Excavación de Whelgar, en el centro de Los Humedales. "
                     .. "La piedra de encuentro está al pie de la montaña, cerca de Dun Algaz. "
                     .. "Coordenadas de la entrada según warcraft.wiki.gg." },

    quests = {
        -- Alianza
        {
            id = 95772,
            title = "Songblade Search",
            level = 31,
            faction = "Alliance",
            giver = { npc = "Dorin Songblade", zone = "Redridge", x = 25.6, y = 46.6 },
            chain = { 95772, 95795 },
            objectives = {
                { text = "Encontrar el cuerpo de Daewyn", where = "inside",
                  hint = "En una tienda del campamento Dragonmaw, después de Shadetooth" },
            },
            summary = "Dorin es el armero de Lakeshire. Al encontrar a Daewyn sale Fallen in "
                .. "the Fen.",
            verified = false,
        },
        {
            id = 95795,
            title = "Fallen in the Fen",
            level = 31,
            faction = "Alliance",
            giver = { npc = "Daewyn Songblade", zone = "Sitio de Excavación: Los Humedales" },
            turnIn = { npc = "Dorin Songblade", zone = "Redridge", x = 25.6, y = 46.6 },
            prereq = { 95772 },
            chain = { 95772, 95795 },
            objectives = {
                { text = "Volver con Dorin Songblade", where = "elsewhere", hint = "Lakeshire" },
            },
            summary = "Sale de la tienda de Daewyn, adentro.",
            verified = false,
        },
        {
            id = 95647,
            title = "Lost in the Thicket Things",
            level = 31,
            faction = "Alliance",
            giver = { npc = "Caitlin Grassman", zone = "Wetlands", x = 11.8, y = 58.8 },
            turnIn = { npc = "Ardin Grassman", zone = "Sitio de Excavación: Los Humedales" },
            chain = { 95737, 95647, 95809 },
            chainSteps = {
                [95737] = { npc = "Llana", zone = "Ashenvale", x = 35.0, y = 48.4,
                            note = "Seeking Caitlin (opcional): la vendedora de Astranaar te manda con Caitlin" },
            },
            objectives = {
                { text = "Encontrar a Ardin Grassman", where = "inside",
                  hint = "Sobre una estructura de madera cerca de la sala del Relic Guardian" },
            },
            summary = "Caitlin está en su casa de Puerto de Menethil. Ardin da Heartwoven.",
            verified = false,
        },
        {
            id = 95809,
            title = "Heartwoven",
            level = 31,
            faction = "Alliance",
            giver = { npc = "Ardin Grassman", zone = "Sitio de Excavación: Los Humedales" },
            turnIn = { npc = "Caitlin Grassman", zone = "Wetlands", x = 11.8, y = 58.6 },
            prereq = { 95647 },
            chain = { 95737, 95647, 95809 },
            chainSteps = {
                [95737] = { npc = "Llana", zone = "Ashenvale", x = 35.0, y = 48.5, note = "Seeking Caitlin" },
            },
            objectives = {
                { text = "Llevar el Corazón de juncos a Caitlin", where = "elsewhere",
                  hint = "Puerto de Menethil" },
            },
            summary = "Ardin está cerca de la sala del último jefe.",
            verified = false,
        },
        {
            id = 98815,
            title = "Highland Hides",
            level = 28,
            faction = "Alliance",
            giver = { npc = "James Halloran", zone = "Wetlands", x = 8.6, y = 55.6 },
            prereq = { 484 },
            chainSteps = {
                [484] = { npc = "James Halloran", zone = "Wetlands", x = 8.6, y = 55.7, note = "Young Crocolisk Skins" },
            },
            objectives = {
                { text = "4 Pieles de raptor de la espesura", where = "inside", hint = RAPTORS },
            },
            summary = "James está en Puerto de Menethil. Antes: Young Crocolisk Skins, también "
                .. "de él. Warcraft Tavern avisa que estaba con errores en la beta.",
            verified = false,
        },
        {
            id = 95646,
            title = "Horrors in the Highland",
            level = 31,
            faction = "Alliance",
            giver = { npc = "Rethiel the Greenwarden", zone = "Wetlands", x = 56.3, y = 40.3 },
            chain = { 276, 277, 275, 95646 },
            chainSteps = {
                [276] = { npc = "Rethiel the Greenwarden", zone = "Wetlands", x = 56.4, y = 40.4,
                           note = "Tramping Paws: 15 Mosshide Gnoll y 10 Mosshide Mongrel, al sur, cerca del río" },
                [277] = { npc = "Rethiel the Greenwarden", zone = "Wetlands", x = 56.4, y = 40.4,
                           note = "Fire Taboo: 9 Pedernales toscos de los gnolls Mosshide (caen poco)" },
                [275] = { npc = "Rethiel the Greenwarden", zone = "Wetlands", x = 56.4, y = 40.4,
                           note = "Blisters on the Land: 12 Fen Creeper (en sigilo) por ríos y charcas" },
            },
            objectives = {
                { text = "Raíz horrible", where = "inside",
                  hint = "La suelta Highland Horror, el tercer jefe (solo aparece para esta misión)" },
            },
            summary = "Rethiel es un elemental de musgo en el centro de Los Humedales. Method "
                .. "dice que la cadena empieza con The Greenwarden (463).",
            verified = false,
        },
        {
            id = 95810,
            title = "Lost Relic Carry",
            level = 31,
            faction = "Alliance",
            startsFrom = { item = "Reliquia titánica", zone = "Sitio de Excavación: Los Humedales" },
            turnIn = { npc = "Prospector Whelgar", zone = "Wetlands", x = 38.8, y = 52.2 },
            objectives = {
                { text = "Llevar la reliquia a Prospector Whelgar", where = "elsewhere",
                  hint = "Excavación de Whelgar" },
            },
            summary = "El Relic Guardian suelta la reliquia. Sigue Prehistoric Prism: llevarla "
                .. "a High Explorer Magellas, Salón de los Exploradores de Ironforge (69.6, 18.6).",
            verified = false,
        },

        -- Horda
        {
            id = 95697,
            title = "Changing Tastes",
            level = 31,
            faction = "Horde",
            giver = { npc = "Borstan", zone = "Orgrimmar", x = 57.4, y = 53.4 },
            objectives = {
                { text = "4 Carnes de raptor de la espesura", where = "inside", hint = RAPTORS },
            },
            summary = "Borstan está en el segundo piso del edificio de Zamja (La Calle Mayor). "
                .. "Recompensa: la receta de Raptor doblemente especiado.",
            verified = false,
        },
        {
            id = 95682,
            title = "Open the Maw",
            level = 31,
            faction = "Horde",
            giver = { npc = "Deathstalker Agent", zone = "Wetlands", x = 51.4, y = 59.2 },
            prereq = { 95663 },
            chain = { 95663, 95682 },
            chainSteps = {
                [95663] = { npc = "Zaruk", zone = "Arathi Highlands", x = 74.4, y = 35.6,
                            note = "Dragonmaw Rumors: en Hammerfall; te manda con el agente en Los Humedales" },
            },
            objectives = {
                { text = "Matar 2 Dragonmaw Saboteur", where = "inside" },
                { text = "Matar 4 Dragonmaw Warder", where = "inside" },
                { text = "Despacho Dragonmaw", where = "inside", hint = "Lo suelta un Dragonmaw Thaumaturgist" },
            },
            summary = "El agente está en las colinas sobre el campamento Dragonmaw.",
            verified = false,
        },
        {
            id = 95664,
            title = "Elder Knowledge",
            level = 31,
            faction = "Horde",
            startsFrom = { item = "Reliquia titánica", zone = "Sitio de Excavación: Los Humedales" },
            turnIn = { npc = "Bashana Runetotem", zone = "Thunder Bluff", x = 70.8, y = 33.8 },
            objectives = {
                { text = "Llevar la reliquia a la Elevación de los Ancianos", where = "elsewhere",
                  hint = "Bashana Runetotem, Cima del Trueno" },
            },
            summary = "El Relic Guardian suelta la reliquia. Sigue Earthen Echo: llevarla a Muln "
                .. "Earthfury en la Meseta Vigía del Cielo, Mulgore (33.4, 22.4).",
            verified = false,
        },
    },
}
