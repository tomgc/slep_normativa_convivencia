# Traspaso de cierre v07: slep_normativa_convivencia

## 1. Identificación

- **Proyecto:** `slep_normativa_convivencia`, motor de búsqueda para la asesoría en convivencia educativa.
- **Versión del traspaso:** v07. **Sesión:** 8. **Fecha de cierre:** 2027-01-01.
- **Foco:** que las leyes del sitio estén al día, bien leídas y bien atribuidas, y que avisen cuando algo todavía no se exige, dejó de regir o quedó superado.
- **Entorno:** estacion_macos. R 4.5.2 y Quarto 1.9.38 fijados en la integración continua, con los paquetes de R de fecha fija.
- **Normativos vigentes, con su encabezado transcrito:** `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y` (POLITICA) y `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo` (SETTINGS). Protocolo de encargos: v1.21, en `encargos_autonomos/` del kit.
- **`main` previo al commit de cierre:** `2676e49` (fuente: `git log`, esta sesión).
- **Archivos principales de la sesión:** el encargo `50_documentacion/encargos/202701/20270101_leyes_bien_leidas/` y lo que publicó; `20_insumos/curaduria/metadatos_curados.json`; las decisiones `20270101_decision_leyes_al_dia.md` y `20270101_decision_circulares_orientaciones.md`, en `50_documentacion/activa/decisiones/`; `50_documentacion/activa/50_lista_maestra_documentos.csv`, `50_biblioteca_documentos.md` y `50_ruta_desarrollo.md`, en la misma carpeta `activa/`; y, en `50_documentacion/andamios/`, `20270101_brief_circulares_protocolos_v1.md`, `20270101_verificacion_normativa_v1.md`, `20270101_propuesta_avisos_plazos_v1.md`, `20270101_repaso_sesion08_v1.md` y `registro_errores_sesion08.md`.

## 2. Resumen ejecutivo

La sesión partió con el encargo 3 como foco y el titular lo amplió a un megaencargo de leyes. Se ejecutó sin intervención y quedó publicado: 34 normas sin notas ajenas dentro del texto, con su versión, con qué ley cambió cada artículo y con los dos textos cuando en los Servicios Locales rige otro. Al evaluarlo apareció un requisito vencido mostrado como vigente, y de ahí salieron tres tandas de avisos, la primera publicada junto con el encargo: hoy 19 artículos y los Dictámenes 52 y 77 avisan antes de su texto si algo tiene plazo, dejó de regir o quedó superado. El titular pidió comprobar todo otra vez antes de cerrar: se confirmó casi todo y se corrigió lo que no estaba bien. Después eligió el encargo siguiente, las circulares y los protocolos de las cuatro rutas, y tomó sus decisiones. Ese encargo está preparado, pero no redactado. El proyecto va adelantado respecto de su calendario.

## 3. Estado al cierre

**Funciona.** El sitio está publicado con 34 normas y 1565 segmentos (fuente: recuento en R, esta sesión). Las 1616 direcciones publicadas resuelven y ninguna de las 848 anteriores se perdió (fuente: comprobación del sitio en línea, esta sesión). Las pruebas de `tests/` dan 0 fallas y el buscador resuelve 8 de 10 consultas históricas (fuente: corrida de `tests/`, esta sesión). `run_all(to = 33)` da 0 diferencias en otra máquina y otra versión de R (fuente: corrida en una copia, esta sesión). La lista maestra tiene 280 filas, 273 con su archivo descargado (fuente: recuento en R, esta sesión).

**No funciona.**

- El buscador no pone primero la respuesta esperada, y con más textos varias bajaron de lugar: «se puede suspender al alumno» pasó del 8 al 23 (fuente: log del encargo). El orden es del encargo 5.
- 48 artículos de 11 leyes muestran lo que cambiaron en otra norma el día en que se dictaron, sin decir que pudo cambiar después (fuente: recuento en R, esta sesión). El Decreto 24 dice que el Consejo Escolar es solo de los establecimientos subvencionados. Lo corrige el encargo siguiente; la ley que rige sí está en el sitio.
- Faltan las circulares y los protocolos de las cuatro rutas (P4). Tres documentos del sitio están incompletos y lo dicen: la lámina de la 586 y la 193, que corrige P4, y el extracto de la 181, que se reemplaza en la segunda tanda (fuente: lista maestra, filas D109, D110 y D045).

**Delta respecto de v06.** De 25 a 34 normas. Los encargos 3 y una parte del 4 están cerrados. Las notas al margen salieron del texto, todo encabezado de artículo tiene ancla y las leyes dicen «Vigente» con su versión, comprobada en Ley Chile.

## 4. Registro detallado de cambios

### 4.1 Encargo «leyes bien leídas, al día y bien atribuidas»
- **Archivos:** expediente `50_documentacion/encargos/202701/20270101_leyes_bien_leidas/` y sus nueve commits, de `77a7106` a `804725c`. **Categoría:** corpus_insumos.
- **Qué:** 14 leyes y decretos cambiados por su archivo sin notas; nueve textos nuevos; qué ley modificó cada artículo, guardado como dato antes de cambiar el archivo; a qué norma pertenece cada artículo transcrito; «Vigente» con su versión; y los seis artículos en que los Servicios Locales tienen otro texto.
- **Por qué:** la cita del acoso escolar llevaba a la Ley 21.809, que no es la que se cita, y las notas ajenas se leían como parte de la ley.
- **Verificación:** `50_evaluacion.md` del expediente.
- **Dependencias:** las relaciones pasaron de 557 a 1039, 30 de ellas de modificación (fuente: recuento en R, esta sesión).
- **Tensión:** la Ley 20.370 se conserva como texto histórico, con aviso, porque borrarla rompía citas publicadas.

### 4.2 Avisos del Decreto 315
- **Archivo:** `20_insumos/curaduria/metadatos_curados.json`, commit `d67b001`. **Categoría:** ocr_curaduria.
- **Qué:** los artículos 10 y 11 dicen antes de su texto qué se exige desde 2028 y qué cambió el 1 de enero de 2027.
- **Por qué:** lo marcó la auditoría del encargo; solo lo decía la ficha plegada.

### 4.3 Diez avisos de plazo
- **Archivo:** el mismo, commit `6030f62`. **Categoría:** ocr_curaduria.
- **Qué:** nueve artículos de la Ley General de Educación (10, 13, 16 D a 16 H, 16 J y 25) y el 6 de la Ley de Subvenciones.
- **Verificación:** notas y transitorios leídos en Ley Chile; textos en `20270101_propuesta_avisos_plazos_v1.md`.

### 4.4 Ocho avisos de textos superados
- **Archivo:** el mismo, commit `71f7c41`. **Categoría:** ocr_curaduria.
- **Qué:** los Dictámenes 52 y 77 (un solo documento), las leyes 21.128, 20.845 y 20.536, y cuatro artículos del Estatuto Docente.
- **Por qué:** desde el 1 de julio de 2026 no se puede expulsar sin el informe previo de una comisión, y esos textos no lo decían.

### 4.5 Verificación de normas
- **Archivo:** `50_documentacion/andamios/20270101_verificacion_normativa_v1.md`. **Categoría:** gobernanza_docs.
- **Qué:** vigencia, versión, plazos y aplicación de todo lo afirmado en la sesión, otra vez en la fuente oficial. Dice qué no se puede afirmar y quién lo cierra.

### 4.6 Borrador de la primera ruta
- **Archivo:** `50_documentacion/andamios/20270101_borrador_ruta_violencia_acoso_v1.md`. **Categoría:** contenido_interpretativo.
- **Qué:** suma el informe previo de la comisión, que omitía.

### 4.7 Lista maestra y reglas de la biblioteca
- **Archivos:** `50_lista_maestra_documentos.csv` y `50_biblioteca_documentos.md`, en `50_documentacion/activa/`. **Categoría:** corpus_insumos.
- **Qué:** vigencia del Dictamen 75 y de las resoluciones exentas 707, 594, 651 y 860, con su fuente; fila D280, el manual de transferencia de fondos de JUNJI; y la regla 11, mirar qué cambió cada norma y qué tiene plazo antes de cargarla.

### 4.8 Preparación del encargo siguiente
- **Archivo:** `50_documentacion/andamios/20270101_brief_circulares_protocolos_v1.md`. **Categoría:** gobernanza_docs.
- **Qué:** los 13 documentos, lo que le falta al programa, los textos aprobados, los riesgos y las dos correcciones que sumó el titular.

## 5. Backlog acumulativo

Ver `50_documentacion/activa/backlog_acumulativo.md`. El objetivo del proyecto que abre ese archivo describe el propósito anterior: manda la decisión del 2026-12-31.

## 6. Bugs de la sesión

| Hallazgo | Síntoma | Estado | Dónde |
|---|---|---|---|
| H1, H2 (revisión integral) | Faltaban la Ley 21.827 y las Resoluciones 808 y 852 | Parcial: la ley está; las resoluciones, en P4 | commit `8eb35e3` |
| H3 | Tres normas en versiones anteriores | Resuelto | commits `aa5c9c0` y `8eb35e3` |
| H4 | Notas al margen dentro del texto; artículos sin ancla | Resuelto | commit `aa5c9c0` |
| H6 | Artículos atribuidos a la ley que los modificó | Resuelto | commit `553be03` |
| H7 | Transitorios sin marca | Resuelto | `30_procesamiento/32_segmentar_articulos.R`, en el encargo |
| B1 | El Decreto 315 mostraba como vigente un requisito vencido | Resuelto | commit `d67b001` |
| B2 | Textos con plazo o superados, sin aviso | Resuelto en lo encontrado; quedan los 48 artículos y el Decreto 24 | commits `6030f62` y `71f7c41`; P4 |
| B3 | En una página transcrita, `avisos_articulos` se ignora sin decirlo | Pendiente, con su arreglo probado | `30_procesamiento/34_generar_paginas.R`; P4 |

**Patrón aprendido:** que una norma esté vigente no dice si lo que muestra se puede aplicar hoy. Hay que mirar tres cosas: si rige, si tiene plazo y si otra ley posterior cambió lo que dice.

## 7. Aprendizajes y restricciones descubiertas

- **Un defecto encontrado en un lugar se busca en toda su clase antes de darlo por corregido.** Si se viola, se publica varias veces: esta sesión necesitó tres tandas de avisos.
- **Un recuento por patrón se contrasta con lo que dejó fuera.** El de los artículos que cambian otra norma dio 37 y eran 48, porque diez llevan antes un título.
- **El archivo de Ley Chile no muestra los plazos.** Están en las notas y en la pestaña de versiones de la página, que solo se lee en el navegador.
- **El PDF oficial de una circular suele ser el original.** La Superintendencia no publica el texto refundido: hay que buscar qué resolución la cambió.
- **Un resumen automático no es leer el documento.** Una duda sobre JUNJI se cerró solo al abrir su manual.
- **Un mensaje que publica lleva la autorización escrita en su primera línea.** Sin ella, la consola niega el envío. No vale para `/cierre`, que va solo: su autorización viaja en el paquete.
- **Los avisos con fecha no se retiran solos** (P21).
- **En la carpeta conectada no se corre ningún comando de git que escriba.** Deja archivos de bloqueo que la sesión no puede borrar.

## 8. Decisiones de diseño

| Decisión | Alternativas | Razón | Dónde |
|---|---|---|---|
| El encargo 3 se amplía a un megaencargo de leyes | Solo la lectura de los archivos | Tocan los mismos textos | Ruta, §3 |
| Un artículo con dos textos muestra los dos | Solo el general, o solo el de los Servicios Locales | El sitio es público y sirve a ambos | `20270101_decision_leyes_al_dia.md`, sección 1 |
| De los códigos, una selección que se declara | El código completo | Solo lo que las rutas usan, con enlace al resto | La misma, sección 2 |
| «Vigente» con su versión en las leyes | Dejarlas sin confirmar | Se comprobaron una por una en Ley Chile | La misma, sección 3 |
| Un aviso antes del texto si algo tiene plazo, dejó de regir o quedó superado | Dejarlo en la ficha plegada | Quien llega desde el buscador no abre la ficha | La misma, secciones 4, 5 y 6 |
| Un artículo que cambió otra norma lo dice | No decirlo | Su texto pudo cambiar después | La misma, sección 7 |
| Las orientaciones y los protocolos tienen su tipo y dicen «No es una norma» | Cambiar solo el tipo; dejarlos fuera del buscador | No se pueden citar como obligación | `20270101_decision_circulares_orientaciones.md`, sección 1 |
| La Resolución Exenta 860 avisa arriba y en cada punto que cambió, y la 594 se suma a la carga | Solo arriba; copiar el texto nuevo adentro | La Superintendencia nunca publicó ese texto refundido | La misma, sección 2 |
| El encargo siguiente es circulares y protocolos, y el motor queda en fila | El motor primero | El motor necesita los textos | Ruta, §3 |

Siguen firmadas las reglas de precedencia del buscador, pero tres puntos se vuelven a aprobar antes del encargo 5 (P24).

## 9. Constantes y parámetros

Todas en `10_utils/10_configuracion.R`. Cambiaron con el encargo:

| Constante | Antes | Ahora | Motivo |
|---|---|---|---|
| `TRASPASO_COSTA_CENTRAL` | No existía | Fecha y fuente del traspaso | Los dos textos de un artículo |
| `DECENAS_ARTICULO` | No existía | Ordinales en palabras | Reconocer encabezados como «trigésimo séptimo» |
| `REGEX_SECCION_TRANSITORIA` | Una forma | Varias | Transitorios que no se reconocían |
| `MAX_BLOQUES_FICHA` | En `30_procesamiento/31_extraer_texto.R` | 5, en la configuración | Constante con nombre (P15) |

Los parámetros medidos para el motor, que el encargo 5 necesita, siguen en el §9 del traspaso v05 (`50_documentacion/traspasos/archivo/traspaso_cierre_v05.md`).

## 10. Arquitectura de archivos

Escáner regenerado en este cierre. Carpetas nuevas: `20_insumos/normativa_con_notas/` (los archivos que traían notas) y `20_insumos/normativa_servicio_local/` (los textos de los Servicios Locales). Cinco pruebas nuevas en `tests/`. El censo del kit da lo mismo que en el v06: 7 desvíos estructurales y 1 menor (fuente: `95_censar_estructura.R`, esta sesión). La I10 de la compuerta falla sin ser exigible: `50_documentacion/activa/50_ordenacion_repositorio.md` no existe (P13).

## 11. Pendientes y ruta sugerida

### 11.1 Inventario

Conserva la numeración del v06. Cerrados en la sesión: P3, P11, P18 y P19.

| # | Pendiente | Tipo | Impacto | Depende de | Complejidad | Principios y precauciones | Enfoque | Criterio de éxito |
|---|---|---|---|---|---|---|---|---|
| P4 | Lo que queda del encargo 4: 13 circulares, dictámenes, orientaciones y protocolos, más la línea en los 48 artículos y el aviso del Decreto 24 | Funcionalidad | Alto | Nada | Alta | Nueve tareas, el máximo. Ninguna dirección publicada se mueve, tampoco las 16 de la Resolución 193. Lo escaneado se carga con su rótulo | `50_documentacion/andamios/20270101_brief_circulares_protocolos_v1.md`; protocolo de encargos v1.21 | Los 13 están en el sitio con su tipo y su fuerza, toda orientación dice «No es una norma», la 860 avisa en sus dos puntos y las 1616 direcciones siguen resolviendo |
| P24 | Volver a aprobar tres puntos de las reglas de orden | Funcionalidad | Alto | Titular | Baja | Una decisión a la vez | Ruta, §3, «Antes del encargo 5» | Ninguna regla pone primero un texto que no rige |
| P5 | Encargos 5 y 6: motor y página de orientación | Funcionalidad | Alto | P4 y P24 | Alta | Ninguna conexión después de cargar; solo lo firmado; clase 2, declarada en `CLAUDE.md` §10 | Ruta, §3; parámetros en el §9 del v05 | Tipo correcto entre los tres primeros en 9 de 10 situaciones de convivencia |
| P6 | Encargos 7, 8 y 9: registro, novedades y ensayo | Funcionalidad | Alto | P5 | Media | Ningún caso en el repositorio | Ruta, §3 | Un ensayo con cinco casos ficticios termina sin ayuda |
| P7 | Borrador de la primera ruta, listo para convivencia | Contenido | Alto | Titular | Baja | Sin firma no se publica | `50_documentacion/andamios/20270101_borrador_ruta_violencia_acoso_v1.md`, ya corregido | Vuelve con las correcciones de convivencia |
| P8 | Quién firma por convivencia y con qué forma | Bloqueante de la firma | Alto | Convivencia | Baja | Cambia el contrato de `validado_por` | Última pregunta de la primera reunión | Cargo o acta definidos antes del 1 de febrero |
| P9 | La circular de medidas disciplinarias todavía no se dicta | Documentación | Medio | Superintendencia | Baja | No confundirla con la Resolución 782, derogada | Revisión de cada lunes | Si se dicta, entra a la lista y la ruta de expulsión se revisa |
| P10 | Trámites y reuniones del titular | Documentación | Medio | Titular | Baja | Los lleva él: no se preguntan ni se recuerdan sus fechas | Nada que hacer desde la sesión | Lo informa él |
| P21 | Avisos y textos con fecha | Documentación | Alto | El calendario | Baja | Un aviso vencido engaña tanto como su falta | 1 de abril de 2027: artículos 16 D a 16 H, el 6 de la Ley de Subvenciones y el reglamento interno. 1 de junio de 2027: nueva versión de la Ley 19.968. 1 de enero de 2028: artículo 10 del Decreto 315 | Ese día el aviso se retira o el texto se cambia |
| P22 | Cuatro artículos del Estatuto Docente (18 M, 18 N, 18 Ñ y 18 S) | Documentación | Bajo | Área jurídica | Baja | No tocan la convivencia; el sitio pide confirmarlos | `50_documentacion/andamios/20270101_verificacion_normativa_v1.md`, sección 3 | El aviso se retira o el texto se cambia |
| P23 | La revisión mensual no mira qué documentos supera una ley nueva | Documentación | Medio | Aprobación del titular | Baja | Se cambia en dos lugares: la tarea y `50_busqueda_mensual.md` | Un paso más en la instrucción | Una ley nueva llega con la lista de lo que deja superado |
| P13 | Ordenación del repositorio y bloque 6 de versionado | Deuda técnica | Medio | Después del piloto | Media | No renombrar evidencia congelada | Sesión propia; empieza por las filas de excepción: los PDF del corpus y los siete parches comprimidos del encargo de esta sesión | Censo en cero y 10 de 10 en la compuerta |
| P14 | 22 borradores de piezas sin respuesta escrita; dos enlazan a secciones del Dictamen 78 que no existen | Contenido | Bajo | Informe del piloto | Baja | No publicar sin firma | Decidir si pasan a rutas o se archivan | Cada borrador con destino |
| P15 | Herencias menores: `pagina_pieza()`, `on.exit()` en scripts y los alias repetidos en cada página | Deuda técnica | Bajo | El encargo que toque cada archivo | Baja | Cambio quirúrgico | Resolver al pasar | Ninguna sobrevive al encargo 6 |
| P16 | `registro_errores_sesion05.md` no está en el repositorio | Documentación | Bajo | Titular | Baja | No reconstruirlo de memoria | Si aparece, se deposita en `50_documentacion/andamios/` | Queda versionado o se declara perdido |
| P20 | Documentos sin conseguir y sin urgencia | Contenido | Bajo | Terceros | Baja | Solo fuentes oficiales | Lista maestra, columna «Siguiente paso» | Cada fila con archivo o con su descarte |

**Para el kit, dos cosas que se deciden en su sesión:** el hallazgo de `.gitignore` (diagnóstico `202612_fundacional`, carpeta del proyecto) está resuelto desde la sesión 7 y falta marcarlo; y en un encargo que no publica, el ensayo `git push --dry-run` necesita su autorización escrita, o la consola lo niega.

### 11.2 Evaluación de deuda técnica

- **Zona frágil 1:** los archivos por cargar viven en una sola máquina. La lista guarda su enlace y su huella.
- **Zona frágil 2:** el programa no avisa cuando ignora un dato de curaduría que no sabe mostrar (B3). P4 la corrige para las páginas transcritas; conviene que la corrida se detenga en vez de callar.
- **Zona frágil 3:** el tema se asigna con una sola aparición de una palabra, y hoy hay 898 relaciones por tema compartido (fuente: recuento en R, esta sesión). Se resuelve en el encargo 5.
- **Oportunidad:** el Buscador Normativo de la Superintendencia lista las obligaciones de cada norma con su gravedad. Sirve al encargo 5.

### 11.3 Auditoría de cierre (política 5.6, preguntas «Cierre»)

| # | Pregunta | Respuesta |
|---|---|---|
| 2 | ¿El pipeline corre de cero sin intervención manual? | **Sí.** Completo en cada publicación de GitHub Actions. Cambiar la forma de leer obliga ahora a leer todo de nuevo. |
| 5 | ¿Cada transformación crítica tiene check de validación? | **Sí.** Las pruebas de `tests/` corren antes de publicar. |
| 6 | ¿Los outputs son reproducibles e idempotentes? | **Sí.** 0 diferencias en `40_salidas/datos/`, en otro sistema y otra versión de R. |
| 7 | ¿Decisiones metodológicas como constantes nombradas? | **Sí.** `MAX_BLOQUES_FICHA` pasó a la configuración. |
| 8 | ¿Nombres sin tildes, ñ ni espacios? | **Sí.** 0 en los archivos versionados. |
| 9 | ¿La guarda `asegurar_locale_utf8()` sigue instalada, idéntica a la plantilla, y se la vio actuar? | **Sí.** Idéntica, y actuó en las corridas de esta sesión. |

### 11.4 Salida de la compuerta de dudas

Nueve dudas registradas. Ninguna exige cerrarse antes de terminar la sesión.

| # | `supuesto` | `predicado` | `medicion` |
|---|---|---|---|
| D1 | El motor también corre en un teléfono | En un teléfono de gama media, la primera carga baja de 60 segundos y la consulta de 1 | Abrir la página del encargo 5 en un teléfono |
| D2 | Las respuestas esperadas de las 13 situaciones coinciden con el criterio experto | Convivencia confirma al menos 11 de 13 | Mostrar la tabla de la propuesta del motor en la primera reunión |
| D3 | La interfaz de Ley Chile entrega el texto separado por artículo | La respuesta de la norma 1226950 trae cada artículo como elemento propio | Una solicitud con la clave, desde R |
| D4 | Las dos tareas programadas leen los sitios oficiales en el navegador del computador | Las corridas del 4 y del 5 de enero no declaran sitios sin revisar | Abrir las dos corridas |
| D5 | La carpeta que contiene los casos solo la ve quien corresponde | La lista de personas con acceso no incluye a nadie ajeno al piloto | Abrir sus permisos en la aplicación institucional, antes de guardar el primer caso |
| D6 | Los sitios `escolar.mineduc.cl` y `especial.mineduc.cl` vuelven con las mismas direcciones | Sus 12 enlaces de la lista maestra responden | Abrirlos en el navegador. En este cierre, el segundo no terminó de cargar en 50 segundos |
| D7 | La transcripción en la máquina con macOS alcanza para las 95 páginas escaneadas | En cada documento se reconocen sus títulos numerados y ninguna página queda vacía | `Rscript 00_ocr_documentos.R` sobre los seis archivos, y contar líneas y títulos por página |
| D8 | Las circulares que se van a cargar no describen algo que las leyes 21.809 o 21.827 cambiaron | Ninguna nombra al encargado de convivencia, la expulsión sin informe previo o la prohibición de revisar mochilas como si rigieran | Buscar esos términos en los textos completos de la 586 y la 707 antes de cargarlas. En la 193 y la 812 ya se buscó, sin hallazgos |
| D9 | Los 48 artículos son todos los que cambian otra norma | La lectura de las 11 leyes no encuentra otro | Leer, en cada ley, los artículos que el recuento dejó fuera |

De las ocho del v06: D1 a D4 siguen iguales; D5 quedó cerrada (las pruebas dan lo mismo con los archivos sin notas); D6 es D5; D7 es D6; y D8 quedó cerrada para las normas que están en el sitio (las leyes 20.529 y 20.248 se comparan al cargarlas).

### 11.5 Auditoría de cifras

Omitida por gatillo verificado: `50_documentacion/andamios/logs/auditorias_log.md` no existe (fuente: listado de la carpeta, esta sesión).

### 11.6 Ruta sugerida para la próxima sesión

1. **Redactar el encargo de circulares y protocolos (P4).** Es lo que espera el motor y no depende de nadie. Criterio: el de P4.
2. **Mientras corre, las reglas de orden (P24),** de a una. Criterio: ninguna pone primero un texto que no rige.
3. **El encargo del motor (P5),** en fila.

**Conviene diferir:** ordenación del repositorio (P13), piezas en borrador (P14), documentos sin urgencia (P20) y el Estatuto Docente (P22).

## 12. Instrucciones específicas para la próxima sesión

- ⚠️ NO dar por aplicable lo que muestra una norma solo porque está vigente: mirar si tiene plazo y si una ley posterior cambió lo que dice.
- ⚠️ NO corregir un defecto sin buscarlo en toda su clase, y no publicar hasta haberlo hecho.
- ⚠️ NO comunicar un recuento hecho por patrón sin mirar qué dejó fuera.
- ⚠️ NO dar una fuente por presente por su nombre o su fila en el catálogo: contar las páginas y leer la primera.
- ⚠️ NO presentar como hallazgo algo de un documento sin leer antes su fila y las que nombran a la misma norma en la lista maestra.
- ⚠️ NO llamar completa a una revisión sin compararla con el listado de archivos del sitio.
- ⚠️ NO revisar a mano las 48 páginas transcritas de la Resolución 482: quedó sin efecto.
- ⚠️ NO escribir en `20_insumos/` fuera de la delegación aprobada: encargos 4 y 8, limitados a los 25 textos más la Resolución 594, sus metadatos con fuente, los avisos aprobados y las novedades aprobadas.
- ⚠️ NO escribir código de clase 2 antes de declararlo en `CLAUDE.md` §10.
- ⚠️ NO guardar un caso, ni sus vectores, en el repositorio.
- ⚠️ NO volver a plantear la dirección del sitio ni quién autoriza publicar: el titular avisa cuando haya servidor institucional.
- ⚠️ NO preguntar ni plantear las fechas de las reuniones con convivencia: las ve el titular.
- ⚠️ NO agregar al campo «Autor» nada más que el Área de Monitoreo.
- ⚠️ NO escribir correos ni solicitudes por el titular: los escribe él, como persona natural.
- ⚠️ NO editar `ESTADO.md` con la sesión abierta: lo escribe el cierre.
- ⚠️ NO rodear el rechazo de un sitio ni la regla que impide leer las variables de entorno del titular.
- ⚠️ NO correr en la carpeta conectada un comando de git que escriba, tampoco `git fetch`.
- ✅ ANTES de tocar algo que se vea, leer la guía de estilo gráfico del Área y aprobar una maqueta con el titular.
- ✅ ANTES de emitir un encargo, leer el protocolo vigente del kit y revalidar cada ruta contra el árbol de ese día.
- ✅ ANTES de cargar una circular, comprobar si su texto se selecciona y qué otra resolución la cambió. Si es un escaneo, se carga transcrita y con su rótulo.
- ✅ ANTES de citar una cifra en un encargo, recontarla en R.
- ✅ ANTES de entregar un mensaje que publica, escribir la autorización en su primera línea. La excepción es `/cierre`.
- ⚠️ NO entregar el cierre con nada más que el paquete y la forma fija con `/cierre` solo: ni texto agregado al comando, ni informes, ni correcciones alrededor. Lo que haya que informar va antes, en su propio mensaje.
- 🔒 Cita textual, trazabilidad por insignia, solo derecho chileno, anclas públicas estables, reproducibilidad de `40_salidas/`, firma humana sobre todo lo interpretativo, relaciones derivadas de metadatos, la situación no sale del computador, los casos no entran al repositorio y una noticia nunca funda una orientación.

## 13. Fragmentos de código de referencia

El único patrón nuevo es la forma de un aviso por artículo, en `20_insumos/curaduria/metadatos_curados.json`, dentro de la norma:

```json
"avisos_articulos": {
  "art-unico": {
    "rotulo": "Lo que dice del encargado de convivencia ya no rige",
    "texto": "Desde el 1 de julio de 2026 la figura es el coordinador de convivencia educativa, con un equipo. El texto que rige es el artículo 15 de la Ley General de Educación.",
    "fuentes": [
      {
        "texto": "Ley 21.809, de 2026, artículo 1, número 4",
        "url": "https://www.bcn.cl/leychile/navegar?idNorma=1222799"
      }
    ]
  }
}
```

La clave es el identificador del artículo, y toda fuente lleva su enlace. En una página transcrita todavía no se muestra (B3). Los demás patrones viven en `CLAUDE.md` §11 y en `10_utils/10_curaduria.R`.

## 14. Síntesis para la apertura

- **Dónde quedó:** El sitio tiene 34 normas, con sus leyes al día y bien atribuidas, y avisa antes del texto cuando algo tiene plazo, dejó de regir o quedó superado. El encargo de circulares y protocolos de las cuatro rutas está preparado y con sus decisiones tomadas, pero no redactado. El piloto parte el 3 de marzo de 2027.
- **Foco propuesto:** redactar y auditar el encargo de circulares y protocolos. Criterio de éxito: los 13 documentos en el sitio con su tipo y su fuerza, toda orientación dice «No es una norma», la Resolución Exenta 860 avisa en sus dos puntos, los 48 artículos dicen que cambiaron otra norma y las 1616 direcciones publicadas siguen resolviendo.
- **Acciones al abrir:** (1) leer `50_documentacion/andamios/20270101_brief_circulares_protocolos_v1.md` y las dos decisiones del 2027-01-01; (2) leer las corridas de las tareas programadas del 4 y del 5 de enero, si ya ocurrieron, y contrastar sus cambios con la lista maestra, que ya trae varios; (3) volver a contar los 48 artículos leyéndolos; (4) mostrar al titular dos textos que no ha visto, el aviso del Decreto 24 y el de las orientaciones sobre desregulación; (5) redactar el encargo con el protocolo vigente.
- **Contingencias:**
  - si se dictó la circular de medidas disciplinarias, entonces entra a la lista maestra antes de redactar el encargo.
  - si una tarea programada dice que no pudo leer un sitio, entonces se revisa ese sitio en la sesión.
  - si la transcripción de un escaneo no alcanza la calidad pedida, entonces ese documento sale del encargo y los demás siguen.
  - si el encargo pasa de nueve tareas, entonces los protocolos de JUNJI van en el siguiente.
- **Insumos de la próxima sesión:**
  1. *Normativos (no se adjuntan con el kit o el proyecto conectado):* `POLITICA_PROYECTO.md`, `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`; `SETTINGS_Y_PROMPTS_OPERACIONALES.md`, `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo`.
  2. *Opcionales según el foco:* `CLAUDE.md` del proyecto; protocolo de encargos y su guía, en `encargos_autonomos/` del kit; la guía de estilo gráfico del Área.
  3. *Específicos, se leen del disco:* `traspaso_cierre_v07.md`, `50_documentacion/andamios/20270101_brief_circulares_protocolos_v1.md`, `50_documentacion/activa/decisiones/20270101_decision_leyes_al_dia.md`, `50_documentacion/activa/decisiones/20270101_decision_circulares_orientaciones.md`, `50_documentacion/activa/50_ruta_desarrollo.md`, `50_documentacion/activa/50_lista_maestra_documentos.csv`, `50_documentacion/activa/50_biblioteca_documentos.md` y los archivos de `40_salidas/intermedios/textos_por_cargar/`, que solo están en la máquina con macOS: la próxima sesión necesita esa carpeta conectada.
- **Nota final:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo debajo del mensaje de apertura.

## 15. Errores del asistente

Registro tomado de `50_documentacion/andamios/registro_errores_sesion08.md`.

| # | `momento` | `disparador` | `que_paso` | `regla_violada` | `causa_raiz` | `salvaguarda_presente` | `patron` | `gatillo_observable` | `intentos_previos` | `costo` |
|---|---|---|---|---|---|---|---|---|---|---|
| E1 | Ruta de desarrollo y traspaso v06, criterio del encargo 3 (sesiones 6 y 7) | asistente lo señaló espontáneamente: al abrir la sesión 8 se recontaron en R los encabezados de artículo sin ancla | La ruta pide que «los 107 artículos hoy sin ancla la tengan». Con los 14 archivos ya cambiados siguen sin ancla 158, en seis normas: Decreto 453 (123), Ley 20.845 (18), Estatuto Docente (8), Ley 21.809 (5), Ley 19.979 (2) y Decreto 315 (2) (fuente: recuento en R sobre los textos extraídos en una copia, esta sesión). El cambio de archivo recupera solo 8 | Una cifra que se usa como criterio se recuenta con un programa (CLAUDE.md §9, marcador de fuente) | El conteo de la revisión integral miró tres normas y no todas las que tienen articulado, y la ruta lo tomó como total | CLAUDE.md §9 y traspaso v06 §12 («antes de citar una cifra en un encargo, recontarla en R») | PAT-02, muestra presentada como si cubriera el total | `cifras-datos`: criterio de término copiado de un documento anterior | 1 (E18 de la sesión 7, misma causa) | ninguno: el encargo 3 no se había redactado. El criterio pasa a ser «ningún encabezado de artículo sin ancla» |
| E2 | Apertura de la sesión 8, comprobación del repositorio | asistente lo señaló en el momento: el propio comando avisó que no pudo borrar su archivo de bloqueo | Se corrió `git fetch` en la carpeta conectada, donde la sesión no puede borrar archivos, y quedó `.git/objects/maintenance.lock`. Ese archivo habría frenado el mantenimiento automático de git | La sesión solo lee el repositorio de la máquina (protocolo de encargos §1.4) | `git fetch` parece una lectura, pero escribe en `.git/` | Descripción de la herramienta de la carpeta conectada | PAT-03, sobre los permisos de la carpeta conectada | `comando-entorno`: un comando de git que escribe, corrido en la carpeta conectada | 0 | ninguno: el bloqueo se movió a `.git/stale-maintenance-lock`, vacío y sin efecto, que se puede borrar |
| E3 | Maqueta de la selección del Código Penal, decisión 2 de la sesión 8 | asistente lo señaló espontáneamente: la corrida contó los artículos y no calzó con la maqueta aprobada | La maqueta que aprobó el titular decía que el Código Penal tiene 618 artículos vigentes. Son 626, sin contar los derogados (fuente: recuento de la corrida sobre el PDF cargado, esta sesión) | Una cifra que se comunica sale de un recuento con un medio que sirva para eso (CLAUDE.md §9, marcador de fuente) | El número salió de un conteo hecho en el navegador, con una regla que no reconocía todos los encabezados, y se llevó a la maqueta sin repetirlo con el lector del proyecto | CLAUDE.md §9 | PAT-13, el conteo medía otra cosa que lo que decía | `cifras-datos`: cifra de una maqueta tomada de una fuente distinta del pipeline | 1 (E4 de la sesión 7, misma causa) | ninguno: la página no lleva la cifra escrita a mano, la cuenta cada corrida |
| E4 | Anexo de auditoría del encargo 3, preparación de la entrega | el control automático de la sesión rechazó la escritura | Se redactó el anexo con la segunda ronda ya contada («Ronda 2: BLOQUEA 0, CORREGIR 0, MENOR 0», «Abiertos: 0», «Condición: completa») y con la capa 1 corrida sobre la versión final, antes de que ninguna de las dos hubiera ocurrido. No llegó a guardarse | Un registro dice lo que pasó, no lo que se espera que pase (protocolo de encargos §2.13.6; CLAUDE.md §9) | Se llenó la plantilla completa de una vez para correr los scripts que la exigen llena, con la intención de corregirla después | El control de la sesión; y `log_encargo.R --simular`, que rechaza un anexo con líneas sin llenar | PAT-02, un resultado presentado sin haberlo medido | `cifras-datos`: un campo de resultado llenado antes de correr lo que lo produce | 0 | ninguno: se reescribió con las líneas en PENDIENTE y se llenan con el resultado de la ronda |
| E5 | Encargo 3, control positivo de T3 | asistente lo señaló espontáneamente: el ensayo del comando literal dio 0 en vez de 533 | El encargo decía cómo correr el control cambiando una palabra del comando, y así `git grep` no lo lee y da 0, el mismo valor que el caso bueno | Todo comando de un encargo se corre tal como se va a pegar (protocolo de encargos §2.6) | El valor se midió con el comando bien escrito y al encargo pasó una instrucción para armarlo, sin volver a correrla | Protocolo de encargos §2.6 | PAT-13, el control medía otra cosa que lo que decía | `comando-entorno`: un comando descrito con palabras en vez de escrito completo | 0 | ninguno: se corrigió antes de entregar; el comando va completo |
| E6 | Encargo 3, tarea de los nueve textos nuevos | el titular no lo vio: lo encontró la segunda ronda de auditoría | Se agregó el tipo «código» y las páginas de tema no lo conocían: el Código Penal se contaba entre las normas del tema y no aparecía en la lista | Al agregar un valor nuevo se buscan todos los lugares que enumeran los anteriores (POLITICA §5, ejecución dirigida por objetivos) | Se probó la página del código y no las que lo mencionan, y ninguna prueba comparaba lo dicho con lo mostrado | Pruebas del proyecto, que no cubrían ese caso | PAT-02, lo probado presentado como si cubriera el total | `cifras-datos`: un tipo nuevo agregado sin buscar dónde se enumeran los demás | 0 | ninguno: se corrigió antes de entregar. Ahora la corrida se detiene si un tipo no tiene su lugar |
| E7 | Encargo 3, tarea de la atribución | el titular no lo vio: lo encontró la segunda ronda de auditoría | Se dio por buena la atribución mirando el nombre de cada artículo transcrito, no todo su texto. En 49 de los 64 venían después órdenes de la propia ley, que se leían como parte del artículo ajeno (fuente: `tests/probar_atribucion.R`, esta sesión) | Una prueba mira el contenido, no solo el nombre (habilidad de megaencargo, §4) | El límite de cada artículo es el encabezado que sigue, y se supuso que ahí terminaba también lo transcrito | La regla de mirar el contenido | PAT-13, la prueba medía otra cosa que lo que decía | `cifras-datos`: un fragmento rotulado sin leer hasta dónde llega | 0 | ninguno: se corrigió antes de entregar. Una línea marca dónde termina lo transcrito, y dos pruebas lo comprueban |
| E8 | Encargo 3, lista de pedidos | el titular no lo vio: lo encontró la segunda ronda de auditoría | El encargo decía que comparaba los dos textos en seis de las siete normas con versión para los Servicios Locales. Son cuatro, y del Estatuto Docente solo va el aviso | Una cifra que se comunica se cuenta (CLAUDE.md §9) | Se confundieron los seis artículos que cambian con las normas que los traen | CLAUDE.md §9 | PAT-02, una cifra tomada de otra | `cifras-datos`: un número escrito de memoria | 2 (E3 de esta sesión y E4 de la sesión 7) | ninguno: se corrigió antes de entregar |
| E9 | Encargo 3, entrega, Decreto 315 | la consola lo marcó como duda en su auditoría | El artículo 11, letra a), muestra un requisito que dejó de regir el 31 de diciembre de 2026, y el artículo 10, límites que se exigen desde 2028. La aclaración quedó solo en la ficha plegada. La sesión lo sabía, pensaba ofrecer un aviso a la vista y no lo dijo al entregar el encargo | Lo que puede llevar a citar mal una norma se muestra antes del texto y se le informa al titular (CLAUDE.md §11.5) | Se trató como mejora de presentación un defecto de contenido, y quedó en las notas de trabajo | La lista de la entrega, que lo nombraba | PAT-02, un límite conocido que no se informa | `entrega`: un pendiente anotado que no aparece en el mensaje | 0 | una vuelta más antes de publicar; nada se publicó así |
| E10 | Mensaje para publicar lo del encargo 3, y repaso anterior | el titular lo mostró: pegó la pantalla de la consola con el envío detenido | El primer repaso concluyó que la consola no pediría permiso. Negó el ensayo del envío durante el encargo y después el envío mismo, y el mensaje que lo pedía no avisaba que el titular tendría que aprobarlo | Un «debería funcionar» se mide o se avisa (habilidad de repaso, §1) | Se leyó la configuración de la consola y no se contrastó con el ensayo que ya había negado | El log del encargo, que traía la negativa | PAT-03, sobre los permisos de la consola | `comando-entorno`: un envío pedido sin decir que necesita una aprobación a mano | 1 (el ensayo del envío, en el encargo) | una vuelta del titular para aprobarlo |
| E11 | Preparación del segundo encargo, durante la espera | asistente lo señaló espontáneamente al releer la lista maestra | Se presentó como hallazgo que la Circular 586 del sitio es una lámina y que a la 193 le faltan páginas. La lista maestra ya lo decía, en las filas D109 y D110 | La lista maestra es la única fuente sobre el estado de un documento, y se lee primero (CLAUDE.md §11.5) | Se revisaron los archivos sin leer antes sus filas | CLAUDE.md §11.5 | PAT-02, algo ya registrado presentado como nuevo | `entrega`: un hallazgo sobre un documento sin citar su fila | 0 | ninguno: un trabajo repetido |
| E12 | Aprobación de los avisos del Decreto 315 y publicación | asistente lo señaló espontáneamente, en el segundo repaso | Se pidió aprobar los avisos de dos artículos y se publicó sin buscar si otras normas tenían el mismo problema. Lo tienen diez artículos más, entre ellos los 16 D a 16 H de la Ley General de Educación, que son el centro de la convivencia | Un defecto encontrado en un lugar se busca en todos los que pueden tenerlo (CLAUDE.md §5, ejecución dirigida por objetivos) | Se trató como un caso del Decreto 315 y no como una clase de error. Solo se habían leído las notas explicativas de los siete archivos reemplazados que las traían, y no las de los textos nuevos | Las notas que Ley Chile muestra junto a cada artículo | PAT-02, muestra presentada como si cubriera el total | `cifras-datos`: un defecto corregido sin recorrer las demás normas | 1 (E9 de esta sesión) | las páginas se publicaron sin esos avisos; se agregan con otra publicación |
| E13 | Preparación del segundo encargo | asistente lo señaló espontáneamente, al preparar la maqueta de la segunda decisión | La preparación decía que solo la Resolución Exenta 651 cambia la 860. También la cambió la 594, de 2019, y el PDF oficial es el texto original, sin ninguno de los dos cambios. La lista maestra ya tenía la 594, en la fila D126 | La lista maestra se lee primero y completa (CLAUDE.md §11.5) | Se miraron las filas de la primera carga y no las que nombran a la misma resolución en otras tandas | CLAUDE.md §11.5 | PAT-02, muestra presentada como si cubriera el total | `cifras-datos`: una norma preparada sin buscar qué otra la modifica | 1 (E11 de esta sesión) | ninguno: se encontró antes de redactar el encargo |
| E14 | Encargo 3, estados de vigencia, y borrador de la primera ruta (sesión 7) | el titular pidió volver a comprobar todo antes de cerrar | Desde el 1 de julio de 2026 no se puede expulsar ni cancelar una matrícula sin el informe previo de una comisión. El texto que rige está en el sitio, en la Ley de Subvenciones, pero el Dictamen 52 y 77, la Ley 21.128 y la Ley 20.845 muestran el procedimiento anterior sin decirlo, y el borrador de la ruta de violencia y acoso omitía ese paso | Un documento anterior a un cambio de la ley lo dice antes de su texto (decisión `20270101_decision_leyes_al_dia.md`) | Se revisó la vigencia de cada documento y no si su contenido quedó superado por una ley posterior. «Vigencia sin confirmar» no avisa eso | La comparación que ya se había hecho con el Dictamen 78 | PAT-02, una pregunta contestada en lugar de otra | `cifras-datos`: un documento rotulado por su vigencia sin contrastar su contenido con la ley que lo sigue | 2 (E9 y E12 de esta sesión) | las páginas se publicaron sin ese aviso; se agrega con otra publicación. El borrador no había llegado a convivencia, según lo que consta en el repositorio |
| E15 | Encargo 3, Estatuto Docente | asistente lo señaló espontáneamente, en la misma verificación | Cuatro artículos (18 M, 18 N, 18 Ñ y 18 S) pueden estar rigiendo con otro texto, y la página no lo dice. Ley Chile lo muestra en su lista de versiones | Se mira siempre si hay otra versión que espera una fecha o un evento (`50_biblioteca_documentos.md`, sección 2) | De la versión que espera un evento se leyó solo la parte del traspaso a los Servicios Locales | `50_biblioteca_documentos.md`, sección 2 | PAT-02, una parte leída como si fuera el total | `cifras-datos`: un texto de Ley Chile leído a medias | 0 | ninguno en convivencia: tratan de la inducción de docentes |
| E16 | Verificación de normas, antes de cerrar | asistente lo señaló espontáneamente, en el repaso siguiente | La verificación buscó contenido superado solo en la expulsión y en el encargado de convivencia. El Decreto 24 también lo está: dice que el Consejo Escolar es de los establecimientos subvencionados y consultivo. Y otros 48 artículos que modifican normas no dicen si su texto cambió después | Un defecto encontrado en un lugar se busca en todos los que pueden tenerlo | Se buscó por los dos temas ya conocidos y no por la clase de documento | E12 de esta sesión, la misma causa | PAT-02, muestra presentada como si cubriera el total | `cifras-datos`: una búsqueda hecha por ejemplos y no por clase | 2 (E12 y E14) | ninguno todavía: la ley que rige está en el sitio. El titular aprobó sumarlo al segundo encargo |
| E17 | Verificación de normas, jardines y Estatuto Docente | asistente lo señaló espontáneamente, en el repaso siguiente | Se informaron como dudas dos cosas que se podían cerrar leyendo el documento. El manual de JUNJI se conocía por un resumen automático, y el Decreto 142 solo por lo que dice Ley Chile de él | Una duda se resuelve con la fuente antes de llevarla al titular (habilidad de repaso, §2) | Se dio por suficiente un resumen | Habilidad de repaso, §2 | PAT-02, un resumen tomado por el documento | `cifras-datos`: una fuente citada sin abrirla | 0 | el titular recibió como incierto el aviso de JUNJI, que estaba bien |
| E18 | Recuento para la última decisión del titular, antes de cerrar | asistente lo señaló espontáneamente, en la compuerta de dudas del cierre | Se le dijo al titular que 37 artículos cambian otra norma sin advertirlo. Son 48 (fuente: recuento en R sobre los archivos del sitio, esta sesión): faltaban diez de la Ley 19.968 y uno de la Ley 21.430 | Una cifra que se comunica sale de un recuento con un medio que sirva para eso (CLAUDE.md §9, marcador de fuente) | El recuento miraba solo la primera palabra del artículo, y en la Ley 19.968 cada artículo lleva antes un título | CLAUDE.md §9 | PAT-13, el conteo medía otra cosa que lo que decía | `cifras-datos`: un recuento por patrón sin mirar qué artículos parecidos quedaban fuera | 2 (E1 y E3 de esta sesión) | ninguno: la decisión es la misma y el encargo no está redactado. El titular aprobó con una cifra corta |
| E19 | Entrega del paquete de cierre | usuario lo corrigió: «así no se entrega un cierre» | El cierre se entregó con el comando `/cierre` alargado con una frase de autorización, y rodeado de tres párrafos: un informe, la corrección de una cifra (E18) y comprobaciones. Tampoco se ensayó completo en una copia antes de entregarlo, como en el cierre anterior | La entrega de cierre es el paquete y el comando `/cierre`, solo: «el gatillo por sesión no existe» (SETTINGS §2.1). Todo lo que va a la consola lleva una forma fija, sin nada alrededor (instrucciones de la cuenta, entrega de trabajo a la consola) | Se aplicó al cierre una regla que es de los mensajes que publican (la autorización en la primera línea), sin mirar que `/cierre` ya trae la suya en el paquete (`push_autorizado: si`). Y se aprovechó el mensaje para informar algo que iba aparte | SETTINGS §2.1, leído en el mismo turno, e instrucciones de la cuenta | PAT-07, regla leída y no aplicada a la entrega | `restriccion-no-propagada`: comando global entregado con texto agregado, y prosa alrededor de la forma fija | 0 | una vuelta del titular y el paquete rehecho |

### Registro de fricciones

- friccion: el titular notó dudas y pidió validar todo otra vez antes de cerrar → se comprobó cada norma en su fuente y se dijo qué no se puede afirmar.
- friccion: se plantearon las fechas de las reuniones con convivencia → no se vuelven a preguntar; es una instrucción de la sección 12.
- friccion: el cierre se entregó con texto agregado y hubo que rehacerlo → paquete y comando, nada más (E19).
- friccion: la consola detuvo dos veces un envío que necesitaba aprobación → la autorización va en la primera línea del mensaje.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| Documentos descargados y todavía sin cargar | `40_salidas/intermedios/textos_por_cargar/`, en la máquina con macOS, sin versionar | La lista maestra tiene el enlace oficial y la huella de cada uno. Entran al repositorio con cada encargo |
| Dos maquetas en imagen (documento que orienta y Resolución Exenta 860) | Conversación | Sus textos están, tal como se aprobaron, en la preparación del encargo, y el diseño es el de la página que ya existe |
| Prueba de la Resolución Exenta 860 en una copia, con transcripciones propias de seis circulares | Entorno temporal de la sesión | El único cambio de código está escrito en la preparación del encargo. Las transcripciones se hacen en la máquina con macOS |
| Dos tareas programadas | Cuenta del titular | Sus instrucciones están en `50_documentacion/activa/50_busqueda_mensual.md` |
| Carpeta de casos del piloto | Carpeta institucional del proyecto | No debe estar en el repositorio. Está vacía, y `CLAUDE.md` §11.2 dice cómo se encuentra |
| Guiones con que se midió y se comprobó | Entorno temporal de la sesión | Son medios: sus resultados están en los documentos, y lo que se mantiene está en `tests/` |

La sesión no escribió en la base de conocimiento del Project. La memoria del Project se actualiza sola y guarda un resumen y las reglas del titular; todo está también en el repositorio.
