-- The Deadmines (Las Minas de la Muerte) - Páramos de Poniente (Westfall)
-- Revisado contra guías de WoW Forever (Warcraft Tavern, Method, warcraft.wiki.gg):
-- IDs y niveles de Forever. Las misiones normales (no las de clase) las comprobó el
-- usuario en el juego; las de paladín siguen sin verificar.
local _, ns = ...

ns.RegisterDungeon{
    key = "dm",
    name = "Las Minas de la Muerte",
    names = { enUS = "The Deadmines" },
    aliases = { "deadmines", "minas", "vc" },
    minLevel = 17,
    maxLevel = 26,
    entrance = { npc = "Mina de Moonbrook", zone = "Westfall", x = 42.6, y = 71.7 },

    quests = {
        {
            id = 214,
            title = "Red Silk Bandanas",
            level = 17,
            faction = "Alliance",
            giver = { npc = "Scout Riell", zone = "Westfall", x = 56.6, y = 47.4 },
            objectives = {
                { text = "10 Pañuelos de seda roja", where = "both",
                  hint = "Los sueltan los Defias (evocadores, secuaces, capataces y piratas), dentro o fuera" },
            },
            summary = "Scout Riell está en lo alto de la torre de Sentinel Hill. Según las guías de "
                .. "Forever puede pedir haber avanzado la cadena de La hermandad de los Defias, y "
                .. "empieza con Scout Galiaan. No se puede compartir.",
            verified = true,
        },
        {
            id = 168,
            title = "Collecting Memories",
            level = 18,
            faction = "Alliance",
            giver = { npc = "Wilder Thistlenettle", zone = "Stormwind", x = 70.2, y = 40.8 },
            objectives = {
                { text = "4 Tarjetas del sindicato minero", where = "outside",
                  hint = "Las sueltan los mineros no-muertos del túnel ANTES del portal" },
            },
            summary = "No entres a la instancia sin tenerla: las tarjetas se consiguen en la mina "
                .. "de Moonbrook, en el túnel que lleva al portal. Dentro de la dungeon no salen, "
                .. "y el Capataz Thistlenettle tampoco las suelta. Da menos experiencia que una "
                .. "misión normal de mazmorra: el grupo puede decidir saltársela.",
            verified = true,
        },
        {
            id = 167,
            title = "Oh Brother. . .",
            level = 20,
            faction = "Alliance",
            giver = { npc = "Wilder Thistlenettle", zone = "Stormwind", x = 70.2, y = 40.8 },
            objectives = {
                { text = "Insignia de la Liga de Expedicionarios de Thistlenettle", where = "outside",
                  hint = "La suelta el Capataz Thistlenettle (élite), al final de la zona no-muerta antes del portal" },
            },
            summary = "El hermano de Wilder es ahora un no-muerto en la mina de Moonbrook, fuera "
                .. "de la instancia. Mátalo de camino al portal y lleva su insignia a Stormwind.",
            verified = true,
        },
        {
            id = 2040,
            title = "Underground Assault",
            level = 20,
            faction = "Alliance",
            giver = { npc = "Shoni the Shilent", zone = "Stormwind", x = 62.6, y = 34.1 },
            objectives = {
                { text = "Gnoam Sprecklesprocket", where = "inside",
                  hint = "Lo suelta la Trituradora de Sneed (primer jefe mecánico)" },
            },
            summary = "La cadena empieza con Gnoarn en Ciudad Manitas (Ironforge), que te manda con "
                .. "Shoni en el Barrio de los Enanos de Stormwind. El objeto sale de la Trituradora "
                .. "de Sneed, en el aserradero, no de Sneed mismo.",
            verified = true,
        },
        {
            id = 166,
            title = "The Defias Brotherhood",
            level = 22,
            faction = "Alliance",
            giver = { npc = "Gryan Stoutmantle", zone = "Westfall", x = 56.3, y = 47.5 },
            prereq = { 155 },
            chain = { 65, 132, 135, 141, 142, 155, 166 },
            -- Quién da cada paso. Todas las partes se llaman igual, por eso la nota.
            chainSteps = {
                [65]  = { npc = "Gryan Stoutmantle", zone = "Westfall", x = 56.3, y = 47.5,
                          note = "Ve con Wiley the Black en Lakeshire (Redridge)" },
                [132] = { npc = "Wiley the Black", zone = "Redridge", x = 21.8, y = 44.9,
                          note = "Está en la taberna de Lakeshire, en el segundo piso. Te manda "
                              .. "de regreso con Gryan" },
                [135] = { npc = "Gryan Stoutmantle", zone = "Westfall", x = 56.3, y = 47.5,
                          note = "Ve con Mathias Shaw (SI:7, Stormwind)" },
                [141] = { npc = "Master Mathias Shaw", zone = "Stormwind", x = 78.4, y = 70.7,
                          note = "Te manda de regreso con Gryan" },
                [142] = { npc = "Gryan Stoutmantle", zone = "Westfall", x = 56.3, y = 47.5,
                          note = "Habla con el Traidor Defias" },
                [155] = { npc = "Traidor Defias", zone = "Westfall", x = 55.7, y = 47.5,
                          note = "Escóltalo hasta Moonbrook; ahí revela la entrada. "
                              .. "Si no está, espera a que aparezca (otro jugador lo puede estar escoltando)" },
                [166] = { npc = "Gryan Stoutmantle", zone = "Westfall", x = 56.3, y = 47.5,
                          note = "Mata a Edwin VanCleef dentro de la dungeon" },
            },
            objectives = {
                { text = "Cabeza de Edwin VanCleef", where = "inside",
                  hint = "Último jefe, en el barco al final de la dungeon" },
            },
            summary = "Es el final de una cadena larga que empieza con Gryan Stoutmantle en "
                .. "Sentinel Hill: te manda a Lakeshire (Redridge), a Stormwind y luego escoltas "
                .. "al Traidor Defias hasta Moonbrook. Hazla completa ANTES de entrar: en Forever "
                .. "la entrada se revela al terminar esta cadena. No se puede compartir.",
            verified = true,
        },
        {
            id = 373,
            title = "The Unsent Letter",
            level = 22,
            faction = "Alliance",
            startsFrom = { item = "Una carta sin enviar", zone = "Las Minas de la Muerte" },
            turnIn = { npc = "Baros Alexston", zone = "Stormwind", x = 57.7, y = 47.9 },
            objectives = {
                { text = "Entregar la carta a Baros Alexston", where = "elsewhere",
                  hint = "Plaza de la Catedral, Stormwind" },
            },
            summary = "La carta cae de Edwin VanCleef. Haz clic derecho sobre ella para iniciar "
                .. "la misión. Continúa con la cadena que lleva a Las Mazmorras (Stockade).",
            verified = true,
        },
        {
            id = 1654,
            title = "The Test of Righteousness",
            level = 22,
            faction = "Alliance",
            classes = { "PALADIN" },
            giver = { npc = "Jordan Stilwell", zone = "Dun Morogh", x = 52.5, y = 36.7 },
            objectives = {
                { text = "Madera de roble Piedrablanca", where = "inside",
                  hint = "La sueltan los Goblins tallistas en el aserradero de la dungeon" },
                { text = "Cargamento de mineral refinado de Bailor", where = "elsewhere",
                  hint = "Bailor Stonehand, en Thelsamar (Loch Modan)" },
                { text = "Martillo de herrería de Jordan", where = "elsewhere",
                  hint = "Castillo de Colmillo Oscuro: sobre un cajón en los establos" },
                { text = "Gema de Kor", where = "elsewhere",
                  hint = "La sueltan las sacerdotisas Brazanegra en Zoram Strand (Ashenvale)" },
            },
            summary = "Misión de paladín para el arma Puño de Verigan. Jordan está en el puente "
                .. "de entrada a Ironforge. Solo una de las cuatro piezas sale en esta dungeon; "
                .. "las otras están en Loch Modan, Shadowfang y Ashenvale. "
                .. "La cadena empieza con el Libro del Valor en la Catedral de Stormwind. "
                .. "Las cuatro piezas vienen de Classic: las guías de Forever no las detallan.",
            verified = false,
        },

        -- Nuevas en WoW Forever
        {
            id = 92753,
            title = "Destruction in Deadmines",
            level = 18,
            faction = "Alliance",
            giver = { npc = "Alba Fairmoon", zone = "Westfall", x = 52.5, y = 53.0 },
            prereq = { 92752 },
            chain = { 92742, 92744, 92745, 92747, 92748, 92749, 92750, 92751, 92752, 92753 },
            -- Orden y quién da cada paso: comprobado en el juego por el usuario.
            chainSteps = {
                [92742] = { npc = "Alba Fairmoon", zone = "Westfall", x = 52.5, y = 53.0,
                            note = "Testing the Wells: muestras de agua de los pozos de Westfall" },
                [92744] = { npc = "Alba Fairmoon", zone = "Westfall", x = 52.5, y = 53.0,
                            note = "Murloc Gills: agallas de los múrlocs de la costa" },
                [92745] = { npc = "Alba Fairmoon", zone = "Westfall", x = 52.5, y = 53.0,
                            note = "The State of the Mines: mata kobolds y gnolls mineros" },
                [92747] = { npc = "Alba Fairmoon", zone = "Westfall", x = 52.5, y = 53.0,
                            note = "Moonbrook Espionage: los suministros son cajitas amarillas "
                                .. "dentro de las casas de Moonbrook" },
                [92748] = { npc = "Alba Fairmoon", zone = "Westfall", x = 52.5, y = 53.0,
                            note = "Explosive Consultation: ve con Sprite Jumpsprocket (Duendy "
                                .. "RuedaDentada), en el Barrio de los Enanos de Stormwind" },
                [92749] = { npc = "Sprite Jumpsprocket", zone = "Stormwind", x = 61.9, y = 30.8,
                            note = "A Dynamite Plan: consigue 10 Dinamitas toscas" },
                [92750] = { npc = "Sprite Jumpsprocket", zone = "Stormwind", x = 61.9, y = 30.8,
                            note = "Detonation at a Distance: habla con Jasper Fel (Jasper Vil) "
                                .. "en el SI:7" },
                [92751] = { npc = "Jasper Fel", zone = "Stormwind", x = 80.1, y = 70.0,
                            note = "Detonation at a Distance: lleva el detonador a Sprite" },
                [92752] = { npc = "Sprite Jumpsprocket", zone = "Stormwind", x = 61.9, y = 30.8,
                            note = "Explosive Consultation: vuelve con Alba Fairmoon en Westfall" },
                [92753] = { npc = "Alba Fairmoon", zone = "Westfall", x = 52.5, y = 53.0,
                            note = "Volar la forja dentro de la dungeon" },
            },
            objectives = {
                { text = "Colocar los Explosivos extradestructivos en la forja", where = "inside",
                  hint = "La forja goblin, cerca de la sala de Gilnid" },
            },
            summary = "Misión nueva de Forever, nivel 18. Alba Fairmoon está en Sentinel Hill. La "
                .. "cadena previa se hace en Westfall y en Stormwind (Sprite Jumpsprocket y el "
                .. "SI:7); la última parte se completa dentro, en la forja de Gilnid. No se puede "
                .. "compartir.",
            verified = true,
        },
        {
            id = 95036,
            title = "A Moon-Kissed Blade",
            level = 25,
            faction = "Horde",
            classes = { "PALADIN" },
            -- Coordenadas de warcraft.wiki.gg, sin comprobar en el juego.
            giver = { npc = "Lumina Windsinger", zone = "Silverpine Forest", x = 43.2, y = 41.0 },
            turnIn = { npc = "Trevan Rol", zone = "Silverpine Forest", x = 43.4, y = 41.1 },
            prereq = { 95034 },
            chainSteps = {
                [95034] = { npc = "Lumina Windsinger", zone = "Silverpine Forest", x = 43.4, y = 41.0, note = "The Debt" },
            },
            objectives = {
                { text = "Madera de roble Piedrablanca", where = "inside",
                  hint = "La sueltan los Goblins tallistas en el aserradero de la dungeon" },
                { text = "Lingote de plata encantado", where = "elsewhere",
                  hint = "Castillo de Colmillo Oscuro: en la mesa junto al Archimago Arugal" },
                { text = "Gema de Kor purificada", where = "elsewhere",
                  hint = "Recompensa de Seeking the Kor Gem (Ulric Frostveil, Zoram'gar, "
                      .. "Ashenvale), que pide una Gema de Kor corrupta de los Oráculos y "
                      .. "Sacerdotisas Brazanegra" },
            },
            summary = "Misión de paladín de la Horda, nueva en Forever (nivel 25, se toma desde el "
                .. "20). Lumina la da y Trevan Rol la recibe, los dos en el Sepulcro (Silverpine); "
                .. "Trevan te da sus notas del arma al hablar con él. Viene después de The Debt "
                .. "(95034), en la cadena que empieza con Diplomatic Incident (Bandarion Keep, "
                .. "Tirisfal Glades), y sigue con An Underrated Talent (95111) hasta The "
                .. "Moonsilver Blade. Objetivos según Wowhead Forever y warcraft.wiki.gg.",
            verified = false,
        },
    },
}
