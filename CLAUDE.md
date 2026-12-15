# DungeonAddon

Addon de WoW Forever (cliente moderno, Lua 5.1) que guía las misiones de cada
dungeon: dónde conseguirlas, cadenas y si los objetivos se hacen dentro o afuera.
Textos para el usuario en **español latinoamericano**.

## Antes de tocar datos

- Leer [docs/FORMATO_DATOS.md](docs/FORMATO_DATOS.md): campos, significado de las
  etiquetas y reglas para llenar datos (fuentes de Forever primero, no inventar
  coordenadas, `verified = false`).
- Leer [docs/ESTADO_DATOS.md](docs/ESTADO_DATOS.md): dungeons cargadas y lo
  pendiente de verificar. Actualizarlo al agregar una dungeon.

## Estructura

- `Core.lua`: registro y validación de datos, estado del jugador, búsqueda, comandos `/da`.
- `UI/MainFrame.lua`: ventana (lista de dungeons, misiones, filtros, ficha, pasos de cadena).
- `UI/Minimap.lua`: botón del minimapa y menú de addons.
- `Modules/Waypoint.lua`: puntos en el mapa; `ZONE_MAPS` con IDs de mapa por zona.
- `Modules/Notify.lua`: aviso al aceptar una misión conocida.
- `Locales/esMX.lua`: todos los textos de la interfaz (la base).
- `Locales/enUS.lua`: los mismos textos en inglés; reemplazan a los de español si
  el cliente no está en español. Una clave nueva va en los dos archivos. Los datos
  de las dungeons siguen solo en español.
- `Data/*.lua`: una dungeon por archivo, listadas en `DungeonAddon.toc`.

## Cómo se trabaja

- No hay Lua local (Smart App Control bloquea LuaJIT): la sintaxis se revisa con
  el paquete de Python `luaparser` (comando en FORMATO_DATOS.md).
- La carpeta del repo está enlazada a la carpeta de addons del juego; el usuario
  prueba con `/reload` y reporta. Ir por pasos pequeños y probables en el juego.
- Commits en español; push a `main`.

## Publicar en CurseForge

- Proyecto 1864788 (`X-Curse-Project-ID` en el `.toc`). La versión del `.toc` es
  `@project-version@`: la pone el empaquetador a partir de la etiqueta.
- Subir una etiqueta `vX.Y.Z` (`git tag v0.3.0` y `git push origin v0.3.0`) dispara
  `.github/workflows/release.yml` (BigWigsMods/packager), que arma el zip y lo sube
  con el secreto `CF_API_KEY`. Los commits sin etiqueta no publican nada.
- `.pkgmeta` excluye `docs/` y `CLAUDE.md` del zip. Publicar solo cuando el usuario lo pida.
