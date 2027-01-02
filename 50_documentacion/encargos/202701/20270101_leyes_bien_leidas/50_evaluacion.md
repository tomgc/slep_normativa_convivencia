# Evaluación: leyes bien leídas, al día y bien atribuidas

(fuente: `50_documentacion/encargos/202701/20270101_leyes_bien_leidas/50_log.md` leído completo, 587 líneas)

Sesión redactora 8, 2027-01-01. La meta se cumplió: nueve tareas de nueve, cinco invariantes en PASA, FASE R en APROBADO CON ADVERTENCIAS con dos, ninguna intervención y 13 minutos, lo estimado (fuente: ficha del log). **Veredicto: integrado y publicado.** El producto quedó donde la propuesta decía, salvo el Decreto 315, que se corrigió antes de publicar.

**Lo que esta sesión volvió a comprobar:**

| afirmación del log | cómo se comprobó | resultado |
|---|---|---|
| Se instaló lo que se había probado | Los nueve commits contra la copia de la redacción, archivo por archivo | Iguales |
| Ninguna cita publicada se pierde | Las páginas en línea contra las 848 direcciones anteriores y las 1616 de ahora | 0 perdidas |
| El sitio en línea es el probado | Las 56 páginas publicadas contra las de la copia | El mismo contenido |
| El proceso es reproducible | `run_all(to = 33)` en otra copia, otro sistema y otra versión de R | 0 archivos distintos |
| Las 83 mediciones dieron lo pedido | Lectura del log | Sí. En una, el valor esperado quedó mal copiado en el log |

**Las dos dudas del log, cerradas:**

- **El ensayo del envío no corrió,** porque la consola negó el permiso. El mismo control corrió al publicar. Negó también el primer envío, y el titular lo aprobó a mano; desde entonces el mensaje que publica lleva la autorización escrita en su primera línea, y pasa.
- **El Decreto 315 mostraba un requisito vencido** y solo lo decía la ficha plegada. El titular aprobó un aviso antes del texto de los artículos 10 y 11.

**Lo que el encargo no vio,** y es de la redacción: el mismo defecto del Decreto 315 estaba en otras normas. Lo encontraron los repasos siguientes, y se publicaron 17 avisos más en artículos y uno en los Dictámenes 52 y 77 (`registro_errores_sesion08.md`, E9, E12, E14 y E15).

**Lo que esta evaluación no dice:** no se probó el sitio en un teléfono real, y la corrida usó un esfuerzo mayor que el declarado, así que su duración no sirve para calibrar ese nivel.

## Tabla de la evaluación

El registro del log trae una fila, de origen `entorno`, y su origen y su tipo son correctos. No hay nada que corregir.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
