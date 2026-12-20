-- Zul'Farrak - Tanaris
-- Fuentes: Warcraft Tavern (zulfarrak-quests y zulfarrak), comprobada misión por misión
-- con Wowhead Forever (todos los IDs existen) y warcraft.wiki.gg. Method da 404.
-- Objetivos, cantidades y NPCs coinciden en las tres; ninguna da coordenadas.
-- - Las dos guías dicen que están basadas en Classic porque la dungeon no se podía
--   jugar en la beta de Forever: puede haber cambios.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Entrada: (39, 20) en el mapa 1446 de Tanaris, comprobada en el juego. Coordenadas
--   de NPCs: Yeh'kinya y Gryphon Master Talonaxe (9.8, 44.4), comprobados en el juego.
-- - The Prophecy of Mosh'aru sigue en El Templo Sumergido (The God Hakkar, 3528).
--
-- Jefes: Zerillis (raro), Antu'sul (cueva tras una pared agrietada junto a Theka),
-- Theka the Martyr, Witch Doctor Zum'rah, Dustwraith (raro), evento de la escalera
-- (Nekrum Gutchewer y Shadowpriest Sezz'ziz; luego Sergeant Bly y compañía), Chief
-- Ukorz Sandscalp con Ruuzlu, Hydromancer Velratha, Gahz'rilla (invocado con el Mazo de
-- Zul'Farrak en el gong) y Sandarr Dunereaver (raro, a la salida).
local _, ns = ...

local IN = "Zul'Farrak"

ns.RegisterDungeon{
    key = "zf",
    name = "Zul'Farrak",
    names = { enUS = "Zul'Farrak" },
    aliases = { "zul'farrak", "zulfarrak", "zul farrak", "zf" },
    minLevel = 44,
    maxLevel = 54,
    entrance = { npc = "Noroeste de Tanaris", zone = "Tanaris", x = 39.0, y = 20.0,
                 note = "Está en el noroeste de Tanaris. Gahz'rilla se invoca usando el Mazo de "
                     .. "Zul'Farrak en el gong de su estanque: primero se mata a Qiaga the Keeper "
                     .. "en el Altar de Zul (Tierras del Interior) por el Mazo sagrado, y se usa "
                     .. "en el altar de lo alto de Jintha'Alor. En la escalera, deja que Weegli "
                     .. "Blastfuse ponga las cargas en la puerta antes de hablar con Sergeant "
                     .. "Bly; si no, se pierde el acceso a Chief Ukorz Sandscalp." },

    quests = {
        -- General (ambas facciones)
        {
            id = 2770,
            title = "Gahz'rilla",
            level = 50,
            giver = { npc = "Wizzle Brassbolts", zone = "Thousand Needles", x = 78.1, y = 77.1 },
            objectives = {
                { text = "Escama electrificada de Gahz'rilla", where = "inside",
                  hint = "La suelta Gahz'rilla; alguien del grupo debe tener el Mazo de Zul'Farrak" },
            },
            summary = "Wizzle está en las Salinas Brillantes. Aviso opcional para la Alianza: "
                .. "The Brassbolts Brothers (2769), de Klockmort Spannerspan en Forjaz. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 3527,
            title = "The Prophecy of Mosh'aru",
            level = 47,
            giver = { npc = "Yeh'kinya", zone = "Tanaris", x = 67.0, y = 22.4 },
            prereq = { 3520 },
            chain = { 3520, 3527 },
            chainSteps = {
                [3520] = { npc = "Yeh'kinya", zone = "Tanaris", x = 67.0, y = 22.4,
                           note = "Screecher Spirits: en Feralas, usa la Zarza de Yeh'kinya en 3 Vale Screecher muertos y habla con su espíritu" },
            },
            objectives = {
                { text = "Primera tablilla de Mosh'aru", where = "inside", hint = "La suelta Theka the Martyr" },
                { text = "Segunda tablilla de Mosh'aru", where = "inside", hint = "La suelta Hydromancer Velratha" },
            },
            summary = "Yeh'kinya está en Puerto Bonvapor. La cadena sigue en El Templo "
                .. "Sumergido (The God Hakkar). No se puede compartir.",
            verified = false,
        },
        {
            id = 2865,
            title = "Scarab Shells",
            level = 45,
            giver = { npc = "Tran'rek", zone = "Tanaris", x = 51.6, y = 26.8 },
            objectives = {
                { text = "5 Caparazones de escarabajo intactos", where = "inside",
                  hint = "Los sueltan los Scarab (no atacan si no los atacas)" },
            },
            summary = "Tran'rek está en Gadgetzan. Aviso opcional: Krazek en Bahía del Botín. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 3042,
            title = "Troll Temper",
            level = 45,
            giver = { npc = "Trenton Lighthammer", zone = "Tanaris", x = 51.4, y = 28.8 },
            objectives = {
                { text = "20 Temple de trol", where = "inside", hint = "Lo sueltan los trols élite" },
            },
            summary = "Trenton está en Gadgetzan. Se puede compartir.",
            verified = false,
        },
        {
            id = 2846,
            title = "Tiara of the Deep",
            level = 46,
            giver = { npc = "Tabetha", zone = "Dustwallow Marsh", x = 46.1, y = 57.1 },
            objectives = {
                { text = "Tiara de las profundidades", where = "inside", hint = "La suelta Hydromancer Velratha" },
            },
            summary = "Tabetha está en su choza del Lodazal, en el centro del Marjal Revolcafango. "
                .. "Aviso opcional: Tabetha's Task, de cualquier instructor de magos. "
                .. "Se puede compartir.",
            verified = false,
        },
        {
            id = 2768,
            title = "Divino-matic Rod",
            level = 47,
            giver = { npc = "Chief Engineer Bilgewhizzle", zone = "Tanaris", x = 52.5, y = 28.5 },
            objectives = {
                { text = "Vara Divino-mática", where = "inside", hint = "La suelta Sergeant Bly; su grupo sale al abrir las jaulas con la llave del Sandfury Executioner" },
            },
            summary = "Bilgewhizzle está en Gadgetzan. Se puede compartir.",
            verified = false,
        },

        -- Alianza
        {
            id = 2991,
            title = "Nekrum's Medallion",
            level = 47,
            faction = "Alliance",
            giver = { npc = "Thadius Grimshade", zone = "Blasted Lands", x = 66.9, y = 19.5 },
            prereq = { 2990 },
            chain = { 2988, 2989, 2990, 2991 },
            chainSteps = {
                [2988] = { npc = "Gryphon Master Talonaxe", zone = "The Hinterlands", x = 9.8, y = 44.4,
                           note = "Witherbark Cages: revisa las 3 jaulas de las aldeas trol al sureste del Pico Nidal" },
                [2989] = { npc = "Gryphon Master Talonaxe", zone = "The Hinterlands", x = 9.8, y = 44.4,
                           note = "The Altar of Zul: sube la pirámide del Altar de Zul (sur); Qiaga the Keeper suelta el Mazo sagrado" },
                [2990] = { npc = "Gryphon Master Talonaxe", zone = "The Hinterlands", x = 9.8, y = 44.4,
                           note = "Thadius Grimshade: lleva la pluma de Sharpbeak a Thadius, en la torre de magos de Nethergarde" },
            },
            objectives = {
                { text = "Medallón de Nekrum", where = "inside",
                  hint = "Lo suelta Nekrum Gutchewer, que sale con Sezz'ziz al pie de la pirámide en el evento de la escalera" },
            },
            summary = "Thadius está en el Bastión de Nethergarde (Las Tierras Devastadas). "
                .. "La cadena sigue con una misión más ahí y dos en Tierras del Interior. "
                .. "No se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 2936,
            title = "The Spider God",
            level = 45,
            faction = "Horde",
            giver = { npc = "Master Gadrin", zone = "Durotar", x = 56.0, y = 74.7 },
            prereq = { 2935 },
            chain = { 2933, 2934, 2935, 2936 },
            chainSteps = {
                [2933] = { npc = "Botella de veneno (objeto)", zone = "The Hinterlands", x = 23.5, y = 58.8,
                           note = "Venom Bottles: en el suelo de las aldeas trol; te manda con Apothecary Lydon (Hillsbrad Foothills)" },
                [2934] = { npc = "Apothecary Lydon", zone = "Hillsbrad Foothills", x = 61.4, y = 19.1,
                           note = "Undamaged Venom Sac: de los Witherbark Broodguard o Tcha'kaz, en Tierras del Interior" },
                [2935] = { npc = "Apothecary Lydon", zone = "Hillsbrad Foothills", x = 61.4, y = 19.1,
                           note = "Consult Master Gadrin: ve a Sen'jin" },
            },
            objectives = {
                { text = "Leer la Tablilla de Theka", where = "inside", hint = "Cerca de Theka the Martyr" },
            },
            summary = "Gadrin está en la Aldea Sen'jin (Durotar). La cadena sigue con Lydon "
                .. "y el Maestro Boticario Faranell en Entrañas. No se puede compartir.",
            verified = false,
        },
    },
}
