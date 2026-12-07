# Abyssal Garden (fork de Diego)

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
