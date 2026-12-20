-- Cumbre de Roca Negra inferior (Lower Blackrock Spire) - Montaña Roca Negra
-- Fuentes: Warcraft Tavern (lower-blackrock-spire-quests y lower-blackrock-spire),
-- comprobada con Wowhead Forever (todos los IDs existen) y warcraft.wiki.gg. Method da 404.
-- - Warcraft Tavern dice que la guía está basada en Classic porque la dungeon no se
--   podía jugar en la beta de Forever.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Bijou's Belongings de la Alianza es 5001 (Wowhead y wiki); Warcraft Tavern daba 4982,
--   que es la de la Horda.
-- - Parte de la guía (desde Warlord's Command, y lo de Urok y Vaelan) salió de un resumen.
-- - Sin coordenadas. No se agregó Hot Fiery Death (herrería) ni el conjunto 0.5.
--
-- Jefes: Highlord Omokk, Shadow Hunter Vosh'gajin, War Master Voone, Mor Grayhoof
-- (invocado, conjunto 0.5), Mother Smolderweb, Urok Doomhowl (invocado), Quartermaster
-- Zigris, Halycon (al morir sale Gizrul the Slavener) y Overlord Wyrmthalak; más varios
-- raros (Spirestone, Bannok Grimaxe, Crystal Fang, Ghok Bashguud, Burning Felguard).
local _, ns = ...

local IN = "Cumbre de Roca Negra inferior"

ns.RegisterDungeon{
    key = "lbrs",
    name = "Cumbre de Roca Negra inferior",
    names = { enUS = "Lower Blackrock Spire" },
    aliases = { "cumbre de roca negra inferior", "cumbre inferior", "lower blackrock spire", "lbrs" },
    minLevel = 55,
    maxLevel = 60,
    -- Entrada general a la Montaña Roca Negra (dato del usuario).
    entrance = { npc = "Montaña Roca Negra", zone = "Searing Gorge", x = 34.6, y = 85.9,
                 note = "Dentro de la Montaña Roca Negra hay dos caminos al portal: la puerta junto "
                     .. "a la piedra de encuentro, subiendo entre élites, o subir la gran cadena, "
                     .. "seguir el muro hasta el balcón del gnomo Bodley y saltar: caes frente al "
                     .. "portal. Arriba a la izquierda de la entrada está la Cumbre superior, que "
                     .. "se abre con el Sello de Ascensión." },

    quests = {
        -- General (ambas facciones)
        {
            id = 4742,
            title = "Seal of Ascension",
            level = 60,
            giver = { npc = "Vaelan", zone = IN },
            objectives = {
                { text = "Gema de Smolderthorn", where = "inside", hint = "Rara vez la suelta War Master Voone" },
                { text = "Gema de Spirestone", where = "inside", hint = "Rara vez la suelta Highlord Omokk" },
                { text = "Gema de Bloodaxe", where = "inside", hint = "Rara vez la suelta Overlord Wyrmthalak" },
                { text = "Sello de Ascensión sin adornar", where = "inside", hint = "Lo sueltan los enemigos de la dungeon" },
            },
            summary = "Vaelan está adentro, al entrar a la Ciudad Hordemar. Sigue la segunda "
                .. "parte en el Pantano del Wyrm (Marjal Revolcafango): derrota a Emberstrife "
                .. "y forja el sello, que abre la Cumbre superior. La wiki pide nivel 57; "
                .. "Warcraft Tavern, 55.",
            verified = false,
        },
        {
            id = 4788,
            title = "The Final Tablets",
            level = 58,
            giver = { npc = "Prospector Ironboot", zone = "Tanaris", x = 66.9, y = 24.0 },
            prereq = { 5065 },
            chain = { 5065, 4788 },
            chainSteps = {
                [5065] = { npc = "Prospector Ironboot", zone = "Tanaris", x = 66.9, y = 24.0,
                           note = "The Lost Tablets of Mosh'aru: tercera y cuarta tablilla, en las Tierras de la Peste del Este" },
            },
            objectives = {
                { text = "Quinta tablilla de Mosh'aru", where = "inside", hint = "Una en la sala de War Master Voone" },
                { text = "Sexta tablilla de Mosh'aru", where = "inside", hint = "La otra detrás de Shadow Hunter Vosh'gajin" },
            },
            summary = "Ironboot está en Puerto Bonvapor. Viene de la cadena de Mosh'aru "
                .. "(Zul'Farrak y El Templo Sumergido).",
            verified = false,
        },
        {
            id = 4729,
            title = "Kibler's Exotic Pets",
            level = 59,
            giver = { npc = "Kibler", zone = "Burning Steppes", x = 65.9, y = 21.9 },
            objectives = {
                { text = "Cachorro de huargo enjaulado", where = "inside",
                  hint = "Usa la jaula vacía en un Bloodaxe Worg Pup" },
            },
            summary = "Kibler está en la Cresta de la Llama. Recompensa: mascota huargo.",
            verified = false,
        },
        {
            id = 4862,
            title = "En-Ay-Es-Tee-Why",
            level = 59,
            giver = { npc = "Kibler", zone = "Burning Steppes", x = 65.9, y = 21.9 },
            objectives = {
                { text = "15 Huevos de araña de la Cumbre", where = "inside", hint = "En los sacos junto a las arañas" },
            },
            summary = "Kibler está en la Cresta de la Llama. Recompensa: mascota araña. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 4866,
            title = "Mother's Milk",
            level = 60,
            giver = { npc = "Ragged John", zone = "Burning Steppes", x = 65.0, y = 23.8 },
            objectives = {
                { text = "Ser \"ordeñado\"", where = "inside",
                  hint = "Deja que Mother Smolderweb te envenene y vuelve con Ragged John" },
            },
            summary = "Ragged John está en la Cresta de la Llama.",
            verified = false,
        },
        {
            id = 4867,
            title = "Urok Doomhowl",
            level = 60,
            giver = { npc = "Warosh", zone = IN },
            objectives = {
                { text = "Mojo de Warosh", where = "inside",
                  hint = "Invoca a Urok Doomhowl en el montón de tributos con la cabeza de Omokk y la pica tosca" },
            },
            summary = "Warosh deambula dentro de la dungeon.",
            verified = false,
        },

        -- Alianza
        {
            id = 4701,
            title = "Put Her Down",
            level = 59,
            faction = "Alliance",
            giver = { npc = "Helendis Riverhorn", zone = "Burning Steppes", x = 85.8, y = 69.0 },
            objectives = {
                { text = "Matar a Halycon", where = "inside", hint = "Al morir sale Gizrul; corre al fondo de la sala para evitarlo" },
            },
            summary = "Helendis está en la Vigilia de Morgan.",
            verified = false,
        },
        {
            id = 5001,
            title = "Bijou's Belongings",
            level = 59,
            faction = "Alliance",
            giver = { npc = "Bijou", zone = IN },
            chain = { 5001, 5002, 5081 },
            chainSteps = {
                [5002] = { npc = "Bijou", zone = IN, note = "Message to Maxwell: lleva el informe de Bijou a la Vigilia de Morgan" },
            },
            objectives = {
                { text = "Pertenencias de Bijou", where = "inside",
                  hint = "Un cofre; cambia de lugar (cerca de Voone, en grietas de roca o en una esquina de la Ciudad Hordemar)" },
            },
            summary = "Bijou está en un saliente sobre la Ciudad Hordemar. Sigue Message to "
                .. "Maxwell (llevar su informe a la Vigilia de Morgan).",
            verified = false,
        },
        {
            id = 5081,
            title = "Maxwell's Mission",
            level = 60,
            faction = "Alliance",
            giver = { npc = "Marshal Maxwell", zone = "Burning Steppes", x = 84.7, y = 69.0 },
            prereq = { 5002 },
            chain = { 5001, 5002, 5081 },
            chainSteps = {
                [5002] = { npc = "Bijou", zone = IN, note = "Message to Maxwell: lleva el informe de Bijou a la Vigilia de Morgan" },
            },
            objectives = {
                { text = "Matar a War Master Voone", where = "inside" },
                { text = "Matar a Highlord Omokk", where = "inside" },
                { text = "Matar a Overlord Wyrmthalak", where = "inside", hint = "El último jefe" },
            },
            summary = "Maxwell está en la Vigilia de Morgan.",
            verified = false,
        },
        {
            id = 5089,
            title = "General Drakkisath's Command",
            level = 60,
            faction = "Alliance",
            startsFrom = { item = "Orden del General Drakkisath", zone = IN },
            turnIn = { npc = "Marshal Maxwell", zone = "Burning Steppes", x = 84.7, y = 69.0 },
            objectives = {
                { text = "Llevar la orden a Maxwell", where = "elsewhere", hint = "Vigilia de Morgan" },
            },
            summary = "La orden la suelta Overlord Wyrmthalak. Sigue General Drakkisath's "
                .. "Demise, en la Cumbre superior.",
            verified = false,
        },

        -- Horda
        {
            id = 4903,
            title = "Warlord's Command",
            level = 60,
            faction = "Horde",
            giver = { npc = "Warlord Goretooth", zone = "Badlands", x = 5.8, y = 47.5 },
            objectives = {
                { text = "Matar a Highlord Omokk", where = "inside" },
                { text = "Matar a War Master Voone", where = "inside" },
                { text = "Matar a Overlord Wyrmthalak", where = "inside", hint = "El último jefe" },
                { text = "Documentos importantes de Roca Negra", where = "inside" },
            },
            summary = "Goretooth está en Kargath. Sigue Eitrigg's Wisdom (camino a la "
                .. "sintonización de Onyxia).",
            verified = false,
        },
        {
            id = 4982,
            title = "Bijou's Belongings",
            level = 59,
            faction = "Horde",
            giver = { npc = "Bijou", zone = IN },
            prereq = { 4981 },
            chain = { 4981, 4982, 4983 },
            chainSteps = {
                [4981] = { npc = "Lexlort", zone = "Badlands", x = 5.9, y = 47.6, note = "Operative Bijou: encuentra a Bijou en la Cumbre" },
                [4983] = { npc = "Bijou", zone = IN, note = "Bijou's Reconnaissance Report: lleva el informe a Lexlort en Kargath" },
            },
            objectives = {
                { text = "Pertenencias de Bijou", where = "inside",
                  hint = "Un cofre; cambia de lugar (cerca de Voone, en grietas de roca o en una esquina de la Ciudad Hordemar)" },
            },
            summary = "Bijou está en un saliente sobre la Ciudad Hordemar.",
            verified = false,
        },
        {
            id = 4724,
            title = "The Pack Mistress",
            level = 59,
            faction = "Horde",
            giver = { npc = "Galamav the Marksman", zone = "Badlands", x = 6.0, y = 47.7 },
            objectives = {
                { text = "Matar a Halycon", where = "inside", hint = "Al morir sale Gizrul; corre al fondo de la sala para evitarlo" },
            },
            summary = "Galamav está en Kargath. Se puede compartir.",
            verified = false,
        },
    },
}
