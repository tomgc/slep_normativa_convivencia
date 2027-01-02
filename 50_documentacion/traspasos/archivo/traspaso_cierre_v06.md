# Traspaso de cierre v06: slep_normativa_convivencia

## 1. Identificación

- **Proyecto:** `slep_normativa_convivencia`, motor de búsqueda para la asesoría en convivencia educativa.
- **Versión del traspaso:** v06. **Sesión:** 7. **Fecha de cierre:** 2027-01-01.
- **Foco:** publicar los encargos 1 y 2 juntos, y reunir, ordenar y controlar los documentos que necesita el motor.
- **Entorno:** estacion_macos. R 4.5.2 y Quarto 1.9.38 fijados en la integración continua, con los paquetes de R de fecha fija.
- **Normativos vigentes, con su encabezado transcrito:** `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y` (POLITICA) y `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo` (SETTINGS). Protocolo de encargos: v1.21, en `encargos_autonomos/` del kit.
- **`main` previo al commit de cierre:** `08ae768` (fuente: `git log`, esta sesión).
- **Archivos principales de la sesión:** el encargo `50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/` y lo que publicó; `50_documentacion/activa/50_lista_maestra_documentos.csv`, `50_documentacion/activa/50_biblioteca_documentos.md`, `50_documentacion/activa/50_busqueda_mensual.md`, `50_documentacion/activa/50_ruta_desarrollo.md`, `tests/revisar_lista_maestra.R`, `.github/workflows/publicar.yml`, `CLAUDE.md` (§10, §11.2, §11.5 y §11.6) y, en `50_documentacion/andamios/`, `20270101_borrador_ruta_violencia_acoso_v1.md`, `20270101_documentos_por_conseguir_v1.md`, `20270101_revision_superintendencia_v1.md`, `20270101_revision_ministerio_junji_v1.md`, `20270101_repaso_sesion07_v1.md` y `registro_errores_sesion07.md`.

## 2. Resumen ejecutivo

La sesión partió con el encargo 1 como foco y el titular pidió juntarlo con el 2. El encargo se ejecutó sin intervención y quedó publicado: cada norma dice su tipo, su estado y sus avisos, las 848 citas publicadas están protegidas y el sitio completo sigue la guía de estilo gráfico del Área. Mientras corría se escribió el borrador de la primera ruta, listo para la reunión con convivencia. Después el titular fijó una regla: antes de construir la biblioteca va la lista maestra de todos los documentos, siempre al día. La lista tiene 279 filas y 272 archivos descargados y comprobados, y se revisaron enteros los sitios de la Superintendencia, el Ministerio, la Subsecretaría de Educación Parvularia y JUNJI. Al probar en una copia la lectura sin notas al margen se vio que simplifica el encargo 3, pero que borra tres relaciones verdaderas si no se guardan antes. Quedan pendientes los trámites y las reuniones, que son del titular. El proyecto está al día con su calendario y lo siguiente es el encargo 3.

## 3. Estado al cierre

**Funciona.** El sitio está publicado con 25 normas y 806 segmentos con ancla, y las 848 citas publicadas resuelven (fuente: log del encargo). Cada publicación corre antes las pruebas de anclas, curaduría, citas, buscador, interfaz y lista maestra. Los 272 archivos descargados tienen la huella que dice la lista (fuente: recuento de md5, esta sesión). El pipeline da lo mismo en otra máquina y otra versión de R: 0 diferencias en `40_salidas/datos/` (fuente: `run_all(to = 33)` en una copia, esta sesión).

**No funciona.**

- El buscador encuentra la respuesta esperada en 8 de 10 consultas históricas, pero no la pone primero: el orden no cambió. Al buscar «revisión de mochilas», el Dictamen 65, sustituido, sale antes que el 78, con su aviso.
- Las notas al margen siguen dentro del texto de siete leyes y decretos, y hay artículos sin ancla (107 según la revisión integral).
- Tres normas del sitio están en una versión anterior: la Ley General de Educación, el Decreto 315 y el Estatuto Docente. Tres documentos están incompletos (fuente: lista maestra, columna de estado en la biblioteca).

**Delta respecto de v05.** El producto cambió por primera vez desde septiembre. Los encargos 1 y 2 están cerrados, las fuentes pasaron de un mapa a una lista con archivo y huella, y el encargo 3 tiene medido su efecto.

## 4. Registro detallado de cambios

### 4.1 Encargo «el sitio dice la verdad y ninguna cita se rompe»
- **Archivos:** expediente `50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables/` y sus nueve commits, de `5f7a496` a `eac60e3`. **Categoría:** sitio_navegacion.
- **Qué:** archivos nuevos visibles para git, anclas congeladas en `40_salidas/datos/anclas_publicadas.json`, vigencia «sin confirmar» por defecto, avisos con su fuente en seis documentos, tipo y estado en cada resultado, filtros por tipo, tema y año, guía de estilo gráfico en todo el sitio y pruebas antes de publicar.
- **Por qué:** el sitio orientaba mal, y corregir la lectura de los documentos sin congelar las anclas habría roto citas.
- **Verificación:** log completo, corrida de GitHub Actions y sitio en línea. Evaluación en `50_evaluacion.md` del expediente.
- **Dependencias:** las relaciones pasaron de 552 a 557, porque el Decreto 315 dejó de figurar como decreto con fuerza de ley.

### 4.2 Borrador de la primera ruta
- **Archivo:** `50_documentacion/andamios/20270101_borrador_ruta_violencia_acoso_v1.md`. **Categoría:** contenido_interpretativo.
- **Qué:** violencia y acoso entre estudiantes, con pasos, plazos, preguntas, avisos y vacíos. Cada afirmación lleva su artículo, leído en la fuente oficial. Sin firma: no se publica.

### 4.3 Lista maestra y reglas de la biblioteca
- **Archivos:** `50_documentacion/activa/50_lista_maestra_documentos.csv`, `50_documentacion/activa/50_biblioteca_documentos.md`, `tests/revisar_lista_maestra.R` y `CLAUDE.md` §11.5. **Categoría:** corpus_insumos.
- **Qué:** una fila por documento con 37 columnas, nueve reglas, un orden fijo para conseguir cada documento y una comprobación en cada publicación.
- **Verificación:** la comprobación detectó los diez errores puestos a propósito y no encuentra contradicciones en la lista.

### 4.4 Búsqueda y descarga de los documentos
- **Archivos:** los dos informes de revisión, en `50_documentacion/andamios/`. **Categoría:** corpus_insumos.
- **Qué:** sitios revisados enteros, con lo aceptado y lo descartado por escrito. 73 normas de Ley Chile bajadas sin notas al margen.
- **Tensión:** se dio por completa una revisión que no lo estaba, dos veces (E10 y E11). La regla 4 de la biblioteca nace de ahí.

### 4.5 Correcciones a borradores de piezas
- **Archivos:** once piezas de `20_insumos/curaduria/piezas/borradores/`, con autorización expresa del titular. **Categoría:** contenido_interpretativo.
- **Qué:** nueve fichas dejaron de repetir la vigencia y dos piezas nombran bien el Decreto 315.

### 4.6 Tareas programadas
- **Archivo:** `50_documentacion/activa/50_busqueda_mensual.md`. **Categoría:** corpus_insumos.
- **Qué:** se agregó una revisión breve cada lunes hasta el 30 de abril, y las dos tareas leen los sitios en el navegador del computador del titular.
- **Por qué:** la Superintendencia, el Ministerio y el Diario Oficial no responden a lo que corre en la nube.

### 4.7 Carpeta de casos del piloto
- **Archivo:** `CLAUDE.md` §11.2. **Categoría:** infraestructura_pipeline.
- **Qué:** el titular creó la carpeta institucional, fuera del repositorio, y R la encuentra por su variable de entorno. Está vacía.

### 4.8 Medición para el encargo 3
- **Archivo:** `50_documentacion/activa/50_ruta_desarrollo.md` §3. **Categoría:** corpus_insumos.
- **Qué:** 14 leyes y decretos cambiados en una copia por su archivo sin notas. Ninguna ancla se mueve, entran 8 artículos que faltaban, no queda ninguna nota dentro del texto y se pierden 3 relaciones verdaderas.

## 5. Backlog acumulativo

Ver `50_documentacion/activa/backlog_acumulativo.md`. El objetivo del proyecto que abre ese archivo describe el propósito anterior: manda la decisión del 2026-12-31.

## 6. Bugs de la sesión

Los nueve hallazgos de la revisión integral (`50_documentacion/andamios/20261231_escaneo_integral_v1.md` §6) quedan así:

| Hallazgo | Síntoma | Estado | Dónde |
|---|---|---|---|
| H1, H2 | Faltan la Ley 21.827 y las Resoluciones 808 y 852 | Parcial: el sitio avisa; los textos están descargados | Encargo 4 |
| H3 | Ley General de Educación, Decreto 315 y Estatuto Docente en versiones anteriores | Pendiente: los textos vigentes están descargados | Encargos 3 y 4 |
| H4 | Notas al margen dentro del texto; artículos sin ancla | Pendiente, con su efecto medido | Encargo 3 |
| H5 | `.gitignore` escondía archivos nuevos en cuatro rutas | Resuelto | `.gitignore`, commit `5f7a496` |
| H6, H7 | Artículos atribuidos a la ley modificatoria; transitorios sin marca | Pendiente | Encargos 3 y 4 |
| H8 | 35 anclas dependían de un conteo | Resuelto | `10_utils/10_anclas.R`, commit `6f10f0e` |
| H9 | «Vigente» por defecto y sin fuente | Resuelto | `10_utils/10_curaduria.R`, commit `c883e1f` |

**Patrón aprendido:** una relación que se deriva del texto puede depender de una nota y no de la norma. Antes de limpiar una fuente se mira qué dato sale de lo que se va a quitar.

## 7. Aprendizajes y restricciones descubiertas

- **Una fuente se da por revisada contra su listado completo de archivos, no contra sus secciones.** Los sitios de la Superintendencia y del Ministerio entregan ese listado por fecha. Si se viola, falta lo que no está enlazado: así faltaban 15 documentos.
- **Un enlace que abre no prueba que la edición esté vigente.** El protocolo de JUNJI de 2024 todavía abre, y el de 2025 lo reemplaza.
- **Una instrucción programada se prueba donde va a correr.** Los sitios oficiales responden al computador del titular y no a la nube.
- **Ley Chile guarda aparte los cambios que rigen desde el traspaso a cada Servicio Local.** En Costa Central el traspaso fue el 1 de julio de 2025: siete normas tienen dos versiones y hay que compararlas.
- **Ley Chile entrega cada norma sin notas al margen.** El texto es el mismo. Lo que se pierde es qué ley modificó cada artículo.
- **La consola no puede leer el archivo de variables de entorno del titular.** Lo prohíbe el kit, para proteger claves. Esa regla no se rodea: si hace falta, el comando lo corre el titular.
- **Un PNG entregado por el chat llega con una marca de origen.** El gancho lo rechaza. Una imagen no se deposita por esa vía.
- **La licencia de Ley Chile permite usar los textos.** Exige citar «Ley Chile, Biblioteca del Congreso Nacional» con la fecha de obtención, y prohíbe replicar la base.

## 8. Decisiones de diseño

| Decisión | Alternativas | Razón | Dónde |
|---|---|---|---|
| Encargos 1 y 2 juntos | Uno después del otro | Tocan las mismas páginas: se revisan una sola vez | Ruta, §3 |
| La interfaz sigue la guía de estilo gráfico y se aprueba con maqueta | Estilo propio | Regla del titular | `CLAUDE.md` §11.5 |
| La lista maestra va antes que la biblioteca | Cargar los textos a medida que aparecen | Regla del titular: controlar estado, actualización e integridad | `50_biblioteca_documentos.md` §1 |
| La lista es un CSV versionado que ningún script escribe | Hoja de cálculo en línea; base de datos | Se compara, se comprueba en cada publicación y no depende de una cuenta | `50_biblioteca_documentos.md` §5 |
| La primera carga pasa de 24 a 25 textos | Dejar fuera el protocolo de maltrato de JUNJI | La ruta de vulneración de derechos necesita los dos protocolos | Ruta, §5 |
| Las solicitudes y los correos los escribe y presenta el titular, como persona natural | Presentarlos en nombre del Servicio | Decisión del titular | `20270101_documentos_por_conseguir_v1.md` |

Siguen firmadas las cuatro reglas de precedencia del buscador, que entran en el encargo 5.

## 9. Constantes y parámetros

Todas en `10_utils/10_configuracion.R`. Cambiaron con el encargo:

| Constante | Antes | Ahora | Motivo |
|---|---|---|---|
| `ESTADOS_VIGENCIA` y `ESTADOS_CON_AVISO` | No existían | Cinco estados; tres exigen aviso con fuente | El sitio no afirma que algo rige si nadie lo comprobó |
| `TIPOS_EN_NOMBRE` y `REEMPLAZOS_TITULO` | No existían | Nombres y títulos con mayúsculas y tildes correctas | Guía de estilo gráfico |
| `AVISO_OCR_PENDIENTE` | Terminaba en «en revisión» | Sin esa frase | Nadie lo está revisando todavía |
| `ALIAS_CONSULTA` | 183 filas | 181 filas | El Decreto 315 no es un decreto con fuerza de ley |

Los parámetros medidos para el motor, que el encargo 5 necesita, siguen en el §9 del traspaso v05 (`50_documentacion/traspasos/archivo/traspaso_cierre_v05.md`).

## 10. Arquitectura de archivos

Escáner regenerado en este cierre. Archivos nuevos de código: `10_utils/10_anclas.R`, `10_utils/10_curaduria.R` y cinco instrumentos en `tests/`. El censo del kit da lo mismo que en el v05: 7 desvíos estructurales y 1 menor (fuente: `95_censar_estructura.R`, esta sesión). `50_documentacion/activa/50_ordenacion_repositorio.md` no existe, y la I10 de la compuerta falla sin ser exigible: 25 PDF del corpus sin su fila de excepción (P13).

## 11. Pendientes y ruta sugerida

### 11.1 Inventario

Conserva la numeración del v05. Cerrados en la sesión: P1, P2 y P12 (encargo publicado) y P17 (borradores corregidos).

| # | Pendiente | Tipo | Impacto | Depende de | Complejidad | Principios y precauciones | Enfoque | Criterio de éxito |
|---|---|---|---|---|---|---|---|---|
| P3 | Encargo 3: lectura de documentos (H4, H7 y la versión de cada norma) | Bug activo | Alto | Nada | Alta | Cita literal; ninguna ancla se mueve; recontar las cifras en R | Cambiar los archivos por los que no traen notas; ruta, §3 | 0 notas dentro del texto, los artículos que hoy no tienen ancla la tienen y no se pierde ninguna relación verdadera |
| P18 | Lo que solo dicen las notas: qué ley modificó cada artículo, y las notas explicativas del Decreto 453 | Bug activo | Medio | Va dentro de P3 | Media | Relaciones derivadas de metadatos, no de prosa | Leer las notas antes de cambiar el archivo y guardarlas como dato | Las 3 relaciones siguen en el sitio y cada una dice de qué nota sale |
| P11 | La huella de caché del paso 30 no incluye la versión del código | Deuda técnica | Medio | Va dentro de P3 | Baja | Toda huella incluye la versión del código | `30_procesamiento/30_manifiesto_corpus.R` | Cambiar el extractor obliga a leer todo de nuevo |
| P19 | Vigencia del Dictamen 75, de 2025, y de la Resolución Exenta 707, de 2022 | Documentación | Medio | Nada | Baja | Confirmar en fuente oficial | Buscar una norma posterior que los cite o los derogue | La lista maestra dice su vigencia con su fuente |
| P4 | Encargo 4: primera carga de 25 textos | Funcionalidad | Alto | P3 y P19 | Alta | Delegación limitada en `20_insumos/`; siete normas con dos versiones | Ruta, §5; en la lista son 29 filas y 28 están descargadas | La cita del acoso dice «Ley General de Educación, artículo 16 B» |
| P5 | Encargos 5 y 6: motor y página de orientación | Funcionalidad | Alto | P4 | Alta | Ninguna conexión después de cargar; solo lo firmado | Ruta, §3; parámetros en el §9 del v05 | Tipo correcto entre los tres primeros en 9 de 10 situaciones de convivencia |
| P6 | Encargos 7, 8 y 9: registro, novedades y ensayo | Funcionalidad | Alto | P5 | Media | Ningún caso en el repositorio | Ruta, §3 | Un ensayo con cinco casos ficticios termina sin ayuda |
| P7 | Borrador de la primera ruta, listo para la reunión | Contenido | Alto | Fecha de la reunión | Baja | Sin firma no se publica | Llevarlo impreso o en Word; sale del archivo del §4.2 | Vuelve con las correcciones de convivencia |
| P8 | Quién firma por convivencia y con qué forma | Bloqueante de la firma | Alto | Primera reunión | Baja | Cambia el contrato de `validado_por` | Última pregunta de la reunión | Cargo o acta definidos antes del 1 de febrero |
| P9 | La circular de medidas disciplinarias todavía no se dicta | Documentación | Medio | Superintendencia | Baja | No confundirla con la Resolución 782, derogada | Revisión de cada lunes | Si se dicta, entra a la lista y la ruta de expulsión se revisa |
| P10 | Trámites y reuniones del titular | Bloqueante parcial | Alto | Titular | Baja | Los escribe y presenta el titular, como persona natural | Solicitudes a la Superintendencia y al Ministerio, clave de Ley Chile, dos reuniones con convivencia y mirar con quién está compartida la carpeta que contiene los casos | Reuniones con fecha el 8 de enero; lo demás, presentado |
| P13 | Ordenación del repositorio y bloque 6 de versionado | Deuda técnica | Medio | Después del piloto | Media | No renombrar evidencia congelada | Sesión propia; empieza por la fila de excepción de los PDF del corpus | Censo en cero y 10 de 10 en la compuerta |
| P14 | 22 borradores de piezas sin respuesta escrita | Contenido | Bajo | Informe del piloto | Baja | No publicar sin firma | Decidir si pasan a rutas o se archivan | Cada borrador con destino |
| P15 | Herencias menores: `pagina_pieza()`, `on.exit()` en scripts, `MAX_BLOQUES_FICHA` y los alias repetidos en cada página | Deuda técnica | Bajo | El encargo que toque cada archivo | Baja | Cambio quirúrgico | Resolver al pasar | Ninguna sobrevive al encargo 6 |
| P16 | `registro_errores_sesion05.md` no está en el repositorio | Documentación | Bajo | Titular | Baja | No reconstruirlo de memoria | Si aparece, se deposita en `50_documentacion/andamios/` | Queda versionado o se declara perdido |
| P20 | Documentos sin conseguir y sin urgencia: protocolo de Integra, orientaciones de parvularia de 2024, protocolo ante intentos de suicidio y Dictamen 829/50 | Contenido | Bajo | Terceros | Baja | Solo fuentes oficiales | Lista maestra, columna «Siguiente paso». Decidir además si entra la guía de universidades (fila D246) | Cada fila con archivo o con su descarte |

**Hallazgo del kit:** el de `.gitignore` (diagnóstico `202612_fundacional`, carpeta del proyecto) quedó resuelto con el encargo. Falta que una sesión del kit lo marque.

### 11.2 Evaluación de deuda técnica

- **Zona frágil 1:** las relaciones se derivan del texto completo, con sus notas. P18 la corrige.
- **Zona frágil 2:** los archivos por cargar viven en una sola máquina. La lista guarda su enlace y su huella, pero los de Ley Chile se vuelven a bajar con el navegador.
- **Zona frágil 3:** el tema se asigna con una sola aparición de una palabra, y «medidas disciplinarias» marca 22 de 25 normas (fuente: v05). Se resuelve en el encargo 5.
- **Oportunidad:** el Buscador Normativo de la Superintendencia lista las obligaciones de cada norma con su gravedad. Sirve al encargo 5.

### 11.3 Auditoría de cierre (política 5.6, preguntas «Cierre»)

| # | Pregunta | Respuesta |
|---|---|---|
| 2 | ¿El pipeline corre de cero sin intervención manual? | **Sí.** Completo en cada publicación de GitHub Actions. P11 sigue vigente para corridas con caché. |
| 5 | ¿Cada transformación crítica tiene check de validación? | **Sí.** Las pruebas de `tests/` corren antes de publicar. |
| 6 | ¿Los outputs son reproducibles e idempotentes? | **Sí.** 0 diferencias en `40_salidas/datos/`, en otro sistema y otra versión de R. |
| 7 | ¿Decisiones metodológicas como constantes nombradas? | **Parcialmente.** `MAX_BLOQUES_FICHA` sigue en `30_procesamiento/31_extraer_texto.R` (P15). |
| 8 | ¿Nombres sin tildes, ñ ni espacios? | **Sí.** 0 en los archivos versionados. |
| 9 | ¿La guarda `asegurar_locale_utf8()` sigue instalada, idéntica a la plantilla, y se la vio actuar? | **Sí.** Idéntica, y en esta sesión corrigió una máquina que partió sin idioma configurado. |

### 11.4 Salida de la compuerta de dudas

Ocho dudas registradas. Ninguna exige cerrarse antes de terminar la sesión.

| # | `supuesto` | `predicado` | `medicion` |
|---|---|---|---|
| D1 | El motor también corre en un teléfono | En un teléfono de gama media, la primera carga baja de 60 segundos y la consulta de 1 | Abrir la página del encargo 5 en un teléfono |
| D2 | Las respuestas esperadas de las 13 situaciones coinciden con el criterio experto | Convivencia confirma al menos 11 de 13 | Mostrar la tabla de la propuesta del motor en la primera reunión |
| D3 | La interfaz de Ley Chile entrega el texto separado por artículo | La respuesta de la norma 1226950 trae cada artículo como elemento propio | Una solicitud con la clave, desde R |
| D4 | Las dos tareas programadas leen los sitios oficiales en el navegador del computador | Las corridas del 4 y del 5 de enero no declaran sitios sin revisar | Abrir las dos corridas |
| D5 | Las páginas y el buscador quedan bien con los archivos sin notas | Las pruebas de `tests/` dan lo mismo que hoy con los 14 archivos cambiados | `Rscript -e 'source("00_run_all.R"); run_all()'` y las pruebas, sobre una copia |
| D6 | La carpeta que contiene los casos solo la ve quien corresponde | La lista de personas con acceso no incluye a nadie ajeno al piloto | Abrir los permisos de la carpeta en la aplicación de archivos institucional, antes de guardar el primer caso |
| D7 | Los sitios `escolar.mineduc.cl` y `especial.mineduc.cl` vuelven con las mismas direcciones | Sus 12 enlaces de la lista maestra responden | `curl` a cada uno, otro día |
| D8 | Las siete normas con dos versiones se pueden resolver artículo por artículo | Cada artículo distinto dice a qué establecimientos se aplica | Comparar las dos versiones descargadas de cada una, antes del encargo 4 |

De las nueve del v05: D1 quedó cerrada (son 34 fuentes, y al mapa le faltaba una); D2 pasó a la columna de vigencia de la lista maestra; D3, D4 y D5 son D1, D2 y D3 de esta tabla; D6 es D4; D7 quedó cerrada (las Circulares 193 y 812 solo existen como escaneo); D8 quedó cerrada (la Ley 21.719 rige desde el 15 de octubre de 2027), y D9 quedó cerrada (806 segmentos, 848 citas y 8 de 10).

### 11.5 Auditoría de cifras

Omitida por gatillo verificado: `50_documentacion/andamios/logs/auditorias_log.md` no existe (fuente: listado de la carpeta, esta sesión).

### 11.6 Ruta sugerida para la próxima sesión

1. **Encargo 3 (P3, P18 y P11).** Es un bug activo y todo lo demás espera por él. Criterio: el de P3.
2. **Vigencia de dos textos (P19),** mientras corre el encargo. Criterio: la lista maestra dice su vigencia con su fuente.
3. **Comparar las siete normas con dos versiones (D8),** como preparación del encargo 4.

**Conviene diferir:** ordenación del repositorio (P13), piezas en borrador (P14) y los documentos sin urgencia (P20).

## 12. Instrucciones específicas para la próxima sesión

- ⚠️ NO cambiar un archivo del corpus por su versión sin notas antes de guardar qué ley modificó cada artículo (P18).
- ⚠️ NO dar una fuente por presente por su nombre o su fila en el catálogo: contar las páginas y leer la primera.
- ⚠️ NO llamar completa a una revisión sin compararla con el listado de archivos del sitio.
- ⚠️ NO revisar a mano las 48 páginas transcritas de la Resolución 482: quedó sin efecto.
- ⚠️ NO escribir en `20_insumos/` fuera de la delegación aprobada: encargos 4 y 8, limitados a los 25 textos, sus metadatos con fuente y las novedades aprobadas. El encargo 3 necesita que el titular apruebe el reemplazo de los archivos.
- ⚠️ NO escribir código de clase 2 antes de declararlo en `CLAUDE.md` §10.
- ⚠️ NO guardar un caso, ni sus vectores, en el repositorio.
- ⚠️ NO volver a plantear la dirección del sitio ni quién autoriza publicar: el titular avisa cuando haya servidor institucional.
- ⚠️ NO agregar al campo «Autor» nada más que el Área de Monitoreo.
- ⚠️ NO escribir correos ni solicitudes por el titular: los escribe él, como persona natural.
- ⚠️ NO editar `ESTADO.md` con la sesión abierta: lo escribe el cierre.
- ⚠️ NO rodear el rechazo de un sitio ni la regla que impide leer las variables de entorno del titular.
- ✅ ANTES de tocar algo que se vea, leer la guía de estilo gráfico del Área y aprobar una maqueta con el titular.
- ✅ ANTES de emitir el encargo 3, leer el protocolo de encargos vigente del kit y revalidar cada ruta contra el árbol de ese día.
- ✅ ANTES de cargar una circular, comprobar si su texto se selecciona. Si es un escaneo, se carga transcrita y con su rótulo.
- ✅ ANTES de citar una cifra de esta sesión en un encargo, recontarla en R.
- 🔒 Cita textual, trazabilidad por insignia, solo derecho chileno, anclas públicas estables, reproducibilidad de `40_salidas/`, firma humana sobre todo lo interpretativo, relaciones derivadas de metadatos, la situación no sale del computador, los casos no entran al repositorio y una noticia nunca funda una orientación.

## 13. Fragmentos de código de referencia

Sin patrones nuevos que copiar; los estables viven en `CLAUDE.md` §11, y los de anclas y vigencia, en `10_utils/10_anclas.R` y `10_utils/10_curaduria.R`.

## 14. Síntesis para la apertura

- **Dónde quedó:** Los encargos 1 y 2 están publicados: el sitio dice el tipo y el estado de cada norma y ninguna cita publicada se rompe. La lista maestra tiene 279 documentos, 272 con su archivo descargado, y el borrador de la primera ruta está listo para la reunión con convivencia. El piloto parte el 3 de marzo de 2027.
- **Foco propuesto:** encargo 3, lectura de documentos. Criterio de éxito: 0 notas dentro del texto, los artículos que hoy no tienen ancla la tienen, ninguna ancla publicada se mueve y no se pierde ninguna relación verdadera.
- **Acciones al abrir:** (1) leer el §3 de `50_documentacion/activa/50_ruta_desarrollo.md`; (2) leer las corridas de las tareas programadas del 4 y del 5 de enero y llevar sus cambios a la lista maestra; (3) preguntar por las fechas de las dos reuniones con convivencia; (4) pedir la aprobación para reemplazar los archivos de las leyes y los decretos, y redactar el encargo 3 con el protocolo vigente.
- **Contingencias:**
  - si se dictó la circular de medidas disciplinarias, entonces entra a la lista maestra antes de redactar la ruta de expulsión.
  - si una tarea programada dice que no pudo leer un sitio, entonces se revisa ese sitio en la sesión.
  - si no hay fecha para la primera reunión el 8 de enero, entonces el piloto parte con las rutas que alcancen a firmarse, aunque sea una.
  - si la clave de Ley Chile no llegó, entonces el encargo 3 sigue con los archivos descargados.
- **Insumos de la próxima sesión:**
  1. *Normativos (no se adjuntan con el kit o el proyecto conectado):* `POLITICA_PROYECTO.md`, `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`; `SETTINGS_Y_PROMPTS_OPERACIONALES.md`, `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo`.
  2. *Opcionales según el foco:* `CLAUDE.md` del proyecto; protocolo de encargos y su guía, en `encargos_autonomos/` del kit.
  3. *Específicos, se leen del disco:* `traspaso_cierre_v06.md`, `50_documentacion/activa/50_ruta_desarrollo.md`, `50_documentacion/activa/50_lista_maestra_documentos.csv`, `50_documentacion/activa/50_biblioteca_documentos.md` y los archivos de `40_salidas/intermedios/textos_por_cargar/`, que solo están en la máquina con macOS: la próxima sesión necesita esa carpeta conectada.
- **Nota final:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo debajo del mensaje de apertura.

## 15. Errores del asistente

Registro tomado de `50_documentacion/andamios/registro_errores_sesion07.md`.

| # | `momento` | `disparador` | `que_paso` | `regla_violada` | `causa_raiz` | `salvaguarda_presente` | `patron` | `gatillo_observable` | `intentos_previos` | `costo` |
|---|---|---|---|---|---|---|---|---|---|---|
| E1 | Maqueta de los resultados del buscador, primera versión | usuario lo corrigió: el titular lo señaló («revisa guia estilo grafico, es obligatorio») | Se presentó una maqueta de interfaz sin leer la guía de estilo gráfico del Área: estados en rojo y amarillo, texto sobre formas rellenas, tamaños de 12 y 13 px y elementos pegados entre sí | Guía de estilo gráfico (`slep_guia_estilo_grafico`, `50_documentacion/activa/50_decisiones_linea_editorial.md`): COL-03 (sin rojo ni verde), R-TEXTO-RELLENO, TAM-04 ajuste a (mínimo de 14 px), y el criterio reiterado de que las piezas respiren | La guía vive en otro repositorio, no estaba conectada y ningún documento de este proyecto la nombra; no se buscó si existía antes de dibujar | La guía y sus reglas de color, anotadas también en la memoria de la cuenta, que no se abrió | PAT-07, restricción vigente no llevada a la pieza | `restriccion-no-propagada`: maqueta de interfaz presentada sin haber leído la guía en la sesión | 0 | una maqueta rehecha; el encargo suma la guía como insumo y como tarea |
| E2 | Maqueta de los resultados del buscador, segunda versión | usuario lo corrigió: el titular lo señaló con una captura («si esto propones, no entendiste nada») | Los filtros se vieron como cajas oscuras, con el texto y la flecha fuera del centro: el chat aplicó su propio estilo a los campos. La maqueta se comprobó en un navegador aparte y no en el lugar donde el titular la iba a ver | Instrucción del titular sobre la interfaz (que respire y dé paz); guía de estilo gráfico, R-FONDO (sin fondos oscuros); generar, verificar y consumar (SETTINGS §1.2.6) | Se dio por bueno el resultado de un entorno distinto del de la entrega | SETTINGS §1.2.6 | PAT-03, el entorno de la entrega difiere del de la prueba | `comando-entorno`: campos de formulario nativos en una maqueta incrustada, sin captura de esa misma vista | 1 (E1, misma pieza) | una maqueta rehecha; desde aquí las maquetas se entregan como imagen y el encargo mide el centrado en el navegador |
| E3 | Depósito del expediente `20270101_sitio_veraz_citas_estables` en la carpeta del titular | asistente lo señaló espontáneamente: la comparación de md5 después de escribir: una imagen no calzaba | La maqueta en PNG llegó a la carpeta con una marca de origen que el original no traía: la agrega la entrega de archivos del chat. El gancho la habría rechazado en el primer commit del encargo (regla R7), y la corrida habría partido detenida | Ninguna imagen se publica con marca de origen (PK-82 del kit, regla R7) | No se sabía que la entrega modifica los PNG; el ensayo usó la copia anterior a la entrega | La comparación de md5 posterior a la última escritura (protocolo de encargos, 2.13.7), que lo detectó | PAT-03, el entorno de la entrega difiere del de la prueba | `comando-entorno`: un PNG depositado en un repositorio desde el chat | 0 | ninguno para el titular; la imagen quedó fuera de git y el expediente conserva el HTML |
| E4 | Búsqueda de los textos oficiales, primera medición | asistente lo señaló espontáneamente: las páginas contadas con `pdfinfo` no calzaban con las notas de la sesión | Se anotaron 28 páginas para la Resolución 586 y 47 para la 707, contadas desde el navegador con una búsqueda dentro del archivo. Son 26 y 44 (fuente: `pdfinfo` sobre los archivos descargados) | Una cifra sale de un recuento con un medio que sirva para eso (CLAUDE.md §9, marcador de fuente) | El método contaba también partes del archivo que no son páginas, y no se probó con un documento de páginas conocidas | CLAUDE.md §9 | PAT-13, el conteo medía partes del archivo y no páginas | `cifras-datos`: conteo de páginas de un PDF sin un programa que lea PDF | 0 | ninguno: la ruta decía 26 y no alcanzó a cambiarse |
| E5 | Lista de documentos por conseguir, enlaces de Ley Chile | asistente lo señaló espontáneamente: el repaso midió qué versión abre cada enlace, no solo cuál es la última | El enlace al Decreto 315 abría la versión anterior al 3 de marzo de 2026. Quien lo siguiera habría descargado un texto vencido, que es justo el defecto que la primera carga viene a corregir | Toda premisa de hecho lleva su fuente (CLAUDE.md §9); POLITICA §0.6 | Se comprobó la fecha de la última versión y se supuso que el enlace la abría | CLAUDE.md §9 y POLITICA §0.6. La lista no pedía mirar la versión antes de descargar | PAT-01, sobre qué versión abre un enlace | `afirmar-sin-leer`: enlace entregado sin abrirlo como lo abrirá quien lo usa | 0 | ninguno: se corrigió antes de que se usara, y la lista ahora pide mirar la línea «Versión» |
| E6 | Lista de documentos por conseguir, preguntas frecuentes de la Ley 21.809 | asistente lo señaló espontáneamente: el repaso buscó ediciones posteriores en el sitio de la Superintendencia | Se descargó la edición de mayo de 2026 cuando ya existía la de julio | Trabajar con la versión vigente (SETTINGS §1.2.6, generar, verificar y consumar) | El enlace venía de las notas de la espera y no se buscó si había otra edición | SETTINGS §1.2.6 | PAT-01, sobre la edición vigente | `afirmar-sin-leer`: documento con número de edición en el nombre, sin buscar la siguiente | 0 | ninguno: el inventario marca la de mayo como reemplazada |
| E7 | Respuesta sobre los documentos que faltan | asistente lo señaló espontáneamente: el repaso comparó lo dicho con las herramientas usadas en la sesión | Se dijo que los 12 textos quedaban para Chrome o a mano, sin decir que el navegador integrado de la aplicación abre Ley Chile y que ya se había usado en la sesión para leerla | Presentar las alternativas completas (instrucciones de la cuenta, recomendación obligatoria) | Se siguió la lista de vías que dio el titular y no se revisó qué otra funcionaba | Instrucciones de la cuenta | PAT-05, trabajo manual que la sesión podía intentar | `otro`: se entrega trabajo manual sin nombrar una vía ya probada en la misma sesión | 0 | trabajo manual que tal vez se pueda evitar; se ofrece en el repaso |
| E8 | Mapa de fuentes, sesión 6 | asistente lo señaló espontáneamente: el repaso contó en el PDF oficial las 34 fuentes de la Resolución 852 | El mapa decía 34 fuentes y tenía fila para 33: faltaba la Resolución 580, de 2025 | Una lista que dice ser completa se contrasta con su fuente (CLAUDE.md §9) | El total se copió de la fuente y no se comparó con las filas | CLAUDE.md §9 y POLITICA §0.6 | PAT-02, total copiado sin compararlo con las filas | `cifras-datos`: total citado distinto del número de filas que lo respaldan | 0 | una fila y seis cifras corregidas en el mapa |
| E9 | Lista de documentos por conseguir, versiones de Ley Chile | asistente lo señaló espontáneamente: al armar la lista maestra se leyó por qué Ley Chile guarda aparte cada versión futura | La lista decía que la versión con cambios «que todavía no rigen» no servía. En siete normas esos cambios rigen desde el traspaso a cada Servicio Local, y en Costa Central el traspaso fue el 1 de julio de 2025 | Toda premisa de hecho lleva su fuente (CLAUDE.md §9); POLITICA §0.6 | Se leyó el rótulo de la versión («vigencia diferida por evento») y no el evento que la activa | CLAUDE.md §9 y POLITICA §0.6 | PAT-01, sobre qué versión rige para este Servicio | `afirmar-sin-leer`: una versión futura descartada sin leer de qué evento depende | 1 (E5, misma lista) | ninguno: se corrigió antes de cargar las normas, y se descargaron las dos versiones |
| E10 | Búsqueda en el sitio de la Superintendencia | usuario lo corrigió: el titular preguntó si la revisión incluía todas las secciones relevantes | Se recorrieron las 302 entradas de Normativa y se eligieron unas 40 por su título, sin dejar escrito qué se descartó, y no se miró «Contenidos de interés». Faltaban 55 documentos, entre ellos dos oficios sobre convivencia y el que trata de estudiantes extranjeros | Una lista que dice ser completa se contrasta con su fuente (CLAUDE.md §9); regla del titular sobre la lista maestra | Se buscó lo que ya se sabía que faltaba, y no se clasificó todo lo que había | CLAUDE.md §9 y POLITICA §0.6 | PAT-02, selección presentada como si cubriera la fuente entera | `cifras-datos`: una fuente recorrida sin que cada entrada quede aceptada o descartada con su motivo | 1 (E8, misma causa) | una pregunta del titular; la revisión se rehízo completa y quedó como regla de la biblioteca |
| E11 | Revisión completa de la Superintendencia | asistente lo detectó al listar todos los archivos del sitio para la revisión siguiente | El documento decía dejar constancia «de todo lo que publica el sitio». Había recorrido Normativa y «Contenidos de interés», pero no los archivos que se enlazan desde otras páginas: faltaban 15, entre ellos el protocolo de desregulación de 2022, que se daba por perdido | Una lista que dice ser completa se contrasta con su fuente (CLAUDE.md §9); regla 4 de la biblioteca | Se recorrieron secciones y no se buscó un listado de todos los archivos, que el sitio ofrece | CLAUDE.md §9 y POLITICA §0.6 | PAT-02, selección presentada como si cubriera la fuente entera | `cifras-datos`: una revisión llamada completa sin comprobarla contra el total de archivos | 1 (E10, misma fuente) | ninguno: se agregaron los 15 y se corrigió el documento |
| E12 | Lista maestra, protocolo de JUNJI | asistente lo detectó al revisar el sitio de JUNJI entero | La lista y el mapa de fuentes apuntaban a la edición de 2024 del protocolo. JUNJI publicó otra en 2025 y lo separó en dos | Antes de dar un documento por vigente se mira si hay una edición posterior (regla 2 de la biblioteca) | Se siguió un enlace conocido, que todavía abre, sin mirar la página que los publica | CLAUDE.md §9 y POLITICA §0.6 | PAT-01, sobre qué edición rige | `afirmar-sin-leer`: una edición dada por vigente porque su enlace abre | 1 (E9, misma lista) | ninguno: no se había cargado. La fila D133 pasó a la edición de 2025 |
| E13 | Tareas programadas, mensual y semanal | asistente lo detectó al probar, antes de la primera corrida, si podían leer sus fuentes | Las dos instrucciones mandaban a leer el sitio de la Superintendencia desde la nube. Ese sitio, los del Ministerio y el Diario Oficial no responden ahí: la revisión de los lunes habría corrido sin mirar su fuente principal | Una instrucción se contrasta con el entorno donde corre antes de entregarla (instrucciones de la cuenta, «Audit every instruction») | Se probaron los sitios desde el computador y se dio por hecho que la tarea los vería igual | instrucciones de la cuenta | PAT-03, sobre la red de las tareas programadas | `comando-entorno`: instrucción programada sin probarla donde corre | 0 | ninguno: no había corrido. Las dos usan ahora el navegador del computador |
| E14 | Descarga de Ley Chile en el navegador | asistente lo señaló en el momento | Al abrir otra página se reemplazó la pestaña que guardaba en memoria los 73 PDF, antes de que se guardaran | Regla propia de la sesión: no navegar esa pestaña | La función que abre una página reutiliza la pestaña activa, y no se comprobó cuál era | instrucciones de la cuenta, «Autonomy» | PAT-02, trabajo sin respaldo mientras espera a otra persona | `comando-entorno`: abrir una página sin comprobar qué pestaña reemplaza | 0 | 70 descargas repetidas que no hicieron falta: el archivo comprimido que esperaba el aviso de guardado seguía completo |
| E15 | Textos de las solicitudes de transparencia y de la clave de Ley Chile | usuario lo corrigió: «no escribo correos en nombre del servicio lo hago como persona natural» | Los tres textos hablaban en nombre del Servicio y dos iban firmados por el Área. Al entregar el primero se recomendó presentarlo como persona natural, sin notar que el texto decía otra cosa | Antes de redactar en nombre de alguien se sabe quién firma (SETTINGS §1.2.6, generar, verificar y consumar) | Se aplicó a una carta la regla de los archivos del Área, que son institucionales | instrucciones de la cuenta | PAT-01, sobre quién presenta la solicitud | `otro`: texto para enviar a un tercero sin preguntar quién lo firma | 0 | tres textos y dos anexos rehechos |
| E16 | Mensaje para crear la carpeta de casos del piloto | quien ejecuta lo señaló: la configuración de la consola bloquea la lectura de `~/.Renviron` | El mensaje pedía leer ese archivo desde la consola, que lo tiene prohibido para proteger claves. No hizo nada y se detuvo bien | Todo mensaje para la consola se contrasta con el estado real antes de entregarlo (instrucciones de la cuenta) | La regla está en la configuración versionada en el kit, que esta sesión tenía conectada, y no se consultó | instrucciones de la cuenta | PAT-03, sobre los permisos de la consola | `encargos-premisas`: mensaje que usa un archivo de configuración sin mirar si está permitido | 0 | un mensaje perdido y un comando que corre el titular |
| E17 | Paso para fijar las reuniones con convivencia | usuario lo corrigió: «no vuelvas a escribir correos por mi, eso lo hago yo» | Se redactó un correo completo a nombre del titular cuando bastaba decirle qué fechas y qué datos pedir | División de tareas entre el titular y el asistente (instrucciones de la cuenta, «Autonomy») | Se tomó la corrección anterior (E15) como un cambio de firma y no como una señal de que la redacción es suya | instrucciones de la cuenta | PAT-05, la comunicación con otras personas es del titular | `otro`: texto para enviar a terceros sin que se haya pedido | 1 (E15, tres textos de trámites) | un correo descartado; la regla quedó guardada |
| E18 | Repaso final, antes del cierre | usuario lo pidió de nuevo: el titular volvió a llamar al repaso, y al rehacerlo se vio que estaba incompleto | Se afirmó que Ley Chile entrega el mismo texto sin notas, con 2 de las 12 normas comparadas palabra por palabra, y que en el encargo 3 bastaba cambiar el archivo, sin correrlo. Tampoco se corrieron el censo ni la compuerta de cierre, que el repaso pide | Lo que se da por bueno se mide (habilidad `repaso`, paso 1; CLAUDE.md §9, marcador de fuente) | Se tomó una muestra como si fuera el total, y una consecuencia probable como si estuviera probada | CLAUDE.md §9 y la habilidad `repaso` | PAT-02, muestra presentada como si cubriera las 12 normas | `afirmar-sin-leer`: «basta» o «es el mismo» sobre un cambio que no se ha corrido | 2 (E10 y E11, misma causa) | ninguno: el encargo 3 no se había redactado. Habría borrado 3 relaciones verdaderas del sitio |
| E19 | Actualización de `ESTADO.md` durante la sesión | asistente lo señaló espontáneamente: al leer el protocolo de cierre, antes de entregar el paquete | `ESTADO.md` se editó con la sesión abierta, y la última edición quedó sin commit: habría detenido `/cierre` en sus precondiciones | SETTINGS §2.1bis: `ESTADO.md` se escribe después del traspaso, nunca antes | Se trató como un documento vigente más, sin mirar que lo escribe el cierre | SETTINGS §2.1bis | PAT-07, regla del cierre no aplicada mientras la sesión estaba abierta | `restriccion-no-propagada`: edición de `ESTADO.md` antes de que exista el traspaso nuevo | 0 | ninguno: volvió a su versión publicada y su contenido viaja en el paquete |

### Registro de fricciones

- friccion: el repaso final se presentó como terminado y hubo que pedirlo otra vez → se rehízo con las comprobaciones del kit y corrigió una afirmación (E18).
- friccion: varios pasos en el computador llegaron juntos → se siguió de a uno, como pidió el titular.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| 263 documentos descargados | `40_salidas/intermedios/textos_por_cargar/`, en la máquina con macOS, sin versionar | La lista maestra tiene el enlace oficial y la huella de cada uno. Entran al repositorio con los encargos 3 y 4 |
| Versión en Word del borrador de la ruta, vista en Excel de la lista maestra y dos anexos en PDF para las solicitudes | Conversación | Salen de archivos versionados: el borrador, el CSV y las tablas de `20270101_documentos_por_conseguir_v1.md` |
| Dos tareas programadas | Cuenta del titular | Sus instrucciones están en `50_documentacion/activa/50_busqueda_mensual.md` |
| Carpeta de casos del piloto | Carpeta institucional del proyecto | No debe estar en el repositorio. Está vacía, y `CLAUDE.md` §11.2 dice cómo se encuentra |
| Guiones con que se midió y se armó la lista | Entorno temporal de la sesión | Son medios: sus resultados están en los documentos, y lo que se mantiene está en `tests/revisar_lista_maestra.R` |

La sesión no escribió en la base de conocimiento del Project. En la memoria del Project hay un resumen del estado y las reglas del titular sobre la interfaz, la lista maestra, los correos y la dirección del sitio; todo está también en el repositorio.
