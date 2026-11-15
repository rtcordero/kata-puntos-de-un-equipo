# Kata de los puntos de un equipo con TDD

Es el código del artículo [Kata de los puntos de un equipo: TDD paso a paso en JavaScript](https://rubentejera.com/kata-puntos-de-un-equipo/), que explica cada paso.

Es una kata de nivel inicial: pocas reglas y una sola función. Por eso sirve para ver el ciclo de TDD sin distracciones: un test por regla, el código mínimo para pasarlo y un refactor en cuanto hay algo que ordenar.

Lo que demuestra está en el **historial**: un commit por cada fase del ciclo rojo-verde-refactor, y cada commit falla o pasa exactamente como dice su mensaje.

## La kata

Un equipo de fútbol ha terminado el campeonato. Cada partido es un texto `"x:y"`, con los goles del equipo (`x`) y los del rival (`y`). Hay que sumar los puntos del equipo:

- Si `x > y`, gana: 3 puntos.
- Si `x = y`, empata: 1 punto.
- Si `x < y`, pierde: 0 puntos.

El enunciado original es [Total amount of points](https://www.codewars.com/kata/5bb904724c47249b10000131), en Codewars (8 kyu). Dice que siempre son 10 partidos, con goles de 0 a 4; los tests de este repositorio empiezan con uno solo y añaden un caso de 10 goles para cazar una trampa.

## Cómo ejecutarlo

Necesitas Node.js 24 o posterior (la versión fijada está en `.node-version`). No hay dependencias que instalar.

1. Clona el repositorio y entra en la carpeta.
2. Pasa los tests:

   ```bash
   npm test
   ```

3. Recorre el historial de la kata, del primer paso al último:

   ```bash
   git log --oneline --reverse
   git checkout <commit>   # y npm test en cada paso
   git checkout main       # para volver
   ```

## Qué mirar primero

1. El historial: `git log --reverse --format=%s`. Cada mensaje empieza por su fase, `Rojo:`, `Verde:` o `Refactor:`, y describe el comportamiento del paso. Los dos commits `Test:` son tests que pasaron a la primera.
2. [`puntos.test.js`](puntos.test.js): los 6 tests, que se leen como las reglas de la kata.
3. [`puntos.js`](puntos.js): la implementación final, y cómo creció con `git log -p puntos.js`. El primer verde devuelve siempre 3 a propósito: es lo mínimo para pasar el primer test, y el siguiente lo desmonta.
4. [`scripts/comprobar-historial.sh`](scripts/comprobar-historial.sh): recorre el historial y falla si un commit `Rojo:` pasa, si uno `Verde:`, `Refactor:` o `Test:` no pasa, o si un `Verde:` toca los tests. Comprueba que cada rojo falla, no por qué. La CI lo ejecuta en cada push a `main` y en cada pull request; en local, con `npm run test:historial`.

## Versiones

- Node.js 24.22.2 (`.node-version`). Los tests se han ejecutado también con Node.js 26.13.0, y la CI los pasa en las dos versiones.
- Tests con `node:test` y `node:assert/strict`, sin librerías.

## Cómo se hizo

Desarrollado con el enfoque [IA Limpia](https://rubentejera.com/que-es-la-ia-limpia/): un agente de IA escribe el código siguiendo los pasos del artículo, los tests validan cada paso y el resultado se revisa y se aprueba a mano antes de publicarlo.

El historial reconstruye los pasos del artículo en su mismo orden, para poder recorrerlos uno a uno. Los casos de test, incluido el de `"10:9"`, los fija el artículo y se revisaron a mano; el agente reconstruyó el historial a partir de ellos. La CI comprueba en cada push que cada rojo falla y cada verde y cada refactor pasan (`npm run test:historial`).

## Licencia

[MIT](LICENSE).
