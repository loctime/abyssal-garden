# Deep Ocean (fork de Abyssal Garden, de Diego)

Fork de https://github.com/Noniv/abyssal-garden (autor original: Maksymilian Dendura, licencia MIT).
Fork propio: https://github.com/loctime/abyssal-garden

Remotes: `origin` = fork (loctime), `upstream` = Noniv (original).

## Decisión: fork ahora, repo propio si nos desviamos demasiado

Empezamos como fork para conservar historial, autoría y poder traer mejoras del original.
**Cuando los cambios propios sean tantos que el proyecto ya sea otra cosa, pasar a un repo propio desconectado.**

### Cómo controlarlo (revisar cada vez que se agrega una feature grande)

Señales de que ya toca desvincular:
- Cambiamos el nombre, la identidad o la dirección del proyecto (otro mundo, otro juego, multijugador, gameplay).
- Reescribimos o movimos la mayoría de `source/src/world.js`, `shaders.js` o `main.js`.
- Ya no hacemos `git merge upstream/main` porque daría conflictos en casi todo.
- Las mejoras del original dejaron de servirnos.

Medición rápida: `git fetch upstream && git diff --stat upstream/main | tail -1`. Si los cambios superan ~50% del código en `source/src/`, tratarlo como desvío grande y avisar a Diego.

### Al pasar a repo propio
1. Avisar a Diego y esperar su OK.
2. Crear repo nuevo (sin vínculo de fork) y subir el código.
3. **Conservar `LICENSE` MIT con el copyright de Maksymilian Dendura**; agregar debajo el copyright propio.
4. En el README aclarar "basado en Abyssal Garden de Noniv".
5. Quitar el remote `upstream`.

## Build
`cd source && npm install && npm run build` genera `index.html`. `npm run build:dev` genera `dev.html` (F = vuelo, B = benchmark).

## Qué agregamos sobre el original (Deep Ocean)

- **Renombre:** título, menú, README y package.json. Las claves de localStorage siguen siendo `abyssal`/`abyssalLoad` (no tocarlas: se perdería la calidad guardada). El pie linkea al fork y acredita a Noniv; se sacó el Ko-fi del autor.
- **Medusas venenosas** (`main.js`, bloque "venomous jellyfish"; malla `meshJelly` en `world.js`; shaders `vsJelly`/`fsJelly` en `shaders.js`):
  - 70 (`NJ`) repartidas por el disco de 140 m, siempre en agua abierta. Las primeras 5 forman un grupo fijo frente al punto de vista 6 (`jellyShowcase`; la tecla 6 las reubica).
  - Simulación en CPU cada frame (solo con el menú cerrado) y se suben a un buffer de instancias; se dibujan con blend (translúcidas) después de los peces.
  - Comportamiento: deambulan a 0,8 m/s; si ven al jugador a menos de 15 m (`JELLY_SEE`) lo persiguen a 2,3 m/s con impulso sincronizado al pulso. Lo pierden a más de 26 m, con roca en el medio 2,5 s, o si va rápido (>15 m/s y a más de 11 m). Después 6 s sin detectarlo.
  - Picadura (campana o tentáculos): veneno 6 s, acumulable hasta 14 s. Efecto: **invierte los controles de nado** (WASD, arriba/abajo, joystick táctil); el mouse no cambia. Tinte verde (`#v`) y cartel "POISONED".
  - Animación: pulso de la campana, ondulación de tentáculos y brillo/color rosado en alerta. No se inclinan ni dejan estela ni giran hacia el jugador (pendiente).
- **Controles:** Espacio sube, Ctrl baja (además de E/Q), combinables con WASD.
- **Rendimiento:** tope de 60 fps, 30 con el menú abierto, ~4 sin foco, nada con la ventana oculta (`frame()` en `main.js`). El benchmark (B en `dev.html`) corre sin tope.

## Trampas aprendidas (leer antes de tocar)

- **`sdAt(x,y,z)` (campo de distancias a la roca) está saturado a ±1 m.** En agua abierta vale siempre -1; solo distingue distancias de 0 a 1 m. Cualquier umbral menor a -1 (por ejemplo "5 m de margen") nunca se cumple. Para "agua libre" usar `openAt` (`<= -0.99` en varios puntos).
- **El build minifica el WGSL con regex** (`minWgsl` en `build.mjs`): quita comentarios `//` y espacios. Probar siempre contra `index.html`, no solo contra `build:readable`.
- **Todo el código se concatena en un solo scope** (`quality.js, math.js, shaders.js, world.js, main.js, audio.js`): nombres de `const` globales no pueden repetirse entre archivos.
- **Vista previa sin GPU:** esta PC (la de Claude) no tiene GPU y SwiftShader se cae al generar el mundo. Solo se valida que el WGSL compile (ver cómo en el historial: extraer `W_ANIM`, `createShaderModule` + `getCompilationInfo` en Chromium con `--use-webgpu-adapter=swiftshader`). Lo visual lo prueba Diego.

## Deploy

Producción: https://deepocean.controlapps.ar (Vercel, estático). `scripts/deploy.sh` compila y despliega; necesita `$VERCEL_TOKEN` y un `.deploy-ids` local (ignorado). Los IDs y el DNS están en `CLAUDE.local.md`. No hay deploy automático por push.

## Ideas / hoja de ruta

- Medusas: inclinación hacia donde avanzan, estela, giro hacia el jugador.
- Más criaturas (tiburones, tortugas), zonas (fosa oscura con linterna, ruinas), gameplay (oxígeno, coleccionables), multijugador (ControlGames).
- **Otro mundo (espacio exterior, etc.): proyecto aparte, repo propio.** Ver la decisión arriba: el motor (WebGPU directo, instancias con culling por celdas, resolución dinámica, colisión por SDF, controles, menú, carga) se reutiliza copiándolo; el contenido submarino (kelp, agua, niebla, rayos de luz, causticas, audio) hay que reescribirlo. Deep Ocean sigue como fork.
