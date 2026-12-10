# Formato de datos

Cada dungeon vive en su propio archivo dentro de `Data/` y se agrega al `.toc`.
El archivo llama a `ns.RegisterDungeon{ ... }`. Al cargar, `Core.lua` valida los
datos y avisa en el chat si falta algo.

## Dungeon

| Campo       | Tipo     | Descripción |
|-------------|----------|-------------|
| `key`       | texto    | Clave corta y única, se usa en `/da <key>` (ej. `"dm"`) |
| `name`      | texto    | Nombre visible |
| `aliases`   | lista    | Otros nombres aceptados por `/da` (en minúsculas) |
| `minLevel`, `maxLevel` | número | Rango de niveles recomendado |
| `entrance`  | lugar    | Zona y coordenadas de la entrada |
| `quests`    | lista    | Misiones (ver abajo) |

## Misión

| Campo        | Tipo    | Descripción |
|--------------|---------|-------------|
| `id`         | número  | ID de la misión en el juego (sirve para saber si ya la completaste) |
| `title`      | texto   | Nombre de respaldo. Si el juego conoce la misión, se muestra el nombre en el idioma del cliente |
| `level`      | número  | Nivel de la misión |
| `faction`    | texto   | `"Alliance"` o `"Horde"`. Sin campo = ambas |
| `classes`    | lista   | Clases que pueden hacerla, en mayúsculas y en inglés (`"PALADIN"`). Sin campo = todas |
| `giver`      | lugar   | NPC que la da |
| `startsFrom` | lugar   | Si empieza con un objeto (`item`) en lugar de un NPC |
| `turnIn`     | lugar   | A quién se entrega, si es distinto de quien la da |
| `prereq`     | lista   | IDs de misiones que hay que completar antes |
| `chain`      | lista   | Toda la cadena en orden, incluida esta misión |
| `chainSteps` | tabla   | Quién da cada paso de la cadena y una nota corta: `[id] = { npc, zone, x, y, note }`. Todo es opcional; si el paso es una misión que el addon ya tiene, se usa su `giver` |
| `objectives` | lista   | Objetivos (ver abajo) |
| `summary`    | texto   | Explicación clara de cómo completarla |
| `verified`   | sí/no   | `true` cuando se comprobó en WoW Forever |

La categoría que se muestra sale de los datos: con `classes` es **Clase**,
con `faction` es **Facción** y, sin ninguno de los dos, **General**.

## Lugar

`{ npc = "Nombre", zone = "Zona", x = 56.3, y = 47.5 }`. Para objetos se usa
`item` en vez de `npc`. Las coordenadas son opcionales; `/da pos` te da las tuyas.

En `giver` y `startsFrom` se puede agregar `where` (los mismos valores que en
los objetivos) para indicar dónde se consigue la misión. Si falta, se calcula:
**DENTRO** si `zone` es el nombre de la dungeon y **OTRA ZONA** en cualquier otro
caso. Úsalo para NPCs que están **afuera**, cerca de la entrada (por ejemplo
Cavindra en Maraudon).

## Objetivo

| Campo   | Descripción |
|---------|-------------|
| `text`  | Qué hay que conseguir o hacer |
| `where` | `"inside"` (dentro), `"outside"` (afuera, cerca de la entrada), `"both"` (el mismo objetivo se consigue dentro o afuera; se muestra [DENTRO] O [AFUERA]) o `"elsewhere"` (otra zona) |
| `hint`  | Pista breve: quién lo suelta, en qué parte exacta |
