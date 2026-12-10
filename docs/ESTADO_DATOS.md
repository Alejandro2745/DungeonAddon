# Estado de los datos

Qué dungeons tiene el addon, de dónde salieron sus datos y qué falta comprobar en
el juego. Actualizar al agregar o verificar una dungeon.

## Dungeons cargadas

| Dungeon | Archivo | `key` | Misiones | Fuente principal |
|---------|---------|-------|----------|------------------|
| Las Minas de la Muerte | `Data/Deadmines.lua` | `dm` | 9 | Forever (Warcraft Tavern, Method); coordenadas de Classic |
| Maraudon | `Data/Maraudon.lua` | `mara` | 13 | Guía de Forever basada en Classic (no estaba en la beta) |
| Prisión de Alcaz | `Data/AlcazPrison.lua` | `alcaz` | 9 | Exclusiva de Forever (Warcraft Tavern, warcraft.wiki.gg) |

Todo tiene `verified = false`.

## Pendiente de verificar en el juego

- **Stormwind:** la guía de Forever pone a Mathias Shaw en (78.4, 70.7), que es el
  mapa **moderno** de Stormwind. Las coordenadas de Classic de Wilder Thistlenettle,
  Shoni the Shilent y Baros Alexston probablemente estén mal.
- **Mapas sin ID conocido:** Dalaran (Archmage Lan'dalock). El botón de mapa avisa.
- **Sin coordenadas:** Talendria, Keeper Marandis, Vark Battlescar, Selendra,
  Archmage Tervosh, Uthel'nay, Wiley the Black, Traidor Defias, Alba Fairmoon,
  Woodwyrd, Olana Brighthoof, Lumina Windsinger.
- **Cadenas incompletas** (pasos sin quién los da): Destruction in Deadmines
  (pasos 2-6), A Little Payback (pasos 2-3), No Orc Left Behind (pasos 3-4).
- **IDs de memoria / sin segunda fuente:** IDs de la Prisión de Alcaz (base de datos
  de Forever enlazada por Warcraft Tavern).
- **Dudas abiertas:**
  - Nivel de *Destruction in Deadmines* (9, 14 o 18 según la guía).
  - Quién da *Blood Red Bandanas* (Eitrigg o alguien en el Valle de la Sabiduría).
  - Objetivos de *A Moon-Kissed Blade* (solo se confirma la madera de Deadmines).
  - Las 4 piezas de *The Test of Righteousness* vienen de Classic.
  - Si el *Cetro de Celebras* sigue sirviendo de llave en Forever.
  - Rango de niveles de Maraudon (las guías no coinciden).
  - Número de interfaz del `.toc` (16001, según una guía; el addon carga).

## Ideas que el usuario dejó para después

- Mostrar la etiqueta DENTRO / AFUERA / OTRA ZONA en cada paso de una cadena.
- "Marcar siguiente paso" como botón directo (hoy se hace desplegando el paso).
