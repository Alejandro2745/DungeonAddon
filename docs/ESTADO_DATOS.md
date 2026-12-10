# Estado de los datos

Qué dungeons tiene el addon, de dónde salieron sus datos y qué falta comprobar en
el juego. Actualizar al agregar o verificar una dungeon.

## Dungeons cargadas

| Dungeon | Archivo | `key` | Misiones | Fuente principal |
|---------|---------|-------|----------|------------------|
| Las Minas de la Muerte | `Data/Deadmines.lua` | `dm` | 9 | Forever (Warcraft Tavern, Method); coordenadas de Classic |
| Maraudon | `Data/Maraudon.lua` | `mara` | 13 | Guía de Forever basada en Classic (no estaba en la beta) |
| Prisión de Alcaz | `Data/AlcazPrison.lua` | `alcaz` | 9 | Exclusiva de Forever (Warcraft Tavern, warcraft.wiki.gg) |
| Salón de los Señores Feudales | `Data/HallOfThanes.lua` | `thanes` | 5 | Exclusiva de Forever (Warcraft Tavern, Method) |
| Ruinas de Lordaeron | `Data/RuinsOfLordaeron.lua` | `rol` | 10 | Exclusiva de Forever (warcraft.wiki.gg, Method) |
| La Ciudad Anegada | `Data/DrownedCity.lua` | `anegada` | 9 | Exclusiva de Forever (Warcraft Tavern, Method, warcraft.wiki.gg) |
| Zahúrda Rajacieno | `Data/RazorfenKraul.lua` | `rfk` | 9 | Forever (Warcraft Tavern, Method); casi igual a Classic |
| Bastión de Krol'dok | `Data/KroldokStronghold.lua` | `kroldok` | 11 | Exclusiva de Forever (Warcraft Tavern, Method, warcraft.wiki.gg) |
| Monasterio Escarlata | `Data/ScarletMonastery.lua` | `sm` | 9 | Forever (Warcraft Tavern, Method); casi igual a Classic |
| Uldaman | `Data/Uldaman.lua` | `ulda` | 13 | Forever (Warcraft Tavern, Method); casi igual a Classic |
| Cuevas de los Lamentos | `Data/WailingCaverns.lua` | `wc` | 7 | Forever (Warcraft Tavern, Method); igual a Classic salvo recompensas |
| Castillo de Colmillo Oscuro | `Data/ShadowfangKeep.lua` | `sfk` | 5 | Forever (Warcraft Tavern, Method); igual a Classic salvo recompensas |
| Las Mazmorras de Ventormenta | `Data/Stockade.lua` | `stocks` | 6 | Forever (Warcraft Tavern, Method); igual a Classic salvo recompensas |
| Cavernas de Brazanegra | `Data/BlackfathomDeeps.lua` | `bfd` | 10 | Forever (Warcraft Tavern, Method); igual a Classic salvo recompensas |
| Sitio de Excavación: Los Humedales | `Data/ExcavationSite.lua` | `excav` | 10 | Exclusiva de Forever (Warcraft Tavern, Method, warcraft.wiki.gg) |
| Ciudad de Dalaran | `Data/CityOfDalaran.lua` | `dala` | 8 | Exclusiva de Forever (Warcraft Tavern, Method, warcraft.wiki.gg) |
| Horado Rajacieno | `Data/RazorfenDowns.lua` | `rfd` | 8 | Forever (Warcraft Tavern, Method); igual a Classic salvo recompensas, más 2 nuevas |
| Gnomeregan | `Data/Gnomeregan.lua` | `gnomer` | 12 | Forever (Warcraft Tavern, Method); igual a Classic salvo recompensas |
| Zul'Farrak | `Data/ZulFarrak.lua` | `zf` | 9 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever y warcraft.wiki.gg |
| Profundidades de Roca Negra | `Data/BlackrockDepths.lua` | `brd` | 23 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever y warcraft.wiki.gg |
| La Masacre: Este | `Data/DireMaulEast.lua` | `dme` | 5 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever y warcraft.wiki.gg |
| La Masacre: Oeste | `Data/DireMaulWest.lua` | `dmw` | 8 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever y warcraft.wiki.gg |
| La Masacre: Norte | `Data/DireMaulNorth.lua` | `dmn` | 4 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever y warcraft.wiki.gg |
| Stratholme: Entrada principal | `Data/StratholmeLive.lua` | `strat` | 6 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever |
| Stratholme: Entrada de servicio | `Data/StratholmeUndead.lua` | `stratud` | 8 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever |
| Scholomance | `Data/Scholomance.lua` | `scholo` | 12 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever y warcraft.wiki.gg |
| El Bancal del Creador | `Data/ShapersTerrace.lua` | `bancal` | 6 | Exclusiva de Forever (Warcraft Tavern, Method, warcraft.wiki.gg, Wowhead Forever) |
| Cumbre de Roca Negra superior | `Data/UpperBlackrockSpire.lua` | `ubrs` | 8 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever |
| Sima Ígnea | `Data/RagefireChasm.lua` | `rfc` | 5 | Warcraft Tavern, Method, warcraft.wiki.gg (Classic) y Wowhead Forever |
| Cumbre de Roca Negra inferior | `Data/LowerBlackrockSpire.lua` | `lbrs` | 14 | Warcraft Tavern (basada en Classic), comprobada con Wowhead Forever y warcraft.wiki.gg |
| Bastión Faucenegra | `Data/BlackmawHold.lua` | `faucenegra` | 11 | Exclusiva de Forever (Warcraft Tavern, Method, warcraft.wiki.gg, Wowhead Forever) |
| El Templo Sumergido | `Data/SunkenTemple.lua` | `st` | 21 | Guía de Forever basada en Classic (no estaba en la beta) |

Todo tiene `verified = false`.

## Pendiente de verificar en el juego

- **Stormwind:** el juego usa el mapa 1453 (comprobado), pero con la forma **moderna**
  de la ciudad: Shoni estaba en (55.5, 12.5) de Classic y el usuario la encontró en
  (62.6, 34.1). Las coordenadas de Mathias Shaw (78.4, 70.7) son del mapa moderno y
  deberían servir; las de Classic de Wilder Thistlenettle y Baros Alexston
  probablemente estén mal. Comprobadas por el usuario: Benedictus, Remington
  Ridgewell, Brohann, Furen, Shoni y Nikova (patrulla el Casco Antiguo).
- **IDs de mapa:** todas las zonas de los datos tienen ID. El usuario comprobó en el
  juego: Riverglades 2548, Alterac Mountains 1416 (Dalaran no tiene mapa propio y usa
  este), Darnassus 1457, Azshara 1447, Felwood 1448, Feralas 1444, Swamp of Sorrows
  1435, Tanaris 1446, The Hinterlands 1425, Thunder Bluff 1456, Un'Goro Crater 1449,
  Western Plaguelands 1422, Tirisfal Glades 1420, Blasted Lands 1419, Searing Gorge
  1427, Duskwood 1431, Eastern Plaguelands 1423, Badlands 1418 y Burning Steppes
  1428; también confirmó Silverpine Forest,
  Undercity, Stranglethorn Vale, Hillsbrad Foothills, Mulgore y The Barrens. Las
  coordenadas de Ruinas de Lordaeron son de la wiki en mapas de Forever (Stormwind y
  Entrañas pueden no coincidir con el mapa del juego).
- **Sin coordenadas:** Talendria, Keeper Marandis, Vark Battlescar, Selendra,
  Archmage Tervosh, Uthel'nay, Wiley the Black, Traidor Defias, Alba Fairmoon,
  Woodwyrd, Olana Brighthoof, Lumina Windsinger. **Todo el Templo Sumergido**
  (NPCs y entrada).
- **Cadenas incompletas** (pasos sin quién los da): Destruction in Deadmines
  (pasos 2-6), A Little Payback (pasos 2-3), No Orc Left Behind (pasos 3-4).
  En el Templo Sumergido las cadenas largas (Brohann, Fel'zerul, Muigin/Larion,
  Yeh'kinya y las de clase) solo se explican en el `summary`: faltan los IDs de los
  pasos intermedios.
- **IDs de memoria / sin segunda fuente:** IDs de la Prisión de Alcaz (base de datos
  de Forever enlazada por Warcraft Tavern).
- **Dudas abiertas:**
  - Nivel de *Destruction in Deadmines* (9, 14 o 18 según la guía).
  - Quién da *Blood Red Bandanas* (Eitrigg o alguien en el Valle de la Sabiduría).
  - Objetivos de *A Moon-Kissed Blade*: se confirman la madera de Deadmines y el
    lingote de Colmillo Oscuro; puede haber más.
  - Las 4 piezas de *The Test of Righteousness* vienen de Classic.
  - Si el *Cetro de Celebras* sigue sirviendo de llave en Forever.
  - Rango de niveles de Maraudon (las guías no coinciden).
  - Templo Sumergido: `level` es el nivel requerido de la guía; rango 50-60 según
    la guía (parece alto para misiones de nivel 38-50).
  - Si las misiones de clase del templo tienen facción en Forever.
  - Salón de los Señores Feudales: nombre en español del cliente; si la Horda puede
    hacer The Restless Dead y An Ancient Grudge (Method sí, Warcraft Tavern no).
  - Ruinas de Lordaeron: nivel de las misiones (wiki 21-22, Method 16); qué enemigos
    sueltan las Extremidades intactas; qué completa A Frightened Request; IDs de
    Remember That I Love You (2) y Unending Torment (2-5).
  - Ciudad Anegada: coordenadas de Krazek y Aggro'gosh (salen de un resumen, no del
    texto de la guía); falta Enemies in the Water (95773, sin objetivos en las
    fuentes) y el orden de la cadena de Kin'weelay; rango 35-42 o 35-40.
  - Zahúrda Rajacieno: la entrada (43, 90) viene sin decir de qué mapa; sin
    coordenadas de NPCs; dónde está Falfindel (Thalanaar o Tierras Bajas Salvajes)
    y el Diario de Lonebrow (Mil Agujas o Sierra Espolón); faltan los IDs de los
    pasos previos de las misiones de guerrero.
  - Bastión de Krol'dok: entrada en (37.5, 37.5) según Warcraft Tavern o (39, 39)
    según la wiki; rango 40-45 o 40-47; coordenadas de Krom'rosh, Kreza y Tran'gul;
    dónde está Zalfan Moonshadow; Da'grosh sin coordenadas.
  - Monasterio Escarlata: sin coordenadas (entrada ni NPCs); orden de las 4 puertas
    (izquierda a derecha: Cementerio, Catedral, Armería, Biblioteca) sin comprobar;
    falta Thousand Needles
    en ZONE_MAPS; inicio de la cadena de In the Name of the Light (6141 según
    Warcraft Tavern, 261 según Method); faltan A Brother In Need (paladín) y The Eye
    of Bhossca (pícaro), sin objetivos en las fuentes.
  - Uldaman: las entradas (44, 12) y
    (66, 43) vienen sin decir de qué mapa; sin coordenadas de NPCs; niveles que
    no coinciden con Method (Lost Tablets, Agmond's Fate, Reagent Run de Alianza);
    faltan los pasos de The Platinum Discs y Power Stones (2418).
  - Cuevas de los Lamentos: sin coordenadas de NPCs; nivel de Leaders of the Fang
    (10 o 15); ID de In Nightmares (3369 o 3370), sin cargar; cantidades de Deviate
    Hides y Smart Drinks sin leer textual en la guía.
  - Castillo de Colmillo Oscuro: sin coordenadas de NPCs; dónde está el Cuerno de
    Xelthos (pícaro); las dos de paladín viven en Deadmines.lua (una misión solo
    puede estar en una dungeon).
  - Las Mazmorras de Ventormenta: entrada (42, 58) sin comprobar en el juego;
    faltan coordenadas de Motley Garmason (Los Humedales), Guard Berton
    (Crestagrana) y Councilman Millstipe (Bosque del Ocaso); falta el paso de Baros
    Alexston (sin ID en las fuentes); niveles que no
    coinciden con Method (The Fury Runs Deep, The Stockade Riots).
  - Cavernas de Brazanegra: IDs de Method/Wowhead Forever (los 789xx de Warcraft
    Tavern dan 404); entrada (14.5, 14.6) sin decir de qué mapa; sin coordenadas de
    NPCs; si los Zafiros de Aku'mai están afuera (la guía dice las dos cosas).
  - Sitio de Excavación: Dorin Songblade en (25.6, 46.6) o (30.8, 46.6); rango 26-33 o 26-32;
    inicio de la cadena de Rethiel (The Greenwarden, 463, según Method).
  - Ciudad de Dalaran: coordenadas de Stormwind (Andromath en (48.9, 87.7) o (37.6,
    81.6), Shylamiir) sin saber de qué mapa; quién baja el escudo del Fel Ancient
    (Fansy Goodbringer o Grindle Firespark); cantidad de Esclavos elementales en
    Dalaran Patrols (12 u 8); rango 28-35 o 28-34.
  - Horado Rajacieno: entrada (49, 95) sin decir de qué mapa; sin coordenadas de
    NPCs; dónde aparece el Embajador Malcin; quién suelta el Pergamino pequeño
    (Charlga según la guía de Zahúrda, Amnennar según la de Horado).
  - Gnomeregan: IDs de Method (los 80xxx de Warcraft Tavern dan 404); sin comprobar
    en Wowhead 2841, 2922, 2924, 2926, 2928, 2929, 2930, 2962; entrada (24, 40) sin
    decir de qué mapa (Dun Morogh usa primero el moderno, 27); sin coordenadas de
    NPCs; falta la repetible The Sparklematic 5200!.
  - Zul'Farrak: entrada (39, 20) sin decir de qué mapa; sin coordenadas de NPCs. La wiki
    dice que Gahz'rilla "ya no" pide el mazo (puede ser cambio posterior a Classic).
  - Profundidades de Roca Negra: sin coordenadas de entrada ni de NPCs (salvo Jalinda);
    ID 1428 de Estepas Ardientes de memoria; Precarious Predicament (4121) sin comprobar
    como requisito de Angerforge.
  - La Masacre: Este: sin coordenadas; falta la cadena de Isalien (sin IDs).
  - La Masacre: Oeste: sin coordenadas; si en Forever sigue haciendo falta la Llave
    creciente; faltan libros de clase, herrería, cadena de Falrin y la montura de brujo.
  - La Masacre: Norte: sin coordenadas; faltan The Gordok Taste Test y King of the
    Gordok (los IDs de la wiki dan 404 en Wowhead Forever).
  - Stratholme: Entrada principal: sin coordenadas; si en Forever hace falta la Llave
    Escarlata para el Bastión; la wiki solo tiene la versión de Cataclysm.
  - Stratholme: Entrada de servicio: sin coordenadas; The Flesh Does Not Lie pide 10 o
    20 muestras; requisito exacto de Ramstein y de Dead Man's Plea.
  - Scholomance: sin coordenadas; Krastinov's Bag 5515 o 5383; requisitos de Imp
    Delivery; faltan las misiones de Darkreaver (paladín y chamán) sin IDs comprobados.
  - El Bancal del Creador: entrada en (48.1, 6.1) o (56, 12); color de cada cristal de
    Crystalline Elements deducido del nombre.
  - Cumbre de Roca Negra superior: sin coordenadas; tamaño del grupo en Forever (la guía
    dice 10); quién da Eitrigg's Wisdom y los pasos opcionales 4766 y 4769; requisitos de
    Eye of the Emberseer.
  - Cumbre de Roca Negra inferior: sin coordenadas; invocación de Urok y lugar de
    Vaelan salieron de un resumen; faltan Hot Fiery Death (herrería) y el conjunto 0.5.
  - Bastión Faucenegra: Gorn One Eye puesto en Felwood (el Bastión Fauces de Madera
    está entre Frondavil y Cuna del Invierno); quién suelta el collar de A Lost Memento;
    The Reliquary of Tyr solo en Method.
  - Sima Ígnea: nivel requerido 9 según las guías (la wiki de Classic dice 15-16);
    coordenadas de Rahauro, Varimathras y Thrall tomadas de la wiki de Classic; qué
    NPC da los pasos 5727 y 5729 de Hidden Enemies.
  - Con Sima Ígnea están todas las dungeons de la lista de Method y warcraft.wiki.gg
    (sin raids).
  - Número de interfaz del `.toc` (16001, según una guía; el addon carga).

## Ideas que el usuario dejó para después

- Mostrar la etiqueta DENTRO / AFUERA / OTRA ZONA en cada paso de una cadena.
- "Marcar siguiente paso" como botón directo (hoy se hace desplegando el paso).
