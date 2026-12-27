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
| `names`     | tabla    | Nombre en otros idiomas: `{ enUS = "Ragefire Chasm" }`. Con el cliente en español se usa `name`; en otro idioma, `names[idioma]` o, si no está, `enUS` |
| `minLevel`, `maxLevel` | número | Rango de niveles recomendado |
| `faction`   | texto    | `"Alliance"` o `"Horde"` si solo una facción puede entrar (ej. Sima Ígnea). Se muestra "Solo Horda"/"Solo Alianza" en la lista. Sin campo = ambas |
| `entrance`  | lugar    | Zona y coordenadas de la entrada. Puede llevar `note`: cómo entrar (ej. qué puerta es cada ala); se muestra en el botón **Cómo entrar** y en `/da <key>` |
| `quests`    | lista    | Misiones (ver abajo) |

## Misión

| Campo        | Tipo    | Descripción |
|--------------|---------|-------------|
| `id`         | número  | ID de la misión en el juego (sirve para saber si ya la completaste) |
| `title`      | texto   | Nombre de respaldo. Si el juego conoce la misión, se muestra el nombre en el idioma del cliente |
| `level`      | número  | Nivel de la misión (no el nivel requerido para tomarla) |
| `faction`    | texto   | `"Alliance"` o `"Horde"`. Sin campo = ambas |
| `classes`    | lista   | Clases que pueden hacerla, en mayúsculas y en inglés (`"PALADIN"`). Sin campo = todas |
| `giver`      | lugar   | NPC que la da |
| `startsFrom` | lugar   | Si empieza con un objeto (`item`) en lugar de un NPC |
| `turnIn`     | lugar   | A quién se entrega, si es distinto de quien la da |
| `prereq`     | lista   | IDs de misiones que hay que completar antes. No tiene sección propia en la ficha: las que no estén en `chain` se muestran al principio de la cadena (sin `chain`, la cadena es las previas y la misión) |
| `chain`      | lista   | Toda la cadena en orden, incluida esta misión. En `prereq` y `chain`, un paso cargado en el addon con `faction` solo se muestra a esa facción: una misión general puede llevar el paso de Alianza y el de Horda |
| `chainSteps` | tabla   | Quién da cada paso de la cadena y una nota corta: `[id] = { npc, zone, x, y, note, faction }`. Todo es opcional; si el paso es una misión que el addon ya tiene, se usa su `giver`. `faction` sirve para un paso que no es misión de la lista: solo lo ve esa facción |
| `objectives` | lista   | Objetivos (ver abajo) |
| `summary`    | texto   | Explicación clara de cómo completarla |
| `verified`   | sí/no   | `true` cuando se comprobó en WoW Forever. Es solo para llevar la cuenta: no se muestra en el juego |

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

## Qué significa cada etiqueta (decidido con el usuario)

| Etiqueta | Valor | Significado |
|----------|-------|-------------|
| 🟢 **[DENTRO]** | `inside` | Dentro de la instancia, después del portal |
| 🟠 **[AFUERA]** | `outside` | Fuera de la instancia pero en la dungeon o junto a la entrada: túneles y cuevas antes del portal, la isla de Alcaz, etc. |
| 🔵 **[OTRA ZONA]** | `elsewhere` | Lejos de la dungeon: otra zona, una ciudad, otro mapa |
| 🟢 **[DENTRO]** O 🟠 **[AFUERA]** | `both` | **Un mismo objetivo** que se consigue en cualquiera de los dos lados; el jugador elige |
| 🟡 **[DENTRO Y AFUERA]** | (calculado) | Solo en el resumen de la lista: la misión tiene **objetivos distintos**, unos solo adentro y otros solo afuera, y hacen falta todos. No es un valor de `where`: sale cuando hay objetivos `inside` y `outside` |

- Si un objetivo tiene una parte afuera y otra adentro (llenar un vial afuera y usarlo
  adentro), se escriben **dos objetivos** separados, no uno con `both`.
- La lista muestra además **dónde se consigue** la misión (`Se consigue:`), calculado
  con `giver.where` o la zona de quien la da (ver "Lugar").

## Reglas al llenar datos

1. **Fuentes de WoW Forever primero.** Buscar la dungeon en
   `warcrafttavern.com/forever/guides/...-quests/`, `method.gg/wow-forever/...` y
   `warcraft.wiki.gg`. Solo usar datos de Classic para lo que Forever no documenta, y
   decirlo en el comentario de cabecera del archivo o en el `summary`.
   - Forever cambió niveles de misión (suelen ser más bajos que en Classic), agregó
     misiones nuevas y cambió cantidades (ej. *Twisted Evils* pide 25 y no 15).
   - Algunas guías de Forever avisan que copiaron Classic (Maraudon no estaba en la beta).
   - Hay dungeons exclusivas de Forever (Prisión de Alcaz) sin datos en Classic.
2. **No inventar coordenadas.** La fuente principal es QuestieDB de Forever: si otra no
   coincide, manda QuestieDB, salvo lo que el usuario vio en el juego. Si ninguna las
   da, dejar `x`/`y` vacíos: la misión queda sin botón de mapa, pero no marca un punto falso. Las guías de Forever
   casi nunca dan coordenadas de NPCs; el usuario las completa con `/da pos`.
3. **`verified = false`** en todo lo que no se haya comprobado en el juego.
4. **Cuando las fuentes no coinciden** (nivel, quién da la misión), elegir una,
   y decir la duda en el `summary`.
5. **Textos en español latam.** `title` va en inglés (el juego lo traduce solo si
   conoce la misión). Nombres de NPCs en inglés, tal como salen en las fuentes.
6. **Cadenas con nombres repetidos** (ej. las 7 partes de *The Defias Brotherhood*)
   necesitan `note` en cada paso de `chainSteps`.
7. **IDs:** usar los de Forever (Warcraft Tavern enlaza su base de datos y suelen
   coincidir con Wowhead Forever). Si una misión ya hecha sale "Disponible" en el
   juego, el ID está mal.
   Si Warcraft Tavern y Method no coinciden, abrir `wowhead.com/forever/quest=<ID>`:
   un 404 significa que ese ID no existe en Forever (pasó en Brazanegra con IDs 789xx).

## Cómo agregar una dungeon

1. Crear `Data/<Nombre>.lua` con un comentario de cabecera: fuentes usadas, qué
   viene de Classic y la ruta de jefes si ayuda a las pistas.
2. Agregar el archivo al final de `DungeonAddon.toc`.
3. Si aparece una zona nueva con coordenadas, agregar su ID de mapa en `ZONE_MAPS`
   de `Modules/Waypoint.lua` (moderno primero, Classic después). Si no se conoce,
   el botón de mapa avisa y el usuario pasa el número con `/da pos`.
4. Revisar sintaxis (LuaJIT está bloqueado por Smart App Control; se usa Python):
   ```
   python -c "import sys; from luaparser import ast; [ast.parse(open(f, encoding='utf-8').read()) or print('OK', f) for f in sys.argv[1:]]" Data/*.lua
   ```
5. Revisar IDs repetidos entre dungeons:
   ```
   grep -ho '^            id = [0-9]*' Data/*.lua | sort | uniq -d
   ```
6. Commit en español y push; el usuario prueba en el juego con `/reload`.
