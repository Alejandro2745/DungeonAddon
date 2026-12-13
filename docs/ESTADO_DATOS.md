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

Todo tiene `verified = false`, salvo las misiones de Alianza del Salón de los Señores
Feudales y de Ruinas de Lordaeron, que el usuario comprobó en el juego.

Las guías RestedXP también traen ubicaciones dentro de las dungeons: no se usan para
cambiar lo que ya estaba anotado como DENTRO o AFUERA. Para eso manda la wiki y lo
anotado, salvo que el usuario lo confirme distinto en el juego.

## Pendiente de verificar en el juego

Las coordenadas de NPCs que están **dentro** de una dungeon no hacen falta: solo
se piden las de NPCs y entradas que están afuera, en el mundo.

### General

- **IDs de mapa:** las zonas que tienen coordenadas tienen ID, comprobado en el
  juego por el usuario (Riverglades 2548; Dalaran no tiene mapa propio y usa el de
  Alterac Mountains, 1416). Darkshore 1439, Durotar 1411 y Winterspring 1452 salen
  de la guía RestedXP, sin comprobar. Falta Thousand Needles.
- **Stormwind:** el juego usa el mapa 1453, pero con la forma **moderna** de la
  ciudad (Shoni estaba en (55.5, 12.5) de Classic y el usuario la encontró en
  (62.6, 34.1)). Las coordenadas de Classic que queden en Stormwind probablemente
  estén mal; las tomadas del mapa moderno (Mathias Shaw) deberían servir.
- **Guía RestedXP de Forever** (addon RXPGuides, carpeta `Guides/forever`): trae
  coordenadas de mundo de NPCs y los IDs de las misiones hasta nivel ~22. Se
  convierten a % del mapa con los pasos que traen los dos formatos (`--c:`), que dan
  exacto en lo comprobado (Magni, Farsen, Kristof). En Stormwind los `--c:` son del
  mapa de Classic, así que ahí se convierte con dos puntos del juego (Shoni y
  Nightingale); con eso Mathias Shaw da (78.2, 70.7), igual que la guía de Forever.
  Coordenadas de esa guía: sin comprobar en el juego.
- **Datos de la Horda:** el usuario juega con la Alianza, así que lo de la Horda
  (NPCs en Orgrimmar, Entrañas, Kargath, etc.) no se puede comprobar en el juego
  por ahora; queda con las fuentes web.
- **Número de interfaz del `.toc`:** 16001, según una guía; el addon carga.
- Con Sima Ígnea están todas las dungeons de la lista de Method y warcraft.wiki.gg
  (sin raids).

### Las Minas de la Muerte

- **Nivel de *Destruction in Deadmines*:** la guía dice 9, 14 o 18 en distintos lugares.
- **Cadena de *Destruction in Deadmines*:** falta quién da los pasos 2 a 6.
- **Misiones de paladín** (también se usan en Castillo de Colmillo Oscuro, pero
  viven en este archivo porque una misión solo puede estar en una dungeon):
  - *A Moon-Kissed Blade*: se confirman la madera de Deadmines y el lingote de
    Colmillo Oscuro como objetivos; puede pedir más cosas.
  - *The Test of Righteousness*: las 4 piezas que pide vienen de Classic, sin
    confirmar en Forever.
- **Coordenadas que faltan:** Lumina Windsinger, Trevan Rol.
- **Coordenadas de la guía RestedXP, sin comprobar:** Wilder Thistlenettle (70.2,
  40.8) y Baros Alexston (57.7, 47.9) en Stormwind; Wiley the Black, el Traidor Defias
  y Alba Fairmoon.

### Maraudon

- **Rango de niveles:** las guías no coinciden.
- **Cetro de Celebras:** si sigue sirviendo de llave para entrar en Forever.
- **Coordenadas que faltan:** Woodwyrd, Archmage Tervosh, Talendria, Keeper
  Marandis, Uthel'nay, Vark Battlescar, Selendra, Olana Brighthoof.

### Prisión de Alcaz

- **IDs de las misiones:** salen solo de la base de datos de Forever que enlaza
  Warcraft Tavern, sin segunda fuente.
- ***Blood Red Bandanas*** (Horda, nivel 48; piden 8 Pañuelos rojo sangre que
  sueltan los guardias de la prisión): está cargada con Eitrigg en Orgrimmar como
  quien la da, pero una fuente dice que la da alguien en el Valle de la Sabiduría.
  Hay que ver quién la da realmente.
- **Cadenas incompletas** (falta quién da algunos pasos): *A Little Payback*
  (pasos 2-3) y *No Orc Left Behind* (pasos 3-4).

### Salón de los Señores Feudales

- **Nombre en español** de la dungeon en el cliente.
- **Horda:** si puede hacer *The Restless Dead* y *An Ancient Grudge* (Method dice
  que sí, Warcraft Tavern que no).
- **Afadra Dunwall:** los datos dicen que está adentro, subiendo unas escaleras al
  principio; el usuario cree que está afuera, cerca de la entrada. Sin cambiar hasta
  confirmarlo.

### Ruinas de Lordaeron

- **Nivel de las misiones:** la wiki dice 21-22 y Method 16. Según el usuario, se
  pueden hacer desde el 16 en grupo de 5.
- Qué enemigos sueltan las **Extremidades intactas**.
- Qué completa *A Frightened Request*.
- ***Unending Torment*:** la cadena 97288 a 97292 sale de la guía RestedXP. *Remember
  That I Love You* (2) es 95161 y se entrega a Avette Bosquevil en Bosque del Ocaso; faltan
  sus coordenadas, su nombre en inglés y saber si la cadena sigue.
- **Coordenadas:** las de la wiki usan mapas de Forever; en Stormwind y Entrañas
  pueden no coincidir. La Matrona Nightingale estaba en (47.2, 38.4) según la wiki y
  una guía de misiones en el juego la pone en (56.3, 54.0) del mapa 1453: se usa
  esa. Lady Dena Kennedy (68.5, 28.2) y General Marcus Jonathan (69.1, 82.7) salen
  de la guía RestedXP, sin comprobar. La entrada ya está comprobada (puerta de
  Entrañas en Tirisfal, 62.0, 64.7).

### La Ciudad Anegada

- **Coordenadas de Krazek y Aggro'gosh:** salen de un resumen, no del texto de la guía.
- **Falta *Enemies in the Water*** (95773): las fuentes no dicen sus objetivos.
- **Orden de la cadena de Kin'weelay.**
- **Rango de niveles:** 35-42 o 35-40.

### Zahúrda Rajacieno

- **Entrada (43, 90):** no dice de qué mapa.
- **Falfindel:** si está en Thalanaar o en Tierras Bajas Salvajes.
- **Diario de Lonebrow:** si está en Mil Agujas o en Sierra Espolón.
- **Misiones de guerrero:** faltan los IDs de los pasos previos.
- **Coordenadas que faltan:** Treshala Fallowbrook, Falfindel Waywarder, Auld Stonespire, Varimathras, Thun'grim Firegaze.

### Bastión de Krol'dok

- **Entrada:** (37.5, 37.5) según Warcraft Tavern o (39, 39) según la wiki.
- **Rango de niveles:** 40-45 o 40-47.
- **Coordenadas por comprobar:** Krom'rosh, Kreza y Tran'gul.
- Dónde está **Zalfan Moonshadow**.
- **Da'grosh:** sin coordenadas.

### Monasterio Escarlata

- **Orden de las 4 puertas** (de izquierda a derecha: Cementerio, Catedral,
  Armería, Biblioteca): sin comprobar.
- **Inicio de la cadena de *In the Name of the Light*:** 6141 según Warcraft
  Tavern, 261 según Method.
- **Faltan *A Brother In Need*** (paladín) y ***The Eye of Bhossca*** (pícaro): las
  fuentes no dicen sus objetivos.
- **Coordenadas que faltan:** la entrada (rincón noreste de Tirisfal), Magus Olvek,
  Raleigh the Devout, Monika Sengutz, Varimathras, Sage Truthseeker, Parqual
  Fintallas, Tabetha.

### Uldaman

- **Entradas (44, 12) y (66, 43):** no dicen de qué mapa.
- **Niveles que no coinciden con Method:** *Lost Tablets*, *Agmond's Fate* y
  *Reagent Run* de la Alianza.
- **Faltan los pasos** de *The Platinum Discs* y *Power Stones* (2418).
- **Coordenadas que faltan:** Theldurin the Lost, Ghak Healtouch, Prospector
  Ironband, Jarkal Mossmeld, Patrick Garrett, Dran Droffers.

### Cuevas de los Lamentos

- **Nivel de *Leaders of the Fang*:** 10 o 15.
- ***In Nightmares*:** el ID es 3369 según la guía RestedXP; todavía no está cargada.
- **Cantidades de *Deviate Hides* y *Smart Drinks*:** no se leyeron textuales en la guía.
- **Coordenadas:** Bigglefuzz, Mebok, Zamah, Nara Wildmane, Hamuul, Tonga y Falla
  Sagewind (arriba de la entrada, en el mapa de Los Baldíos) salen de la guía
  RestedXP, sin comprobar. Faltan Ebru y Nalpak (la guía los da en el mapa de Kalimdor).

### Castillo de Colmillo Oscuro

- Dónde está el **Cuerno de Xelthos** (pícaro).
- Las dos misiones de paladín están en Las Minas de la Muerte.
- **Coordenadas que faltan:** High Executor Hadrec, Dalar
  Dawnweaver, Doan Karhan, Dead Drop.

### Las Mazmorras de Ventormenta

- **Entrada (42, 58):** sin comprobar en el juego.
- **Falta el paso de Baros Alexston:** las fuentes no dan su ID.
- **Niveles que no coinciden con Method:** *The Fury Runs Deep* y *The Stockade Riots*.
- **Coordenadas que faltan:** Guard Berton (Crestagrana), Councilman Millstipe
  (Bosque del Ocaso), Motley Garmason (Los Humedales).

### Cavernas de Brazanegra

- **IDs:** se usaron los de Method y Wowhead Forever (los 789xx de Warcraft Tavern
  dan 404).
- **Entrada (14.5, 14.6):** no dice de qué mapa.
- **Zafiros de Aku'mai:** si están afuera (la guía dice las dos cosas).
- **Coordenadas que faltan:** Dawnwatcher Shaedlass, Dawnwatcher Selgorm, Argent
  Guard Manados, Je'neu Sancrea, Bashana Runetotem.

### Sitio de Excavación: Los Humedales

- **Dorin Songblade:** en (25.6, 46.6) o (30.8, 46.6).
- **Rango de niveles:** 26-33 o 26-32.
- **Inicio de la cadena de Rethiel:** *The Greenwarden* (463), según Method.

### Ciudad de Dalaran

- **Coordenadas en Stormwind** de Andromath ((48.9, 87.7) o (37.6, 81.6)) y
  Shylamiir: no se sabe de qué mapa son.
- Quién baja el **escudo del Fel Ancient**: Fansy Goodbringer o Grindle Firespark.
- **Esclavos elementales en *Dalaran Patrols*:** 12 u 8.
- **Rango de niveles:** 28-35 o 28-34.

### Horado Rajacieno

- **Entrada (49, 95):** no dice de qué mapa.
- Dónde aparece el **Embajador Malcin**.
- Quién suelta el **Pergamino pequeño**: Charlga según la guía de Zahúrda,
  Amnennar según la de Horado.
- **Coordenadas que faltan:** Andrew Brownell, Varimathras, Sutara Plainstalker.

### Gnomeregan

- **IDs:** se usaron los de Method (los 80xxx de Warcraft Tavern dan 404); sin
  comprobar en Wowhead: 2841, 2922, 2924, 2926, 2928, 2929, 2930 y 2962.
- **Entrada (24, 40):** no dice de qué mapa (Dun Morogh usa primero el moderno, 27).
- **Falta la repetible *The Sparklematic 5200!*.**
- **Coordenadas que faltan:** Scooty. Nogg y Sovik salen de la guía RestedXP.

### Zul'Farrak

- **Entrada (39, 20):** no dice de qué mapa.
- La wiki dice que Gahz'rilla **"ya no" pide el mazo**: puede ser un cambio
  posterior a Classic.
- **Coordenadas que faltan:** Yeh'kinya, Tran'rek, Trenton Lighthammer, Tabetha,
  Chief Engineer Bilgewhizzle, Thadius Grimshade.

### Profundidades de Roca Negra

- ***Precarious Predicament*** (4121): sin comprobar que sea requisito de Angerforge.
- **Coordenadas que faltan:** la entrada (Montaña Roca Negra), Yuka Screwspigot,
  Maxwort Uberglint, Cyrus Therepentous, Oralius, Shadowmage Vivian Lagrave,
  Thunderheart, Galamav the Marksman, Thrall, el Cartel de SE BUSCA, Warlord
  Goretooth, Lotwil Veriatus.

### La Masacre: Este

- **Falta la cadena de Isalien:** sin IDs.
- **Coordenadas que faltan:** la entrada (patio central), Azj'Tordin, Rabine
  Saturna, Lorekeeper Lydros, Latronicus Moonspear, Talo Thornhoof.

### La Masacre: Oeste

- **Llave creciente:** si en Forever sigue haciendo falta.
- **Faltan** los libros de clase, la herrería, la cadena de Falrin y la montura de brujo.
- **Coordenadas que faltan:** la entrada (patio central), Scholar Runethorn, Sage Korolusk.

### La Masacre: Norte

- **Faltan *The Gordok Taste Test* y *King of the Gordok*:** los IDs de la wiki dan
  404 en Wowhead Forever.
- **Coordenadas que faltan:** la entrada (patio central).

### Stratholme: Entrada principal

- **Llave Escarlata:** si en Forever hace falta para entrar al Bastión (la wiki solo
  tiene la versión de Cataclysm).
- **Coordenadas que faltan:** la entrada (puerta principal), Smokey LaRue, Duke
  Nicholas Zverenhoff, Artist Renfray, Tirion Fordring, Egan.

### Stratholme: Entrada de servicio

- ***The Flesh Does Not Lie*:** pide 10 o 20 muestras.
- **Requisitos exactos** de Ramstein y de *Dead Man's Plea*.
- **Coordenadas que faltan:** la entrada (Puerta de la Muralla Este), Duke Nicholas
  Zverenhoff, Betina Bigglezink, Leonid Barthalomew the Revered, Anthion Harmon,
  Nathanos Blightcaller.

### Scholomance

- ***Krastinov's Bag*:** ID 5515 o 5383.
- **Requisitos de *Imp Delivery*.**
- **Faltan las misiones de Darkreaver** (paladín y chamán): sin IDs comprobados.
- **Coordenadas que faltan:** la entrada (Isla de Caer Darrow), Betina Bigglezink,
  Gorzeeki Wildeyes, Alchemist Arbington, Weldon Barov, Apothecary Dithers, Alexi Barov.

### El Bancal del Creador

- **Entrada:** (48.1, 6.1) o (56, 12).
- ***Crystalline Elements*:** el color de cada cristal se dedujo del nombre.

### Cumbre de Roca Negra superior

- **Tamaño del grupo en Forever:** la guía dice 10.
- **Quién da *Eitrigg's Wisdom*** y los pasos opcionales 4766 y 4769.
- **Requisitos de *Eye of the Emberseer*.**
- **Coordenadas que faltan:** la entrada (Montaña Roca Negra), Tinkee Steamboil,
  Duke Hydraxis, Marshal Maxwell, Mayara Brightwing, Thrall, Rexxar, Shadowmage
  Vivian Lagrave.

### Cumbre de Roca Negra inferior

- **Invocación de Urok y lugar de Vaelan:** salen de un resumen.
- **Faltan *Hot Fiery Death*** (herrería) y el conjunto 0.5.
- **Coordenadas que faltan:** la entrada (Montaña Roca Negra), Prospector Ironboot,
  Kibler, Ragged John, Helendis Riverhorn, Marshal Maxwell, Warlord Goretooth,
  Galamav the Marksman.

### Bastión Faucenegra

- **Gorn One Eye:** está puesto en Felwood (el Bastión Fauces de Madera está entre
  Frondavil y Cuna del Invierno).
- Quién suelta el **collar de *A Lost Memento***.
- ***The Reliquary of Tyr*:** solo aparece en Method.
- **Coordenadas que faltan:** Knight of Mourning.

### Sima Ígnea

- **Nivel requerido:** 9 según las guías (la wiki de Classic dice 15-16).
- **Coordenadas de Rahauro y Thrall:** son de la wiki de Classic; la guía RestedXP
  las confirma. Varimathras se cambió a la de esa guía.
- *Hidden Enemies*: según la guía RestedXP, Thrall da 5727, 5728 y 5729, y Neeru
  Fireblade da 5730.

### El Templo Sumergido

- **`level`:** es el nivel requerido de la guía; el rango 50-60 de la guía parece
  alto para misiones de nivel 38-50.
- **Misiones de clase:** si tienen facción en Forever.
- **Cadenas largas** (Brohann, Fel'zerul, Muigin/Larion, Yeh'kinya y las de clase):
  solo se explican en el `summary`; faltan los IDs de los pasos intermedios.
- **Coordenadas que faltan:** la entrada (centro del lago), Marvon Rivetseeker,
  Atal'ai Exile, Yeh'kinya, Gregan Brewspewer, Muigin, Angelas Moonbreeze,
  Fel'zerul, Liv Rizzlefix, Larion, Witch Doctor Uzer'i, Torwa Pathfinder, Ogtinc,
  Archmage Xylem, Commander Ashlam Valorfist, Greta Mosshoof, Lord Jorach
  Ravenholdt, Bath'rah the Windwatcher, Impsy, Fallen Hero of the Horde.

## Ideas que el usuario dejó para después

- Mostrar la etiqueta DENTRO / AFUERA / OTRA ZONA en cada paso de una cadena.
- "Marcar siguiente paso" como botón directo (hoy se hace desplegando el paso).
