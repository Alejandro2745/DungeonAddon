-- Bastión de Krol'dok (Krol'dok Stronghold) - Riverglades
-- Dungeon exclusiva de Forever. Fuentes: Warcraft Tavern (kroldok-stronghold-quests y
-- kroldok-stronghold; IDs de forever.warcraftdb.com), Method y warcraft.wiki.gg (la
-- página de la dungeon y la de cada misión).
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Coordenadas de la wiki o Warcraft Tavern. Las de Krom'rosh, Kreza y Tran'gul de
--   Warcraft Tavern salen de una parte de la guía que no se leyó textual.
-- - Riverglades (Claros del Río) es una zona nueva de Forever: mapa 2548.
--
-- Entrada: cueva al oeste de las puertas de la fortaleza, al norte de Sunnyglade. No
-- hay portal frente a la puerta.
-- Jefes en orden: Slavecrusher Grox, Twilight Commander Zarmok, War Handler Ashka,
-- Nar'gurk, Bossman Toof y Overlord Mugg. Raro: Kroog. Tunk (no es jefe) está en la
-- forja, después de Ashka.
local _, ns = ...

ns.RegisterDungeon{
    key = "kroldok",
    name = "Bastión de Krol'dok",
    names = { enUS = "Krol'dok Stronghold" },
    aliases = { "bastion de krol'dok", "bastión de krol'dok", "bastion de kroldok",
                "krol'dok", "kroldok", "krol dok", "krol'dok stronghold" },
    -- Warcraft Tavern dice 40-47; Method y la wiki 40-45.
    minLevel = 40,
    maxLevel = 45,
    -- Warcraft Tavern; la wiki pone la instancia en (39, 39).
    entrance = { npc = "Cueva al oeste de las puertas", zone = "Riverglades", x = 37.5, y = 37.5 },

    quests = {
        -- Alianza
        {
            id = 94982,
            title = "Eye of Mugg",
            level = 45,
            faction = "Alliance",
            giver = { npc = "Demar Brant", zone = "Riverglades", x = 66.6, y = 81.0 },
            prereq = { 94891 },
            chainSteps = {
                [94891] = { npc = "Sergeant Riftan", zone = "Riverglades", x = 30.7, y = 49.1, note = "News to Farholde" },
            },
            objectives = {
                { text = "Ojo de Mugg", where = "inside", hint = "Lo suelta Overlord Mugg, el último jefe" },
            },
            summary = "Demar está en el Bastión de Farholde. Viene después de Bring Me His Head "
                .. "y del aviso News to Farholde.",
            verified = false,
        },
        {
            id = 94984,
            title = "Tome of Twilight",
            level = 44,
            faction = "Alliance",
            giver = { npc = "Ashe Amberhall", zone = "Riverglades", x = 66.6, y = 81.0 },
            prereq = { 94877, 94879, 94881 },
            chainSteps = {
                [94877] = { npc = "Demar Brant", zone = "Riverglades", x = 66.7, y = 81.0, note = "Saving Sunnyglade" },
                [94879] = { npc = "Ashe Amberhall", zone = "Riverglades", x = 66.8, y = 81.1, note = "Scraps of Knowledge" },
                [94881] = { npc = "Ashe Amberhall", zone = "Riverglades", x = 66.8, y = 81.1, note = "Curious Trinkets" },
            },
            objectives = {
                { text = "Tomo del Crepúsculo", where = "inside", hint = "Lo suelta Nar'gurk, el cuarto jefe" },
            },
            summary = "Ashe está en el Bastión de Farholde. Antes: Saving Sunnyglade, Scraps of "
                .. "Knowledge y Curious Trinkets (Warcraft Tavern suma A Small Favor, que según "
                .. "la wiki es solo para magos).",
            verified = false,
        },
        {
            id = 94983,
            title = "Twilight Mementos",
            level = 42,
            faction = "Alliance",
            giver = { npc = "Sergeant Riftan", zone = "Riverglades", x = 29.8, y = 48.7 },
            prereq = { 94890 },
            chainSteps = {
                [94890] = { npc = "Sergeant Riftan", zone = "Riverglades", x = 30.7, y = 49.1, note = "Bring Me His Head" },
            },
            objectives = {
                { text = "8 Brazaletes del Crepúsculo", where = "inside",
                  hint = "Los sueltan los cultistas del Martillo Crepuscular" },
            },
            summary = "Riftan está en Twilight's Shroud. Viene después de Bring Me His Head. "
                .. "Después siguen Lingering Essence (llevarle algo a Ashe Amberhall en "
                .. "Farholde) y Curios of Curiosity.",
            verified = false,
        },
        {
            id = 96771,
            title = "Vengeance of the Highborne",
            level = 45,
            faction = "Alliance",
            giver = { npc = "Ranath Nightstride", zone = "Dalaran", x = 17.9, y = 65.9 },
            objectives = {
                { text = "Matar a Zalfan Moonshadow", where = "inside" },
            },
            summary = "Ranath está en Dalaran (Montañas de Alterac). Las fuentes no dicen en "
                .. "qué parte de la dungeon está Zalfan.",
            verified = false,
        },
        {
            id = 94980,
            title = "Krol'dok Moulding",
            level = 41,
            faction = "Alliance",
            startsFrom = { item = "Molde de Krol'dok", zone = "Bastión de Krol'dok" },
            turnIn = { npc = "Alphonse Dumas", zone = "Riverglades", x = 64.4, y = 82.0 },
            chain = { 94980, 94981 },
            objectives = {
                { text = "Encontrar a alguien en Farholde que sepa del molde", where = "elsewhere",
                  hint = "Alphonse Dumas, Bastión de Farholde" },
            },
            summary = "Tunk suelta el molde en la forja, después de War Handler Ashka. "
                .. "Sigue Key Ingredients, que da una llave para un atajo. No se puede compartir.",
            verified = false,
        },
        {
            id = 94981,
            title = "Key Ingredients",
            level = 41,
            faction = "Alliance",
            giver = { npc = "Alphonse Dumas", zone = "Riverglades", x = 64.4, y = 82.0 },
            prereq = { 94980 },
            chain = { 94980, 94981 },
            objectives = {
                { text = "4 Cueros gruesos", where = "elsewhere", hint = "Desuello o casa de subastas" },
                { text = "12 Barras de hierro", where = "elsewhere", hint = "Minería o casa de subastas" },
            },
            summary = "Recompensa: la Llave compuesta de Krol'dok, que abre un atajo dentro de "
                .. "la dungeon.",
            verified = false,
        },

        -- Horda
        {
            id = 94968,
            title = "Eye of Mugg",
            level = 45,
            faction = "Horde",
            giver = { npc = "Krom'rosh", zone = "Riverglades", x = 59.4, y = 45.6 },
            prereq = { 95278 },
            chainSteps = {
                [95278] = { npc = "Da'grosh", zone = "Riverglades", x = 33.5, y = 37.9, note = "It Is Time, Brother..." },
            },
            objectives = {
                { text = "Ojo de Mugg", where = "inside", hint = "Lo suelta Overlord Mugg, el último jefe" },
            },
            summary = "Krom'rosh está en Rog'mar. Viene después de Bring Me His Head y "
                .. "It Is Time, Brother...",
            verified = false,
        },
        {
            id = 94972,
            title = "Tome of Twilight",
            level = 44,
            faction = "Horde",
            giver = { npc = "Tran'gul", zone = "Riverglades", x = 59.5, y = 44.0 },
            prereq = { 95278 },
            chainSteps = {
                [95278] = { npc = "Da'grosh", zone = "Riverglades", x = 33.5, y = 37.9, note = "It Is Time, Brother..." },
            },
            objectives = {
                { text = "Tomo del Crepúsculo", where = "inside", hint = "Lo suelta Nar'gurk, el cuarto jefe" },
            },
            summary = "Tran'gul está en Rog'mar. Viene después de Bring Me His Head y "
                .. "It Is Time, Brother... Method pide nivel 38.",
            verified = false,
        },
        {
            id = 94975,
            title = "A Token of Vengeance",
            level = 42,
            faction = "Horde",
            giver = { npc = "Da'grosh", zone = "Riverglades", x = 33.5, y = 37.9, where = "outside" },
            prereq = { 94768 },
            chainSteps = {
                [94768] = { npc = "Da'grosh", zone = "Riverglades", x = 33.5, y = 37.9, note = "Bring Me His Head" },
            },
            objectives = {
                { text = "15 Orejas de cultista", where = "inside",
                  hint = "Las sueltan los cultistas del Martillo Crepuscular" },
            },
            summary = "Da'grosh está en las afueras de la dungeon. Viene después de la cadena "
                .. "de Krom'rosh que termina en Bring Me His Head (empieza con The Wayward "
                .. "Warrior).",
            verified = false,
        },
        {
            id = 94973,
            title = "Krol'dok Moulding",
            level = 41,
            faction = "Horde",
            startsFrom = { item = "Molde de Krol'dok", zone = "Bastión de Krol'dok" },
            turnIn = { npc = "Kreza Darkthorn", zone = "Riverglades", x = 59.8, y = 46.0 },
            chain = { 94973, 94974 },
            objectives = {
                { text = "Encontrar a alguien en Rog'mar que sepa del molde", where = "elsewhere",
                  hint = "Kreza Darkthorn, Rog'mar" },
            },
            summary = "Tunk suelta el molde en la forja, después de War Handler Ashka. "
                .. "Sigue Key Ingredients, que da una llave para un atajo. No se puede compartir.",
            verified = false,
        },
        {
            id = 94974,
            title = "Key Ingredients",
            level = 41,
            faction = "Horde",
            giver = { npc = "Kreza Darkthorn", zone = "Riverglades", x = 59.8, y = 46.0 },
            prereq = { 94973 },
            chain = { 94973, 94974 },
            objectives = {
                { text = "4 Cueros gruesos", where = "elsewhere", hint = "Desuello o casa de subastas" },
                { text = "12 Barras de hierro", where = "elsewhere", hint = "Minería o casa de subastas" },
            },
            summary = "Recompensa: la Llave compuesta de Krol'dok, que abre un atajo dentro de "
                .. "la dungeon.",
            verified = false,
        },
    },
}
