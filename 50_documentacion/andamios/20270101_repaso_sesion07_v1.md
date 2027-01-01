# Repaso de la sesión 7

> **Destino:** `50_documentacion/andamios/20270101_repaso_sesion07_v1.md`
> **Fecha:** 2027-01-01. **Autor:** Área de Monitoreo.
> **Para qué:** dejar escrito lo que la sesión cerró, lo que sigue abierto y lo que el traspaso v06 tiene que recoger.

---

## 1. Evaluación del encargo `20270101_sitio_veraz_citas_estables`

**El producto quedó donde la ficha decía.** El sitio muestra tipo, estado y avisos de cada norma, las citas publicadas están protegidas y todo sigue la guía de estilo gráfico.

| Qué se comprobó | Resultado |
|---|---|
| Log completo | 9 de 9 tareas, 5 de 5 invariantes, sin dudas ni errores, y todas las mediciones con lo esperado |
| Lo publicado contra lo que se probó antes | Idéntico, salvo la fecha en `CLAUDE.md`, como estaba previsto |
| GitHub Actions | La construcción y el despliegue terminaron bien, con las cinco pruebas nuevas |
| Sitio en línea | Las 47 páginas son las que se probaron: solo cambia el nombre de un archivo de estilo de Quarto |
| Advertencia R-08, enlace a la Ley 21.827 | Resuelta: abierto en el navegador, lleva a esa ley |

**Para el encargo 5:** al buscar «revisión de mochilas», el Dictamen 65, que está sustituido, sale antes que el 78. Lleva su aviso, pero el orden lo tienen que dar las reglas ya aprobadas.

**Hallazgo del kit** (`50_documentacion/diagnosticos/202612_fundacional/derivados/slep_normativa_convivencia/`, en `herramientas_dev`): resuelto por este encargo, que aplicó la propuesta del `.gitignore` ampliada a las cuatro rutas. Falta que una sesión del kit lo marque.

## 2. Dudas cerradas

| Qué se suponía | Qué lo decidió | Qué cambió |
|---|---|---|
| Los enlaces de Ley Chile abren la versión vigente | La versión que sirve el sitio para cada una de las 11 normas | El del Decreto 315 abría un texto anterior. Se corrigió, y la lista pide mirar la línea «Versión» |
| La Ley 21.719, de datos personales, podía estar vigente | Ley Chile | Rige desde el 15 de octubre de 2027: la postergó la Ley 21.855. Se corrigió el mapa. Cierra la mitad de P9 |
| La Resolución 852 cita 34 fuentes | El capítulo II del PDF oficial | Son 34, pero el mapa tenía 33: faltaba la Resolución 580. El mapa pasa a 110 fuentes, y el alcance Integral, a 107 |
| Las leyes de las tandas siguientes están en Ley Chile | Consulta de 25 leyes y de los decretos con enlace conocido | Las 25 están, y 8 decretos. Quedan 10 decretos sin enlace, en la lista |
| El plazo de la solicitud es de 20 días hábiles | Ley 20.285, artículo 14 | Es así, y se puede prorrogar por 10. Se agregó |
| La Superintendencia no tiene texto digital de sus circulares | Su biblioteca de archivos y su Buscador Normativo | Confirmado. El borrador digital de la 808 comparte tres cuartos de las palabras con la aprobada: no sirve como reemplazo |
| El artículo 10 de la Ley General de Educación permite medidas inmediatas | El artículo, en Ley Chile | Confirmado. El borrador de la ruta no cambia |
| No se sabía desde qué edad hay responsabilidad penal | Ley 20.084, artículo 3 | Desde los 14 años. Se agregó al borrador de la ruta |
| La búsqueda mensual está programada | La lista de tareas de la cuenta | Sí: Primera corrida el 5 de enero a las 16:55. Lee el mapa, que ya apunta a la lista de documentos |

## 3. Qué encontró el repaso que sirve más adelante

- **Buscador Normativo de la Superintendencia.** Por cada norma lista sus obligaciones, el lugar exacto del texto, la gravedad de incumplirlas y a qué dependencia se aplican. Puede dar al motor la gravedad de cada obligación (encargo 5).
- **Ley Chile entrega cada norma por artículo** a su propia página, con las notas al margen separadas del texto. Conviene pedirlo así al solicitar la clave: evitaría casi todo el encargo 3 en leyes y decretos.
- **La cartilla 4 del Ministerio** (enero de 2026) es una guía de detección, derivación y seguimiento ante vulneración de derechos. Sirve para la tercera ruta.

## 4. Pendientes del traspaso v05, al 1 de enero de 2027

| # | Estado | Detalle |
|---|---|---|
| P1, P2, P12 | Cerrados | Encargo 1 y 2, publicado |
| P3, P11 | Siguen | Son el próximo encargo |
| P4 | Sigue | Espera a P3 y P10. Son 25 textos desde hoy, que en la lista ocupan 29 filas: 28 están descargadas y falta el protocolo de Integra, que no está publicado |
| P5, P6 | Siguen | Sin cambio |
| P7 | Listo para la reunión | `50_documentacion/andamios/20270101_borrador_ruta_violencia_acoso_v1.md`. La versión en Word se entregó en el chat y sale de ese archivo |
| P8 | Sigue | Va como última pregunta de la reunión |
| P9 | A medias | Cerrada la Ley 21.719. La circular de medidas disciplinarias todavía no se dicta |
| P10 | A medias | Hecha la carpeta de casos, fuera del repositorio y conectada con R. Pendientes del titular, como persona natural: las dos solicitudes y la clave de Ley Chile. Faltan las dos fechas de reunión. Las normas de Ley Chile están guardadas y en la lista: 73 archivos sin notas al margen, comprobados contra la versión que dice la lista. Lo de JUNJI también |
| P13, P14, P15, P16 | Siguen | El censo da lo mismo que en la sesión 6: 7 desvíos estructurales y 1 menor |

**Nuevo, P17: once borradores de piezas afirman algo que ya no es cierto.**
Qué se supone: que nadie los va a firmar así. Qué lo decide: que el titular autorice corregirlos. Cómo se mide: `grep` en `20_insumos/curaduria/piezas/borradores/`. Nueve fichas dicen «Vigencia: vigente» y dos piezas llaman decreto con fuerza de ley al Decreto 315. No se publican, y si alguien firmara una de las fichas, la publicación se detiene.

**Cerrado el mismo día, con la autorización del titular.** Las nueve fichas ya no repiten la vigencia (la dice la página de cada norma) y las cinco menciones dicen «Decreto supremo 315», como el resto de los decretos.

## 5. Lo que no está en el repositorio

- **Los archivos descargados**, en `40_salidas/intermedios/textos_por_cargar/`, en la máquina con macOS. Entran con el encargo 4. La lista maestra tiene el enlace y la huella de cada uno, para volver a bajarlos.
- **La versión en Word del borrador de la ruta.** Se entregó en el chat.

## 6. Después del repaso: la lista maestra

El titular fijó dos reglas el mismo día: la lista maestra va antes que la biblioteca y se mantiene siempre al día, y hay un orden para conseguir cada documento. Quedaron en `CLAUDE.md` §11.5 y en `50_documentacion/activa/50_biblioteca_documentos.md`, que reúne también las ocho propuestas que aprobó después: saltar la consola si el sitio rechaza programas, bajar por navegador en un solo archivo, pedir el original de todo escaneo, revisar cada lunes, devolver a «Pendiente» lo que cambia, aprobar por orden de uso, comprobar la lista en cada publicación y revisar enteros los sitios del Ministerio, la Subsecretaría de Educación Parvularia y JUNJI.

Lo que apareció al armarla:

- **La búsqueda en la Superintendencia estaba incompleta.** El titular preguntó si cubría todas sus secciones, y no: se había elegido por el título. Se recorrieron las 302 entradas de Normativa y las 216 de «Contenidos de interés», y entraron 55 documentos más. El detalle y lo descartado, en `50_documentacion/andamios/20270101_revision_superintendencia_v1.md`.
- **Los otros sitios también tenían más.** La revisión del Ministerio, la Subsecretaría y JUNJI sumó 72 filas y cambió una. El detalle, en `50_documentacion/andamios/20270101_revision_ministerio_junji_v1.md`.
- **Siete normas tienen una segunda versión que puede regir en Costa Central.** La ruta lo explica en su sección 5.
- **El corpus está al día en 12 de las 14 normas que comparte con Ley Chile.** El Decreto 315 y el Estatuto Docente tienen una versión anterior. La Ley 20.370 se reemplaza por el texto refundido.
- **La Resolución 812 del sitio es la oficial.** El archivo que hoy publica la Superintendencia tiene otra huella, pero las 10 páginas son la misma imagen: solo cambian datos internos.
- **Las tareas programadas no podían leer sus fuentes.** La Superintendencia y los sitios del Ministerio cierran la conexión a lo que corre en la nube, y el Diario Oficial la rechaza. Las dos tareas usan ahora el navegador de la aplicación, en el computador del titular, que ya las dejó atadas a él. Comprobado que ese navegador abre la Superintendencia, su listado por fecha y el Diario Oficial.
- **La licencia de Ley Chile no impide usar los textos.** Sus condiciones (sección 9, leídas el 2027-01-01) dicen que los textos legales están fuera del derecho de autor y que la licencia cubre solo los datos complementarios. Exigen citar «Ley Chile, Biblioteca del Congreso Nacional» con la fecha de obtención, y prohíben replicar la base o entrenar modelos sin autorización.
- **Ley Chile entrega el PDF sin notas al margen, y el texto es el mismo.** Se compararon 12 normas que ya están en el sitio. Cinco traían notas (180 en total): las leyes 20.845 y 19.979 y los decretos 24, 453 y 565. En las cinco se compararon las palabras: solo desaparecen las notas y el pie de página. Ninguno de los 73 archivos trae notas en su texto.

## 7. Repaso final, antes del cierre

| Duda | Qué la decidió | Qué cambió |
|---|---|---|
| ¿Hay que separar las notas al margen en el encargo 3? | La comparación de las 12 normas con y sin notas | No hace falta separarlas, pero cambiar el archivo no basta: ver la sección 8 |
| ¿Las tareas programadas podrán leer los sitios? | Abrir la Superintendencia y el Diario Oficial en el navegador de la aplicación | Nada: funciona. La primera corrida, el lunes 4, es la prueba real |
| ¿La carpeta de casos quedó bien? | La comprobación desde R, en la máquina con macOS | Cerrada. Queda por mirar con quién está compartida la carpeta que la contiene |
| ¿Qué mayúscula va después de dos puntos? | La regla R-DOS-PUNTOS de la guía de estilo gráfico | La mayúscula es para los productos (sitio, tablas, piezas). La documentación del proyecto queda fuera de la regla |

**Pendientes del titular:** las dos solicitudes, la clave de Ley Chile, las dos reuniones con convivencia y mirar los permisos de la carpeta en OneDrive.

## 8. Segundo repaso, pedido por el titular

El de la sección 7 quedó corto: afirmaba más de lo que se había medido (error E18) y no corrió las comprobaciones del kit.

| Duda | Qué la decidió | Qué cambió |
|---|---|---|
| ¿Basta cambiar el archivo en el encargo 3? | El proceso corrido en una copia con 14 leyes y decretos sin notas (todos los del sitio, menos la Ley 20.370, que se reemplaza en el encargo 4) | No. Ninguna ancla se mueve y entran 8 artículos que faltaban, pero se pierden 3 relaciones verdaderas que solo decían las notas. La ruta lo explica en la sección 3 |
| ¿El texto sin notas es el mismo en todas las normas? | Las palabras de las 12, una por una | Sí. Siete son idénticas, y en las otras cinco solo faltan las notas y el pie de página |
| ¿Abren los enlaces de la lista maestra? | 188 enlaces, sin contar los 75 de Ley Chile, que no acepta programas | Abren 176. Los otros 12 son de `escolar.mineduc.cl` y `especial.mineduc.cl`, que hoy no responden a nadie, tampoco en el navegador. Los archivos ya están descargados: no cambia nada |
| ¿Hay algo fuera de lugar? | Censo de estructura, inventario de lo versionado y compuerta de cierre del kit | Nada nuevo. El censo da lo mismo que antes (7 desvíos estructurales y 1 menor). La compuerta pasa 7 de 10: fallan los cambios sin commit y el escáner del día, que resuelve el cierre, y el inventario, que todavía no se exige |
| ¿Algún documento cita un archivo que no existe? | Revisión de las rutas citadas en los documentos vigentes y en los de esta sesión | Solo faltaba decir que los dos anexos de las solicitudes no están en el repositorio. Agregado |
| ¿Son 106 o 107 las fuentes del alcance Integral? | El mapa corregido | 107. La decisión de propósito lo aclara |

**Nuevos pendientes para el traspaso v06:**

- **P18. Lo que solo dicen las notas.** Qué ley modificó cada artículo, y las notas explicativas del Decreto 453. Se resuelve dentro del encargo 3.
- **P19. Vigencia de dos textos de la primera carga.** El Dictamen 75 y la Resolución Exenta 707 siguen «Sin confirmar». Qué lo decide: una norma posterior que los cite o los derogue. Con qué se mide: la sección de Normativa de la Superintendencia y los textos de 2026, que son escaneos y hay que leer. Va antes del encargo 4.
