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
  ya anotado no se cambia sin comprobarlo en el juego. De ahí salen el nivel de todas las
  misiones (salvo las ya comprobadas) y las coordenadas que faltaban.
- **Datos de la Horda:** el usuario juega con la Alianza, así que lo de la Horda
  (NPCs en Orgrimmar, Entrañas, Kargath, etc.) no se puede comprobar en el juego
  por ahora; queda con las fuentes web.

## Pendiente de verificar en el juego

Está separado en tres partes: lo que puede comprobar el usuario ahora (Alianza, mago),
lo que solo ve la Horda y lo que es de otra clase. Lo comprobado se borra.

Las coordenadas de NPCs que están **dentro** de una dungeon no hacen falta: solo
se piden las de NPCs y entradas que están afuera, en el mundo.

### 1. Para comprobar ahora (Alianza y generales)

**Coordenadas de QuestieDB, por zona:**

| Zona | NPCs |
|------|------|
| Azshara | Duke Hydraxis (79.3, 73.7); Korsa (63.0, 21.4) |
| Badlands | Hammertoe Grez (37.9, 10.6); Prospector Ryedol (53.4, 43.4); Theldurin the Lost (51.2, 76.8) |
| Blasted Lands | Thadius Grimshade (66.9, 19.5) |
| Burning Steppes | Cyrus Therepentous (95.1, 31.6); Helendis Riverhorn (85.8, 69.0); Kibler (65.9, 21.9); Marshal Maxwell (84.7, 69.0); Maxwort Uberglint (65.2, 23.9); Mayara Brightwing (84.8, 69.1); Oralius (84.6, 68.7); Ragged John (65.0, 23.8); Tinkee Steamboil (65.2, 24.0); Yuka Screwspigot (66.1, 22.0) |
| Dalaran | Magus Olvek (9.5, 62.2) |
| Darnassus | Argent Guard Manados (55.2, 24.0); Dawnwatcher Selgorm (56.2, 24.4); Dawnwatcher Shaedlass (55.4, 25.0); Treshala Fallowbrook (69.5, 67.8) |
| Desolace | Cavindra (31.9, 63.8); Keeper Marandis (63.8, 10.7); Talendria (68.5, 8.9) |
| Duskwood | Councilman Millstipe (71.9, 47.8) |
| Dustwallow Marsh | Archmage Tervosh (66.4, 49.3); Tabetha (46.1, 57.1) |
| Eastern Plaguelands | Anthion Harmon (26.1, 11.3); Betina Bigglezink (71.7, 49.9); Caretaker Alen (69.9, 53.7); Duke Nicholas Zverenhoff (71.6, 50.1); Egan (11.4, 26.6); Leonid Barthalomew the Revered (71.9, 48.3); Smokey LaRue (70.9, 48.4); Tirion Fordring (5.2, 35.6) |
| Felwood | Gorn One Eye (65.2, 2.7) |
| Feralas | Azj'Tordin (76.9, 37.4); Falfindel Waywarder (89.6, 46.6); Latronicus Moonspear (30.4, 46.2); Scholar Runethorn (31.7, 43.5) |
| Hillsbrad Foothills | Raleigh the Devout (51.5, 58.4) |
| Loch Modan | Ghak Healtouch (37.1, 49.4); Prospector Ironband (65.9, 65.6) |
| Moonglade | Rabine Saturna (51.7, 45.1) |
| Redridge | Guard Berton (21.2, 46.6) |
| Shen'dralas | Mithera (53.3, 76.0); Woodwyrd (69.7, 71.8) |
| Silverpine Forest | Image of Archmage Modera (68.6, 45.1) |
| Stormwind | Brother Crowley (52.6, 43.2) |
| Stranglethorn Vale | Scooty (27.6, 77.5) |
| Tanaris | Chief Engineer Bilgewhizzle (52.5, 28.5); Krinkle Goodsteel (51.5, 28.8); Prospector Ironboot (66.9, 24.0); Tran'rek (51.6, 26.8); Trenton Lighthammer (51.4, 28.8); Yorba Screwspigot (67.0, 24.0) |
| The Barrens | Ebru (46.0, 35.7); Myriam Moonsinger (49.0, 94.9); Nalpak (46.0, 35.7) |
| Thousand Needles | Diario de Henrig Lonebrow (31.3, 28.1); Magus Tirth (78.3, 75.7); Wizzle Brassbolts (78.1, 77.1) |
| Western Plaguelands | Alchemist Arbington (42.7, 83.8); Artist Renfray (65.8, 75.4); Commander Ashlam Valorfist (42.7, 84.0); Eva Sarkhoff (70.2, 73.7); Magistrate Marduke (70.6, 74.1); Weldon Barov (43.5, 83.7) |
| Wetlands | Motley Garmason (49.7, 18.2) |
| Winterspring | Felnok Steelspring (61.6, 38.6) |

**Coordenadas que no coinciden** (la anotada y la de QuestieDB):

| NPC | Zona | Anotada | QuestieDB |
|-----|------|---------|-----------|
| Jalinda Sprig (Profundidades) | Burning Steppes | (83, 68) | (85.4, 70.1) |
| Nikova Raskol (Mazmorras) | Stormwind | (73.2, 55.4) | (76.4, 63.7) |
| Courier Hammerfall (La Masacre: Este) | Ironforge | (57.0, 12.3) | (55.9, 81.4) |
| Centauro Paria (Maraudon) | Desolace | (45, 86) | (50.4, 86.7) |
| Gatekeeper Rageroar (Faucenegra) | Azshara | (42.1, 20.2) | (38.3, 32.1) |
| Entrada de Profundidades de Roca Negra | Searing Gorge | (29, 64) | (34.9, 83.9) |

**Dudas por dungeon:**

- **General:** IDs de mapa de Winterspring (1452), Darkshore (1439) y Shen'dralas
  (2652), la zona nueva de Woodwyrd y Mithera.
- **Nivel de misiones ya comprobadas:** tienen el nivel requerido y QuestieDB da el de
  la misión. Prisión de Alcaz: las 5 son 53 (aquí 48). Las Minas de la Muerte: 214 es
  17, 168 es 18, 167 y 2040 son 20, 166 y 373 son 22. El Salón de Señores Feudales:
  96394, 96395 y 96403 son 15; 96393 y 98423 son 16.
- **Maraudon:** rango de niveles (las guías no coinciden) y si el Cetro de Celebras
  sigue sirviendo de llave.
- **La Ciudad Anegada:** rango de niveles, 35-42 o 35-40.
- **Bastión de Krol'dok:** rango de niveles, 40-45 o 40-47; en qué parte de adentro
  está Zalfan Moonshadow.
- **Monasterio Escarlata:** orden de las 4 puertas (de izquierda a derecha: Cementerio,
  Catedral, Armería, Biblioteca).
- **Uldaman:** entrada trasera (66, 43), de Warcraft Tavern; pasos de *The Platinum
  Discs*.
- **Sitio de Excavación:** rango de niveles, 26-33 o 26-32.
- **Ciudad de Dalaran:** quién baja el escudo del Fel Ancient (Fansy Goodbringer o
  Grindle Firespark); rango de niveles, 28-35 o 28-34.
- **Gnomeregan:** falta la repetible *The Sparklematic 5200!* (2951, 4601 y 4602).
- **Zul'Farrak:** la wiki dice que Gahz'rilla "ya no" pide el mazo.
- **Profundidades de Roca Negra:** si *A Taste of Flame* (4023) necesita la cadena
  *Divine Retribution*; según QuestieDB, Cyrus la da sin ella, y quien la hizo recibe
  otra versión (4022).
- **La Masacre: Este:** falta la cadena de Isalien (sin IDs).
- **La Masacre: Oeste:** si hace falta la Llave creciente; faltan los libros de clase
  (el de mago también), la herrería y la cadena de Falrin.
- **La Masacre: Norte:** faltan *The Gordok Taste Test* (5528 en QuestieDB, sin
  objetivos) y *King of the Gordok*.
- **Stratholme: Entrada principal:** si hace falta la Llave Escarlata para entrar al
  Bastión; si *The Truth Comes Crashing Down* (5262) la da el Duque o empieza con la
  Cabeza de Balnazzar (QuestieDB).
- **Stratholme: Entrada de servicio:** coordenada de la Puerta de la Muralla Este.
- **El Bancal del Creador:** en *Crystalline Elements*, el color de cada cristal se
  dedujo del nombre.
- **Cumbre superior:** tamaño del grupo en Forever (la guía dice 10); paso opcional
  4766, que según QuestieDB da Count Remington Ridgewell (Stormwind 76.9, 47.8).
- **Cumbre inferior:** invocación de Urok y lugar de Vaelan (salen de un resumen);
  faltan *Hot Fiery Death* (5103, herrería) y el conjunto 0.5.
- **Bastión Faucenegra:** quién suelta el collar de *A Lost Memento* (QuestieDB:
  Impaan, los sátiros Legashi y los diablillos).
- **El Templo Sumergido (mago):** quién da *Magecraft* (8250). QuestieDB: Maginor Dumas
  (Stormwind 49.2, 87.8) o Dink (Ironforge 27.2, 8.6).

### 2. Solo Horda (no se puede comprobar con la Alianza)

**Coordenadas de QuestieDB, por zona:**

| Zona | NPCs |
|------|------|
| Ashenvale | Je'neu Sancrea (11.6, 34.3) |
| Badlands | Cartel de SE BUSCA (3.7, 47.4); Cartel de SE BUSCA (3.9, 46.7); Galamav the Marksman (6.0, 47.7); Hierophant Theodora Mulvadania (3.0, 47.8); Jarkal Mossmeld (2.4, 46.1); Lexlort (5.9, 47.6); Lotwil Veriatus (26.0, 44.9); Shadowmage Vivian Lagrave (2.9, 47.8); Thunderheart (3.3, 48.3); Warlord Goretooth (5.8, 47.5) |
| Burning Steppes | Grark Lorkrub (40.2, 34.2) |
| Desolace | Rexxar (55.3, 68.5); Selendra (26.9, 77.7); Vark Battlescar (23.2, 70.3) |
| Durotar | Master Gadrin (56.0, 74.7) |
| Dustwallow Marsh | Nazeer Bloodpike (35.2, 30.7) |
| Eastern Plaguelands | Nathanos Blightcaller (22.2, 63.5) |
| Feralas | Sage Korolusk (74.4, 44.0); Talo Thornhoof (76.2, 43.8) |
| Hillsbrad Foothills | Apothecary Lydon (61.4, 19.1); Monika Sengutz (62.7, 18.9) |
| Mulgore | Olana Brighthoof (32.6, 24.2); Sutara Plainstalker (34.6, 23.0) |
| Orgrimmar | Dran Droffers (59.5, 36.6); Uthel'nay (39.2, 86.3); Warcaller Gorlach (37.7, 75.2) |
| Riverglades | Da'grosh (33.5, 37.9) |
| Silverpine Forest | Dalar Dawnweaver (44.2, 39.8); High Executor Hadrec (43.4, 40.9) |
| Swamp of Sorrows | Fel'zerul (47.9, 54.8) |
| The Barrens | Liv Rizzlefix (62.5, 38.7); Thun'grim Firegaze (57.2, 30.3) |
| Thousand Needles | Dorn Plainstalker (54.0, 41.5) |
| Thunder Bluff | Auld Stonespire (36.0, 59.9); Sage Truthseeker (34.4, 46.9) |
| Tirisfal Glades | Alexi Barov (83.1, 71.6); Apothecary Dithers (83.3, 69.2); High Executor Derrington (83.1, 68.9); Knight of Mourning (17.6, 67.6) |
| Un'Goro Crater | Larion (45.5, 8.7) |
| Undercity | Andrew Brownell (74.1, 33.3); Apothecary Zinge (50.1, 68.0); Parqual Fintallas (57.8, 65.4); Patrick Garrett (62.3, 48.6) |

**Dudas por dungeon:**

- **General:** ID de mapa de Durotar (1411).
- **El Salón de Señores Feudales:** según QuestieDB, *The Restless Dead* es solo de la
  Alianza, y *An Ancient Grudge* e *Important Heirlooms* son de las dos facciones (aquí
  *Important Heirlooms* está como Alianza).
- **Ruinas de Lordaeron:** qué enemigos sueltan las Extremidades intactas (*Light's
  Justice*), qué completa *A Frightened Request* y Morbin Lightbane: (57.8, 88.2) o
  (58.1, 89.5) según QuestieDB.
- **La Ciudad Anegada:** orden de la cadena de Kin'weelay.
- **Cuevas de los Lamentos:** falta *In Nightmares* (3369): la da Falla Sagewind después
  de *The Glowing Shard* y se entrega a Hamuul.
- **Sima Ígnea:** Varimathras en (56.2, 96.2) o (56.3, 92.2) según QuestieDB.
- **Scholomance:** quién da *The Key to Scholomance* (5511), Dithers o Derrington
  (QuestieDB).
- **Cumbre superior:** los pasos 6585 y 6601 están con Rexxar; QuestieDB dice Emberstrife
  (Dustwallow Marsh 56.7, 87.7).
- **El Templo Sumergido:** IDs de los pasos de Fel'zerul y de Larion.

### 3. De otra clase

El NPC se puede ver con cualquier personaje, pero la misión solo la ofrece a su clase.

**Coordenadas de QuestieDB, por zona:**

| Zona | NPCs y clase |
|------|--------------|
| Azshara | Ogtinc (42.4, 42.6) — cazador, sacerdote |
| Alterac Mountains | Bath'rah the Windwatcher (80.5, 66.9) — chamán; Lord Jorach Ravenholdt (86.0, 78.9) — pícaro |
| Burning Steppes | Gorzeeki Wildeyes (12.4, 31.6) — brujo |
| Felwood | Greta Mosshoof (51.2, 82.1) — sacerdote |
| Silverpine Forest | Dead Drop (47.1, 71.0) — pícaro |
| The Barrens | Doan Karhan (49.3, 57.2) — brujo |
| Un'Goro Crater | Torwa Pathfinder (71.6, 76.0) — druida |

**Dudas por clase:**

- **Paladín:** *The Test of Righteousness* (las 4 piezas vienen de Classic, sin confirmar);
  *A Moon-Kissed Blade* (Horda): sus 4 objetivos y la cadena de *Seeking the Kor Gem*;
  falta *A Brother In Need* (79946, Monasterio Escarlata) y *Judgment and Redemption*
  (7647, Scholomance).
- **Paladín y guerrero:** *Nostro's Compendium* (7507) quedó solo para ellos, según
  QuestieDB.
- **Guerrero:** pasos previos de *Brutal Armor* (1838, Zahúrda; Horda); la previa directa
  es 1824 según QuestieDB.
- **Pícaro:** dónde está el Cuerno de Xelthos (Colmillo Oscuro); falta *The Eye of
  Bhossca* (78676, Monasterio Escarlata).
- **Brujo:** *Imp Delivery* pide antes 7625 según QuestieDB; falta la montura en La
  Masacre: Oeste; Impsy (El Templo Sumergido) en Felwood (48, 73) según la wiki o
  (41.4, 45.0) según QuestieDB.
- **Chamán:** falta *The Darkreaver Menace* (97169 Alianza; 7668 y 8258 Horda,
  Scholomance).
- **El Templo Sumergido:** si las de clase tienen facción (QuestieDB: 8418 de paladín,
  Alianza; 8413 de chamán, Horda; las demás, ambas) y los pasos intermedios de sus
  cadenas.

## Ideas que el usuario dejó para después

- Mostrar la etiqueta DENTRO / AFUERA / OTRA ZONA en cada paso de una cadena.
- "Marcar siguiente paso" como botón directo (hoy se hace desplegando el paso).
