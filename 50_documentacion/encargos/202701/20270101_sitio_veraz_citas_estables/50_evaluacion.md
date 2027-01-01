# Evaluación: el sitio dice la verdad y ninguna cita se rompe

(fuente: `50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/50_log.md` leído completo, 553 líneas)

Sesión redactora 7, 2027-01-01. La meta se cumplió: nueve tareas de nueve, cinco invariantes en PASA, FASE R en APROBADO CON ADVERTENCIAS con una sola (R-08), ninguna intervención y 7 minutos, contra 25 estimados (fuente: ficha del log). **Veredicto: integrado y publicado, sin nada que rehacer.**

**Lo que esta sesión volvió a comprobar, sobre lo publicado en `c40a858`:**

| afirmación del log | cómo se comprobó | resultado |
|---|---|---|
| Se instaló lo que se había probado | Los archivos publicados contra la copia de la redacción | Iguales, salvo la fecha en `CLAUDE.md`, como estaba previsto |
| La publicación funciona con sus pasos nuevos | La corrida de GitHub Actions | Construcción y despliegue correctos, con las pruebas nuevas. El log no podía probarlo |
| El sitio en línea es el probado | Las 47 páginas publicadas contra las de la copia | Iguales: solo cambia el nombre de un archivo de estilo de Quarto |
| R-08: no se sabía si el enlace lleva a la Ley 21.827 | Abierto en un navegador | Lleva a esa ley. Cerrada |
| El proceso es reproducible | `run_all(to = 33)` en otra copia, otro sistema y otra versión de R | 0 archivos distintos |

**Lo que hay que saber del log:**

- **El tiempo estimado quedó largo.** Los cambios viajaron como parches ya probados, y quien ejecuta los instaló y midió. La estimación de un encargo así no debería salir de encargos donde el código se escribe durante la corrida.
- **El orden del buscador no cambió, y no era parte de la meta.** Al buscar «revisión de mochilas», el Dictamen 65, que está sustituido, sale antes que el 78. Lleva su aviso. El orden lo dan las reglas ya aprobadas, en el encargo 5.

**Lo que esta evaluación no dice:** no se probó el sitio en un teléfono real, solo en un navegador a 390 píxeles de ancho.

## Tabla de la evaluación

El registro de errores del log no trae filas, y no hay origen ni tipo que corregir.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
