# StatsCraft

Rankings de estadísticas para SMP (Minecraft 26.4). Funciona para **todos los jugadores, con o sin OP**.

- Se abre desde el **menú de pausa** / **acciones rápidas**, o con `/trigger statscraft`.
- 146 estadísticas en 11 categorías: Logros, Menas, Minería, Tala, Agricultura, Combate, Muertes, Movimiento, Tiempo, Social y Objetos.
- Al tocar una stat se ve el ranking: `1. [cabeza] Jugador ..... valor`, con el top 3 en oro, plata y bronce, tu fila resaltada y tu puesto al final.
- El ranking incluye a los jugadores desconectados (se registran la primera vez que entran).

## Hitos Secretos
El primer botón del menú, **★ Hitos Secretos**, muestra los hitos de [Secret-Milestones](../Secret-Milestones) que el admin activó desde su panel (**Activar estadística**).

- Cada hito sale como **Hito Secreto #N**, sin el nombre de la recompensa. Se ve qué pide y cuánto lleva cada jugador, pero la meta sale como **???**. Al llegar a la meta sale **✔ Completado**.
- Cuando alguien completa un hito, su meta **se revela para todos** (en dorado, y en cada parte: `12345 / 1000000`). Secret-Milestones avisa en el chat sin decir quién fue.
- En el hito de exploración, con la meta revelada, al pasar el mouse por cada contador se ve **la lista de biomas o estructuras que te faltan** (hasta 30, y *y N más*). En su ranking, al pasar el mouse por la fila de un jugador se ve lo que le falta a él.
- En el hito del arco y en el de las muertes, esa lista (**mobs** o **formas de morir** que faltan, los 30 más fáciles primero) se ve siempre en el ranking, aunque la meta siga en **???**.
- Si pide varias cosas (por ejemplo deepslate, tuff y cada mena), primero se ve una lista con lo que llevas en cada una, y cada una tiene su ranking.
- **Si falta Secret-Milestones:** las demás estadísticas funcionan normal, y el botón muestra un *error de admin* avisando que falta ese datapack. Si está pero no hay ninguno activo, dice que todavía no hay hitos revelados.

## Notas
- **Logros Conseguidos** (primera stat del menú): si está instalado [BlazeandCave's Advancements Pack](https://www.planetminecraft.com/data-pack/blazeandcave-s-advancements-pack/), usa su contador `bac_advancements`. Si no, cuenta los 122 logros vanilla. A diferencia de las demás stats, sí incluye los logros conseguidos antes de instalar StatsCraft.
- Las estadísticas empiezan a contarse **desde que se instala** el datapack. No incluyen lo que se hizo antes.
- Desinstalar: `/function statscraft:uninstall` y después quitar el datapack.

## Agregar o cambiar stats
Edita la lista `STATS` en `tools/generate.py` y ejecuta `python tools/generate.py`.
Ese script regenera `function/gen/*` y `dialog/menu.json`.
