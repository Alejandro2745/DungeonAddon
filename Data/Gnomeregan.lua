-- Gnomeregan - Dun Morogh
-- Fuentes de Forever: Warcraft Tavern (gnomeregan-quests y gnomeregan) y Method.
-- Warcraft Tavern dice que las misiones son las de Classic, solo con recompensas nuevas.
-- - IDs: Warcraft Tavern enlaza IDs 80xxx/79xxx que dan 404 en Wowhead Forever; se usan
--   los de Method (los de Classic). Comprobados en Wowhead Forever: 2842, 2904, 2945;
--   el resto sin comprobar.
-- - `level` es el nivel de la misión (QuestieDB). De ahí salen también las coordenadas
--   de NPCs que no daban las otras fuentes.
-- - Parte de la guía de Warcraft Tavern (Essential Artificials, Gyrodrillmatic, Grand
--   Betrayal, las de Horda y las neutrales) salió de un resumen, no del texto.
-- - Entrada: (24, 40) en el mapa 1426, comprobada en el juego.
-- - No se agregó la repetible The Sparklematic 5200! (su ID de Warcraft Tavern da 404).
--
-- Afuera (antes del portal): túneles exteriores con troggs irradiados, Techbot en su
-- cuarto y el Punchograph 3005-A.
-- Jefes: Grubbis (con Emi Shortfuse), Viscous Fallout, Electrocutioner 6000 (suelta la
-- Llave del taller, para la entrada trasera), Crowd Pummeler 9-60, Dark Iron
-- Ambassador (raro) y Mekgineer Thermaplugg.
local _, ns = ...

local IN = "Gnomeregan"

ns.RegisterDungeon{
    key = "gnomer",
    name = "Gnomeregan",
    names = { enUS = "Gnomeregan" },
    aliases = { "gnomeregan", "gnomer" },
    minLevel = 29,
    maxLevel = 38,
    entrance = { npc = "Noroeste de Dun Morogh", zone = "Dun Morogh", x = 24.0, y = 40.0,
                 note = "Baja por el ascensor a los túneles exteriores. A la izquierda, pasando "
                     .. "los troggs, está la entrada principal; de frente, la trasera (taller), que "
                     .. "se abre con la Llave del taller que suelta Electrocutioner 6000. Techbot "
                     .. "y el primer Punchograph están afuera. La Horda puede llegar con el "
                     .. "transportador de Scooty en Bahía del Botín." },

    quests = {
        -- General (ambas facciones)
        {
            id = 2904,
            title = "A Fine Mess",
            level = 30,
            giver = { npc = "Kernobee", zone = IN },
            turnIn = { npc = "Scooty", zone = "Stranglethorn Vale", x = 27.6, y = 77.5 },
            objectives = {
                { text = "Escoltar a Kernobee hasta la salida de Clockwerk Run", where = "inside",
                  hint = "Si muere, la misión falla y no vuelve a aparecer" },
                { text = "Avisarle a Scooty", where = "elsewhere", hint = "Bahía del Botín" },
            },
            summary = "Kernobee está en el Dormitorio, al sur de la Sala Limpia. Se puede compartir.",
            verified = false,
        },
        {
            id = 2945,
            title = "Grime-Encrusted Ring",
            level = 34,
            startsFrom = { item = "Anillo cubierto de mugre", zone = IN },
            turnIn = { npc = "The Sparklematic 5200", zone = IN },
            objectives = {
                { text = "Limpiar el anillo en la Sparklematic 5200", where = "inside",
                  hint = "Máquina en la Sala Limpia; cuesta 3 de plata" },
            },
            summary = "El anillo lo suelta un enano Hierro Negro (Dark Iron Agent según Warcraft "
                .. "Tavern). Después se abre la repetible The Sparklematic 5200!, que limpia "
                .. "objetos mugrientos. Method pide nivel 28. No se puede compartir.",
            verified = false,
        },

        -- Alianza
        {
            id = 2922,
            title = "Save Techbot's Brain!",
            level = 26,
            faction = "Alliance",
            giver = { npc = "Tinkmaster Overspark", zone = "Ironforge", x = 69.6, y = 50.4 },
            objectives = {
                { text = "Núcleo de memoria de Techbot", where = "outside",
                  hint = "Lo suelta Techbot, en su cuarto de los túneles exteriores" },
            },
            summary = "Overspark está en Ciudad Manitas. Aviso opcional: Brother Sarno, en la "
                .. "Catedral de Stormwind. Hazla antes de entrar. Se puede compartir.",
            verified = false,
        },
        {
            id = 2926,
            title = "Gnogaine",
            level = 27,
            faction = "Alliance",
            giver = { npc = "Ozzie Togglevolt", zone = "Dun Morogh", x = 45.9, y = 49.4 },
            prereq = { 2927 },
            chain = { 2927, 2926, 2962 },
            chainSteps = {
                [2927] = { npc = "Gnoarn", zone = "Ironforge", x = 69.1, y = 50.5, note = "The Day After: en Ciudad Manitas; te manda con Ozzie a Kharanos" },
            },
            objectives = {
                { text = "Llenar el vial de plomo", where = "outside",
                  hint = "En el cadáver de un trogg irradiado de los túneles exteriores" },
            },
            summary = "Ozzie está en Kharanos. Sigue The Only Cure is More Green Glow. "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 2962,
            title = "The Only Cure is More Green Glow",
            level = 30,
            faction = "Alliance",
            giver = { npc = "Ozzie Togglevolt", zone = "Dun Morogh", x = 45.9, y = 49.4 },
            prereq = { 2926 },
            chain = { 2927, 2926, 2962 },
            chainSteps = {
                [2927] = { npc = "Gnoarn", zone = "Ironforge", x = 69.2, y = 50.6, note = "The Day After" },
            },
            objectives = {
                { text = "Lluvia radiactiva de alta potencia", where = "inside",
                  hint = "Usa el vial pesado de plomo en un enemigo irradiado vivo" },
            },
            summary = "Ozzie está en Kharanos. Tienes dos horas para entregarla antes de que "
                .. "la muestra desaparezca. No se puede compartir.",
            verified = false,
        },
        {
            id = 2930,
            title = "Data Rescue",
            level = 30,
            faction = "Alliance",
            giver = { npc = "Master Mechanic Castpipe", zone = "Ironforge", x = 69.9, y = 48.2 },
            objectives = {
                { text = "Tarjeta perforada blanca", where = "outside",
                  hint = "La sueltan los troggs de los túneles (Caverndeep, Irradiated Invader) y los Addled Leper" },
                { text = "Tarjeta amarilla en el Punchograph 3005-A", where = "outside",
                  hint = "En los túneles exteriores" },
                { text = "Tarjeta azul en el Punchograph 3005-B", where = "inside",
                  hint = "En el Dormitorio, al sur de la Sala Limpia" },
                { text = "Tarjeta roja en el Punchograph 3005-C", where = "inside",
                  hint = "En la plataforma de Electrocutioner 6000" },
                { text = "Tarjeta prismática en el Punchograph 3005-D", where = "inside",
                  hint = "En la sala de Crowd Pummeler 9-60" },
            },
            summary = "Castpipe está en Ciudad Manitas. Se puede compartir.",
            verified = false,
        },
        {
            id = 2924,
            title = "Essential Artificials",
            level = 30,
            faction = "Alliance",
            giver = { npc = "Klockmort Spannerspan", zone = "Ironforge", x = 67.9, y = 46.1 },
            objectives = {
                { text = "12 Artificiales esenciales", where = "both",
                  hint = "De los Extrapoladores artificiales (desaparecen al usarlos)" },
            },
            summary = "Klockmort está en Ciudad Manitas. Se puede compartir.",
            verified = false,
        },
        {
            id = 2928,
            title = "Gyrodrillmatic Excavationators",
            level = 30,
            faction = "Alliance",
            giver = { npc = "Shoni the Shilent", zone = "Stormwind", x = 62.6, y = 34.1 },
            objectives = {
                { text = "24 Tripas robomecánicas", where = "inside", hint = "Las sueltan los robots de adentro" },
            },
            summary = "Shoni está en el Distrito de los Enanos de Stormwind. Se puede compartir.",
            verified = false,
        },
        {
            id = 2929,
            title = "The Grand Betrayal",
            level = 35,
            faction = "Alliance",
            giver = { npc = "High Tinker Mekkatorque", zone = "Ironforge", x = 68.9, y = 49.1 },
            objectives = {
                { text = "Matar a Mekgineer Thermaplugg", where = "inside", hint = "El último jefe" },
            },
            summary = "Mekkatorque está en Ciudad Manitas. Se puede compartir.",
            verified = false,
        },

        -- Horda
        {
            id = 2841,
            title = "Rig Wars",
            level = 35,
            faction = "Horde",
            giver = { npc = "Nogg", zone = "Orgrimmar", x = 76.0, y = 25.4 },
            objectives = {
                { text = "Planos de la plataforma", where = "inside", hint = "En la caja fuerte de Thermaplugg" },
                { text = "Combinación de la caja fuerte de Thermaplugg", where = "inside",
                  hint = "La suelta Mekgineer Thermaplugg" },
            },
            summary = "Nogg está en el Valle del Honor. Con esta misión aceptada, Sovik da Chief "
                .. "Engineer Scooty, que abre el transportador de Bahía del Botín a Gnomeregan. "
                .. "No se puede compartir.",
            verified = false,
        },
        {
            id = 2842,
            title = "Chief Engineer Scooty",
            level = 35,
            faction = "Horde",
            giver = { npc = "Sovik", zone = "Orgrimmar", x = 75.5, y = 25.3 },
            turnIn = { npc = "Scooty", zone = "Stranglethorn Vale", x = 27.6, y = 77.5 },
            objectives = {
                { text = "Hablar con Scooty", where = "elsewhere", hint = "Bahía del Botín (barco desde Ratchet)" },
            },
            summary = "Aparece al tener Rig Wars. Después, Gnomer-gooooone!: Scooty calibra el "
                .. "Transpondedor goblin y su transportador te deja en la entrada de "
                .. "Gnomeregan. Method pide nivel 30.",
            verified = false,
        },
    },
}
