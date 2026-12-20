# Estado de los datos

Qué dungeons tiene el addon, de dónde salieron sus datos y qué falta comprobar en
el juego. Actualizar al agregar o verificar una dungeon.

## Dungeons cargadas

| Dungeon | Archivo | `key` | Misiones | Fuente principal |
|---------|---------|-------|----------|------------------|
| Las Minas de la Muerte | `Data/Deadmines.lua` | `dm` | 9 | Forever (Warcraft Tavern, Method); comprobada en el juego salvo las de clase |
| Maraudon | `Data/Maraudon.lua` | `mara` | 13 | Guía de Forever basada en Classic (no estaba en la beta) |
| Prisión de Alcaz | `Data/AlcazPrison.lua` | `alcaz` | 9 | Exclusiva de Forever (Warcraft Tavern, warcraft.wiki.gg); Alianza comprobada en el juego |
| El Salón de Señores Feudales | `Data/HallOfThanes.lua` | `thanes` | 5 | Exclusiva de Forever (Warcraft Tavern, Method) |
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
| El Templo Sumergido | `Data/SunkenTemple.lua` | `st` | 18 | Guía de Forever basada en Classic; comprobada en el juego salvo la Horda y las de clase (la de mago sí) |

Están todas las dungeons de la lista de Method y warcraft.wiki.gg (sin raids).

Todo tiene `verified = false`, salvo lo que el usuario comprobó en el juego: las
misiones de Alianza (y las generales) de El Salón de Señores Feudales, Ruinas de
Lordaeron, Prisión de Alcaz y El Templo Sumergido (ahí también la de mago), y las
misiones normales (no las de clase) de Las Minas de la Muerte.

## A tener en cuenta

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
  Coordenadas de esa guía: sin comprobar en el juego. Como también trae ubicaciones
  dentro de las dungeons, no se usa para cambiar lo anotado como DENTRO o AFUERA:
  para eso manda la wiki y lo anotado, salvo que el usuario lo confirme distinto en
  el juego.
- **QuestieDB de Forever** (addon QuestieDB): trae coordenadas de NPCs, nivel real,
  facción y previas de las misiones por ID. Coincide con lo que el usuario vio en el
  juego (Enohar, Ragnar, Falstad, Rhapsody, Brohann y Shoni con el mapa moderno de
  Stormwind, y los niveles de El Templo Sumergido). Sirve para llenar lo que falta; lo
  ya anotado no se cambia sin comprobarlo en el juego.
- **Datos de la Horda:** el usuario juega con la Alianza, así que lo de la Horda
  (NPCs en Orgrimmar, Entrañas, Kargath, etc.) no se puede comprobar en el juego
  por ahora; queda con las fuentes web.

## Pendiente de verificar en el juego

Las coordenadas de NPCs que están **dentro** de una dungeon no hacen falta: solo
se piden las de NPCs y entradas que están afuera, en el mundo.

### General

- **IDs de mapa sin comprobar:** Darkshore 1439, Durotar 1411 y Winterspring 1452
  (de la guía RestedXP). Westfall, Ironforge, Redridge, Elwynn, Ashenvale, Desolace,
  Dustwallow Marsh, Orgrimmar, Moonglade, Silverpine, Undercity, Stranglethorn,
  Hillsbrad y Mulgore todavía prueban primero el ID del mapa moderno y luego el de
  Classic; Dun Morogh, Loch Modan y Tirisfal ya usan solo el comprobado.

### Las Minas de la Muerte

- **Misiones de paladín** (también se usan en Castillo de Colmillo Oscuro, pero
  viven en este archivo porque una misión solo puede estar en una dungeon):
  *The Test of Righteousness*: las 4 piezas que pide vienen de Classic, sin
  confirmar en Forever. La guía RestedXP de Forever no trae esta misión.
- **No se puede comprobar con la Alianza:** *A Moon-Kissed Blade* (paladín de la
  Horda). Sus 4 objetivos (notas de Trevan, madera, lingote y Gema de Kor purificada)
  y las coordenadas de Lumina Windsinger (43.2, 41.0) y Trevan Rol (43.4, 41.1) salen
  de Wowhead Forever y warcraft.wiki.gg; la cadena de *Seeking the Kor Gem* no tiene
  página en la wiki. La guía RestedXP de Forever no trae esta misión.

### Maraudon

- **Rango de niveles:** las guías no coinciden.
- **Cetro de Celebras:** si sigue sirviendo de llave para entrar en Forever.
- **Coordenadas que faltan:** Woodwyrd, Archmage Tervosh, Talendria, Keeper
  Marandis, Uthel'nay, Vark Battlescar, Selendra, Olana Brighthoof.

### Prisión de Alcaz

- **No se puede comprobar con la Alianza:**
  - Los IDs de la Horda: salen solo de la base de datos de Forever que enlaza
    Warcraft Tavern, sin segunda fuente.
  - ***Blood Red Bandanas*** (nivel 48; piden 8 Pañuelos rojo sangre que sueltan los
    guardias de la prisión): está cargada con Eitrigg en Orgrimmar como quien la da,
    pero una fuente dice que la da alguien en el Valle de la Sabiduría.
  - **Cadenas incompletas** (falta quién da algunos pasos): *A Little Payback*
    (pasos 2-3) y *No Orc Left Behind* (pasos 3-4).

### El Salón de Señores Feudales

- **No se puede comprobar con la Alianza:** si la Horda puede hacer *The Restless
  Dead* y *An Ancient Grudge* (Method dice que sí, Warcraft Tavern que no).

### Ruinas de Lordaeron

- **No se puede comprobar con la Alianza:** qué enemigos sueltan las Extremidades
  intactas (*Light's Justice*) y qué completa *A Frightened Request*.

### La Ciudad Anegada

- **Coordenadas de Krazek y Aggro'gosh:** salen de un resumen, no del texto de la guía.
- **Falta *Enemies in the Water*** (95773): las fuentes no dicen sus objetivos.
- **Orden de la cadena de Kin'weelay.**
- **Rango de niveles:** 35-42 o 35-40.

### Zahúrda Rajacieno

- **Falfindel:** si está en Thalanaar o en Tierras Bajas Salvajes.
- **Diario de Lonebrow:** si está en Mil Agujas o en Sierra Espolón.
- **Misiones de guerrero:** faltan los IDs de los pasos previos.
- **Coordenadas que faltan:** Treshala Fallowbrook, Falfindel Waywarder, Auld Stonespire, Varimathras, Thun'grim Firegaze.

### Bastión de Krol'dok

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
- **Coordenadas que faltan:** Magus Olvek,
  Raleigh the Devout, Monika Sengutz, Varimathras, Sage Truthseeker, Parqual
  Fintallas, Tabetha.

### Uldaman

- **Entrada trasera (66, 43):** de Warcraft Tavern, sin comprobar.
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

- **Niveles que no coinciden con Method:** *The Fury Runs Deep* y *The Stockade Riots*.
- **Coordenadas que faltan:** Guard Berton (Crestagrana), Councilman Millstipe
  (Bosque del Ocaso), Motley Garmason (Los Humedales).

### Cavernas de Brazanegra

- **IDs:** se usaron los de Method y Wowhead Forever (los 789xx de Warcraft Tavern
  dan 404).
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

- Dónde aparece el **Embajador Malcin**.
- Quién suelta el **Pergamino pequeño**: Charlga según la guía de Zahúrda,
  Amnennar según la de Horado.
- **Coordenadas que faltan:** Andrew Brownell, Varimathras, Sutara Plainstalker.

### Gnomeregan

- **IDs:** se usaron los de Method (los 80xxx de Warcraft Tavern dan 404); sin
  comprobar en Wowhead: 2841, 2922, 2924, 2926, 2928, 2929, 2930 y 2962.
- **Falta la repetible *The Sparklematic 5200!*.**
- **Coordenadas que faltan:** Scooty. Nogg y Sovik salen de la guía RestedXP.

### Zul'Farrak

- La wiki dice que Gahz'rilla **"ya no" pide el mazo**: puede ser un cambio
  posterior a Classic.
- **Coordenadas que faltan:** Tran'rek, Trenton Lighthammer, Tabetha,
  Chief Engineer Bilgewhizzle, Thadius Grimshade.

### Profundidades de Roca Negra

- **Entrada (29, 64):** aproximada; el usuario no está seguro de que sea esa. QuestieDB
  da (34.9, 83.9) en la Garganta de Fuego y (21, 37.9) en las Estepas Ardientes.
- **Jalinda Sprig:** en (83, 68) según la wiki o (85.4, 70.1) según QuestieDB.
- ***A Taste of Flame* (4023):** si hace falta la cadena *Divine Retribution*. Según
  QuestieDB, Cyrus la da sin ella, y quien la hizo recibe otra versión (4022).
- **Coordenadas de QuestieDB, sin comprobar** (Estepas Ardientes, salvo Yorba): Yuka
  Screwspigot (66.1, 22.0), Maxwort Uberglint (65.2, 23.9), Cyrus Therepentous
  (95.1, 31.6), Oralius (84.6, 68.7) y Yorba Screwspigot (Tanaris 67.0, 24.0).
- **No se puede comprobar con la Alianza** (coordenadas de QuestieDB, salvo Thrall):
  - En Kargath (Tierras Inhóspitas): Shadowmage Vivian Lagrave, Thunderheart, Galamav
    the Marksman, Warlord Goretooth, Lexlort, Hierophant Theodora Mulvadania y los dos
    Carteles de SE BUSCA. Al este de Kargath, Lotwil Veriatus.
  - Grark Lorkrub (Estepas Ardientes), Thrall (Orgrimmar) y Apothecary Zinge (Entrañas).

### La Masacre: Este

- **Falta la cadena de Isalien:** sin IDs.
- **Coordenadas que faltan:** Azj'Tordin, Rabine
  Saturna, Lorekeeper Lydros, Latronicus Moonspear, Talo Thornhoof.

### La Masacre: Oeste

- **Llave creciente:** si en Forever sigue haciendo falta.
- **Faltan** los libros de clase, la herrería, la cadena de Falrin y la montura de brujo.
- **Coordenadas que faltan:** Scholar Runethorn, Sage Korolusk.

### La Masacre: Norte

- **Faltan *The Gordok Taste Test* y *King of the Gordok*:** los IDs de la wiki dan
  404 en Wowhead Forever.

### Stratholme: Entrada principal

- **Llave Escarlata:** si en Forever hace falta para entrar al Bastión (la wiki solo
  tiene la versión de Cataclysm).
- **Coordenadas que faltan:** Smokey LaRue, Duke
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
- **Coordenadas que faltan:** Betina Bigglezink,
  Gorzeeki Wildeyes, Alchemist Arbington, Weldon Barov, Apothecary Dithers, Alexi Barov.

### El Bancal del Creador

- ***Crystalline Elements*:** el color de cada cristal se dedujo del nombre.

### Cumbre de Roca Negra superior

- **Tamaño del grupo en Forever:** la guía dice 10.
- **Quién da *Eitrigg's Wisdom*** y los pasos opcionales 4766 y 4769.
- **Requisitos de *Eye of the Emberseer*.**
- **Coordenadas que faltan:** Tinkee Steamboil,
  Duke Hydraxis, Marshal Maxwell, Mayara Brightwing, Thrall, Rexxar, Shadowmage
  Vivian Lagrave.

### Cumbre de Roca Negra inferior

- **Invocación de Urok y lugar de Vaelan:** salen de un resumen.
- **Faltan *Hot Fiery Death*** (herrería) y el conjunto 0.5.
- **Coordenadas que faltan:** Prospector Ironboot,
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

### El Templo Sumergido

- **`level`:** falta el nivel de la misión (está el requerido) en las de clase, salvo
  la de mago.
- **Misiones de clase:** si tienen facción en Forever.
- **Cadenas largas** (Fel'zerul, Larion/Muigin y las de clase, salvo la de mago):
  solo se explican en el `summary`; faltan los IDs de los pasos intermedios.
- **Coordenada de warcraft.wiki.gg (Classic), sin comprobar:** Impsy (Felwood 48, 73).
- **Coordenadas que faltan** (la wiki no las da; dónde buscar):
  - Torwa Pathfinder: Un'Goro, al pie de la rampa que sube a Tanaris.
  - Ogtinc: en un acantilado sobre las Ruinas de Eldarath, Azshara, al sureste del
    Bastión Fauces de Madera.
  - Commander Ashlam Valorfist: Campamento del Orvallo, Tierras de la Peste del Oeste.
  - Greta Mosshoof: Santuario Esmeralda, Frondavil.
  - Lord Jorach Ravenholdt: Castillo de Ravenholdt, Montañas de Alterac (la wiki solo
    da coordenadas del mapa posterior a Cataclysm, que no sirven aquí).
- **No se puede comprobar con la Alianza:**
  - Nivel de la misión de The Temple of Atal'Hakkar (1445) y Zapper Fuel.
  - Witch Doctor Uzer'i: Campamento Mojache, Feralas (la wiki da 74.4, 43.4, sin
    comprobar).
  - Fel'zerul: Rocal, Pantano de las Penas.
  - Liv Rizzlefix: Trinquete, Los Baldíos (la wiki da 68, 73, que parece del mapa de
    Los Baldíos del Norte; no se usó).
  - Bath'rah the Windwatcher (misión de chamán): Montañas de Alterac (la wiki solo da
    coordenadas del mapa posterior a Cataclysm).
  - Larion: no aparece en el Refugio del Mariscal junto a Muigin; puede que solo lo
    vea la Horda (da Larion and Muigin, la previa de Zapper Fuel) o que no esté en
    Forever.

## Ideas que el usuario dejó para después

- Mostrar la etiqueta DENTRO / AFUERA / OTRA ZONA en cada paso de una cadena.
- "Marcar siguiente paso" como botón directo (hoy se hace desplegando el paso).
