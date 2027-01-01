# Traspaso de cierre v05: slep_normativa_convivencia

## 1. Identificación

- **Proyecto:** `slep_normativa_convivencia`, motor de búsqueda para la asesoría en convivencia educativa.
- **Versión del traspaso:** v05. **Sesión:** 6. **Fecha de cierre:** 2026-12-31.
- **Cubre también la sesión 5** (2026-09-10), que no tuvo traspaso, y el mantenimiento de la cartera entre octubre y diciembre.
- **Foco:** revisar el proyecto completo, definir su propósito y sus bordes con el titular, y aprobar la ruta de desarrollo.
- **Entorno:** estacion_macos. R 4.5.2 y Quarto 1.9.38 fijados en la integración continua.
- **Normativos vigentes, con su encabezado transcrito:** `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y` (POLITICA) y `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo` (SETTINGS). Protocolo de encargos: v1.21, en `encargos_autonomos/` del kit.
- **`main` previo al commit de cierre:** `97eec05` (fuente: `git log`, esta sesión).
- **Archivos de la sesión:** `50_documentacion/activa/50_ruta_desarrollo.md`, `50_documentacion/activa/50_busqueda_mensual.md`, `50_documentacion/activa/decisiones/20261231_decision_proposito_alcance.md`, `50_documentacion/andamios/20261231_escaneo_integral_v1.md`, `50_documentacion/andamios/20261231_mapa_fuentes_corpus_v1.md`, `50_documentacion/andamios/20261231_propuesta_motor_sin_ia_externa_v1.md`, `50_documentacion/andamios/diseno/20261231_respuesta_motor/maqueta.html`, `50_documentacion/andamios/registro_errores_sesion06.md` y `CLAUDE.md` (§11.1 y §11.6).

## 2. Resumen ejecutivo

La sesión partió con un desfase de casi cuatro meses entre el último traspaso y el repositorio, y con el pedido de revisar todo el proyecto y retomar el desarrollo. La revisión mostró una maquinaria sólida con un contenido que no la acompañaba: faltaban normas vigentes, había versiones vencidas y artículos atribuidos a la ley equivocada. El titular redefinió entonces el propósito: no es una biblioteca con buscador, es un motor que recibe una situación y orienta a un equipo experto. En una entrevista de cuatro rondas se fijaron los bordes: sin servicios externos, acceso abierto, corpus integral, rutas firmadas por convivencia y piloto en marzo de 2027. Se levantó un mapa de 109 fuentes y se midió que un modelo de lenguaje pequeño puede reconocer la situación dentro del navegador. El titular aprobó la ruta de nueve encargos. El producto publicado no cambió: el bug del buscador y los defectos del corpus siguen activos, y el encargo 1 es lo primero de la próxima sesión.

## 3. Estado al cierre

**Funciona.** El sitio está publicado y estable, con 25 normas y 806 segmentos con ancla. El pipeline es reproducible: los pasos 30 a 33, corridos desde cero en una copia limpia, dejaron los 28 JSON sin diferencias (fuente: `run_all(to = 33)`, esta sesión). Las compuertas de firma y de coincidencia parcial funcionan.

**No funciona.**

- El buscador pone la respuesta esperada en primer lugar en 0 de 10 consultas históricas, y la encuentra en 8 de 10.
- Sobre revisión de mochilas, el sitio muestra primero el Dictamen 65, sustituido y sin marca, y no conoce la Ley 21.827 ni la Resolución Exenta 808.
- La Circular 586 publicada es una lámina de una página, no la circular. De la Resolución 181 solo está el acto que la aprueba.
- 514 notas al margen están mezcladas dentro del texto de cuatro normas, y 107 artículos no tienen ancla.

**Delta respecto de v04.** Cambiaron el propósito, el alcance y la ruta. El código y el corpus son los mismos.

## 4. Registro detallado de cambios

### 4.1 Revisión integral del proyecto
- **Archivo:** `50_documentacion/andamios/20261231_escaneo_integral_v1.md`. **Categoría:** gobernanza_docs.
- **Qué y por qué:** estructura, código, documentación, itinerario y nueve hallazgos (H1 a H9), porque el último traspaso no describía el repositorio.
- **Verificación:** pipeline corrido en copia limpia, sitio probado en el navegador, censo del kit reproducido con el mismo resultado.

### 4.2 Propósito y bordes
- **Archivo:** `50_documentacion/activa/decisiones/20261231_decision_proposito_alcance.md`. **Categoría:** gobernanza_docs.
- **Qué y por qué:** entrevista de cuatro rondas. Agrega tres invariantes y reemplaza o resuelve las decisiones D-A a D-D.
- **Tensión:** el titular había elegido que la orientación se redactara al momento, y después pidió una alternativa sin servicios externos. Prevaleció la privacidad: se publica solo lo escrito y firmado.

### 4.3 Propuesta de motor sin servicios externos
- **Archivos:** `50_documentacion/andamios/20261231_propuesta_motor_sin_ia_externa_v1.md` y la maqueta en `50_documentacion/andamios/diseno/20261231_respuesta_motor/`. **Categoría:** sitio_navegacion.
- **Verificación:** 13 situaciones inventadas contra el corpus actual y prueba en Chrome. Las respuestas esperadas las fijó el asistente, no convivencia (duda D4).

### 4.4 Mapa de fuentes
- **Archivo:** `50_documentacion/andamios/20261231_mapa_fuentes_corpus_v1.md`, versión 1.1. **Categoría:** corpus_insumos.
- **Qué:** 109 fuentes en 12 materias, con su fuerza, su estado y su respaldo. 26 quedan «por verificar».

### 4.5 Búsqueda mensual programada
- **Archivo:** `50_documentacion/activa/50_busqueda_mensual.md`. **Categoría:** corpus_insumos.
- **Qué:** tarea creada, con primera corrida el 5 de enero de 2027. Entrega una lista; no publica.

### 4.6 Ruta de desarrollo
- **Archivo:** `50_documentacion/activa/50_ruta_desarrollo.md`. **Categoría:** gobernanza_docs.
- **Qué:** seis etapas, nueve encargos, pruebas de término, primera carga de 24 textos y orden de recorte si falta tiempo.

### 4.7 Atribución retirada
- **Archivos:** cuatro documentos de `50_documentacion/`. **Categoría:** gobernanza_docs.
- **Qué y por qué:** sus encabezados declaraban la asistencia de la herramienta, contra SETTINGS §1.2.6. La frase queda en el historial y no se reescribe.

## 5. Backlog acumulativo

Ver `50_documentacion/activa/backlog_acumulativo.md`. Esta sesión agrega diez entradas, dos de ellas de la sesión 5. El objetivo del proyecto que abre ese archivo describe el propósito anterior: manda la decisión del 2026-12-31.

## 6. Bugs de la sesión

Ninguno se corrigió. Los nueve hallazgos tienen síntoma, evidencia y causa en la revisión integral, §6. Destino de cada uno:

| Hallazgo | Síntoma | Se corrige en | Patrón aprendido |
|---|---|---|---|
| H1, H2 | Faltan la Ley 21.827 y las Resoluciones 808 y 852 | Encargos 1 y 4 | Un corpus normativo sin vigilancia vence sin avisar |
| H3 | LGE, Decreto 315 y Estatuto Docente en versiones que no rigen | Encargo 4 | La versión se lee de la ficha del PDF, no de un traspaso |
| H4 | Notas al margen dentro del texto; artículos sin ancla | Encargo 3 | El PDF tiene columnas: la posición es un dato |
| H5 | `.gitignore` esconde archivos nuevos en cuatro rutas | Encargo 1 | Un archivo ignorado no aparece como pendiente |
| H6, H7 | Artículos atribuidos a la ley modificatoria; transitorios sin marca | Encargos 3 y 4 | La cita nombra la ley que contiene el artículo |
| H8 | 35 anclas dependen de un conteo | Encargo 2 | Un identificador público no puede depender de sus vecinos |
| H9 | `vigente` por defecto y sin fuente en 24 de 25 normas | Encargo 3 | Un valor por defecto se lee como un hecho |

## 7. Aprendizajes y restricciones descubiertas

- **Abrir el archivo antes de darlo por presente.** El catálogo decía «Circular 586» y el PDF era una lámina de una página. Si se viola, una ruta se funda en un resumen.
- **El reconocimiento del tema es más confiable que el orden de los artículos.** Dos modelos juntos aciertan el tipo en 11 de 13 situaciones; el artículo esperado queda primero en 4 de 10 consultas históricas. Por eso la orientación se apoya en rutas firmadas y el orden combina significado y reglas.
- **El modelo se puede recortar sin perder nada.** Al dejar solo el vocabulario en español bajó de 118 a 33 MB con los mismos resultados.
- **GitHub Pages no permite usar varios hilos en el navegador.** La medición se hizo con uno, que es la condición real.
- **Un relato sin nombres puede ser un dato personal.** Los casos del piloto nunca entran al repositorio, ni sus vectores.
- **Ley Chile tiene una interfaz oficial con clave.** Límite de 500 solicitudes por día, prohíbe replicar el servicio y su documentación menciona una licencia sin obras derivadas.

## 8. Decisiones de diseño

| Decisión | Alternativas | Razón | Dónde |
|---|---|---|---|
| Motor sin servicios externos, con rutas firmadas | Redacción externa al momento; modelo en servidor propio | El texto de la situación no sale del computador y el invariante de firma queda intacto | Decisión de propósito, §4 |
| Corpus Integral, por tandas | Núcleo; Exhaustivo | Asesoría completa que se puede mantener al día | Mapa, §2 |
| Una situación completa antes que cuatro a medias | Construir por capas | El formato se corrige en enero con una ruta, no en marzo con cuatro | Ruta, §2 |
| El encargo v12 no se vuelve a emitir | Ejecutarlo antes del motor | Ordenaba un buscador que el motor reemplaza; sus reglas entran en el encargo 5 | Ruta, §3 |
| Firma solo convivencia | Convivencia y jurídico | Decisión del titular | Decisión de propósito, §9 |
| La dirección del sitio no cambia | Trasladarlo | El titular avisa cuando haya servidor institucional | Decisión de propósito, §12 |

Siguen firmadas las cuatro reglas de precedencia y las once respuestas al log del v11 (D-01 a D-11), con las recomendaciones que el v04 registró.

## 9. Constantes y parámetros

Sin cambios en el código; vigentes en `10_utils/10_configuracion.R`. Parámetros medidos que todavía no viven en código y que el encargo 5 necesita:

| Parámetro | Valor medido |
|---|---|
| Modelos | `Xenova/paraphrase-multilingual-MiniLM-L12-v2` y `Xenova/multilingual-e5-small`, versión `onnx/model_quantized.onnx`, 384 dimensiones, promedio de tokens y norma 1 |
| Prefijos del segundo modelo | `query: ` para la situación y `passage: ` para el corpus |
| Fragmentos | 150 palabras con avance de 110, precedidos por tipo, número y artículo: 2.194 |
| Vocabulario conservado | 28.617 piezas: las de las 60.000 palabras más frecuentes del español (en minúscula y con mayúscula inicial), las del corpus y toda pieza de hasta dos caracteres |
| Índice | Enteros de 8 bits, 0,84 MB por modelo |
| Tipo de situación | Suma de las dos similitudes, cada una estandarizada |
| Navegador | Un hilo. Consulta de 0,13 segundos; primera carga de 56 segundos en un equipo lento con 10 Mbps, sin comprimir |

## 10. Arquitectura de archivos

Escáner regenerado en este cierre. Carpetas nuevas: `50_documentacion/andamios/diseno/20261231_respuesta_motor/`. El censo del kit da 7 desvíos estructurales y 1 menor; la tabla para resolverlos está en la revisión integral, §3. `50_documentacion/activa/50_ordenacion_repositorio.md` no existe.

## 11. Pendientes y ruta sugerida

### 11.1 Inventario

| # | Pendiente | Tipo | Impacto | Depende de | Complejidad | Principios y precauciones | Enfoque | Criterio de éxito |
|---|---|---|---|---|---|---|---|---|
| P1 | Encargo 1: avisos urgentes y puerta abierta | Bug activo | Alto: el sitio orienta mal hoy | Nada | Media | No tocar anclas; declarar clases y raíz de datos antes de escribir código de clase 2 | Ruta, §3; aplicar la propuesta del kit para `.gitignore` ampliada a las cuatro rutas | Las cuatro rutas dejan de estar ignoradas y ningún resultado aparece sin tipo ni estado |
| P2 | Encargo 2: anclas congeladas y pruebas en la integración continua | Deuda técnica | Alto | P1 | Media | Anclas públicas estables; fijar también los paquetes de R | Lista versionada y dos casos plantados | Con una ancla borrada a propósito, la publicación se detiene |
| P3 | Encargo 3: lectura de documentos (H4, H7, H9) | Bug activo | Alto | P2 | Alta | Cita literal; no corregir texto | Separar por posición, no por patrón | 0 notas dentro del texto y 107 artículos recuperados |
| P4 | Encargo 4: primera carga de 24 textos (H1, H2, H3, H6) | Funcionalidad | Alto | P3 y P10 | Alta | Delegación registrada y limitada en `20_insumos/` | Ruta, §5; lo reemplazado queda como histórico | La cita del acoso dice «Ley General de Educación, artículo 16 B» |
| P5 | Encargos 5 y 6: motor y página de orientación | Funcionalidad | Alto | P4 | Alta | Ninguna conexión después de cargar; solo lo firmado | §9 de este traspaso y la maqueta | Tipo correcto entre los tres primeros en 9 de 10 situaciones de convivencia |
| P6 | Encargos 7, 8 y 9: registro, novedades y ensayo | Funcionalidad | Alto | P5 | Media | Ningún caso en el repositorio | Ruta, §3 | Un ensayo con cinco casos ficticios termina sin ayuda |
| P7 | Borrador de la primera ruta: violencia y acoso | Contenido | Alto: fija el plazo | Textos 1 a 8 de la primera carga | Media | Cada afirmación con su artículo | Redactar en la sesión, sin encargo | Listo el 13 de enero para la primera reunión |
| P8 | Quién firma por convivencia y con qué forma | Bloqueante de la firma | Alto | Primera reunión | Baja | Cambia el contrato de `validado_por` | Preguntarlo en la reunión | Nombre o acta definidos antes del 1 de febrero |
| P9 | Vigilar la circular de medidas disciplinarias y la vigencia de la Ley 21.719 | Documentación | Medio | Búsqueda mensual | Baja | Confirmar en fuente oficial | Leer la corrida del 5 de enero | Cada una con su estado y su enlace |
| P10 | Descargar 24 textos, pedir la clave de Ley Chile, crear la carpeta de casos y fijar dos reuniones | Bloqueante de P4 | Alto | Titular | Baja | Probar en cada PDF si el texto se selecciona | Ruta, §4 | Hecho el 8 de enero |
| P11 | Huella de caché del paso 30 sin versión de código | Deuda técnica | Medio | P3 | Baja | Toda huella incluye la versión del código | Incluirlo en el encargo 3 | Cambiar el extractor invalida la caché |
| P12 | Desfase documental: 6 rutas rotas, 3 citas viejas a `CLAUDE.md` y 3 afirmaciones del `README.md` | Documentación | Bajo | P1 | Baja | Editar solo lo falso | Incluirlo en el encargo 1 | El `README.md` describe el propósito vigente |
| P13 | Ordenación del repositorio y bloque 6 de versionado | Deuda técnica | Medio | P1 | Media | No renombrar evidencia congelada | Sesión propia, después del piloto | Censo en cero |
| P14 | 22 borradores de piezas sin respuesta escrita | Contenido | Bajo | Informe del piloto | Baja | No publicar sin firma | Decidir si pasan a rutas o se archivan | Cada borrador con destino |
| P15 | Herencias menores del v04: `pagina_pieza()`, `on.exit()` en `Rscript`, `MAX_BLOQUES_FICHA`, `indice-tema.html`, alias repetidos en cada página, e instrumental del cierre (P11 del v04) | Deuda técnica | Bajo | Encargo que toque cada archivo | Baja | Cambio quirúrgico | Resolver al pasar | Ninguna sobrevive al encargo 6 |
| P16 | `registro_errores_sesion05.md` no está en el repositorio | Documentación | Bajo | Titular | Baja | No reconstruirlo de memoria | Si aparece, se deposita en `50_documentacion/andamios/` | El archivo queda versionado o se declara perdido |

Reemplazados o resueltos del v04: P1 pasa al encargo 5; P2 y P9, a los encargos 5 y 6; P3, a la decisión de propósito; P4, aprobado por el titular; P6, a P4; P7, a las rutas; P8 es el P11 de esta tabla; P10 es el P13.

**Hallazgo del kit registrado aquí:** `.gitignore` ignora `40_salidas/` completa (diagnóstico `202612_fundacional` del kit, carpeta del proyecto). Su propuesta cubre una de las cuatro rutas de H5. Se decide aplicarla ampliada, en el encargo 1.

### 11.2 Evaluación de deuda técnica

- **Zona frágil 1:** la extracción de PDF y la numeración de anclas se sostienen mutuamente. Tocar la primera sin congelar la segunda rompe citas publicadas.
- **Zona frágil 2:** la integración continua no corre `tests/` y los paquetes de R no están fijados.
- **Zona frágil 3:** el tema se asigna con una sola aparición de una palabra, y «medidas disciplinarias» marca 22 de 25 normas.
- **Oportunidad:** si la interfaz de Ley Chile entrega el texto por artículo, la extracción de leyes y decretos deja de ser necesaria.

### 11.3 Auditoría de cierre (política 5.6, preguntas «Cierre»)

| # | Pregunta | Respuesta |
|---|---|---|
| 2 | ¿El pipeline corre de cero sin intervención manual? | **Parcialmente.** Los pasos 30 a 33, sí, en copia limpia. No se corrió el render ni el índice. P11 vigente. |
| 5 | ¿Cada transformación crítica tiene check de validación? | **Parcialmente.** Existen, pero `tests/` no corre en la integración continua (P2). |
| 6 | ¿Los outputs son reproducibles e idempotentes? | **Sí.** 0 diferencias en los 28 JSON, en otro sistema y otra versión de R. |
| 7 | ¿Decisiones metodológicas como constantes nombradas? | **Parcialmente.** `MAX_BLOQUES_FICHA` sigue fuera (P15). |
| 8 | ¿Nombres sin tildes, ñ ni espacios? | **Sí.** 0 en la revisión y en los archivos nuevos. |
| 9 | ¿La guarda `asegurar_locale_utf8()` sigue instalada, idéntica a la plantilla, y se la vio fallar? | **Sí.** Idéntica a la plantilla en esta sesión. Su falla se vio en el encargo v11, no en esta sesión. |

### 11.4 Salida de la compuerta de dudas

Nueve dudas registradas. Ninguna exige cerrarse antes de terminar la sesión.

| # | `supuesto` | `predicado` | `medicion` |
|---|---|---|---|
| D1 | La lista de fuentes de la Resolución 852, leída en una copia de terceros, es la oficial | La sección III del PDF oficial trae las mismas 34 fuentes | Abrir el PDF de la Superintendencia y cotejar la lista con el mapa |
| D2 | Las 26 fuentes «por verificar» existen con ese número y están vigentes | Las 26 aparecen en Ley Chile o en su organismo, sin derogar | Buscar cada número al descargar su tanda |
| D3 | El motor también corre en un teléfono | En un teléfono de gama media, la primera carga baja de 60 segundos y la consulta de 1 | Abrir la página del encargo 5 en un teléfono |
| D4 | Las respuestas esperadas de las 13 situaciones coinciden con el criterio experto | Convivencia confirma al menos 11 de 13 | Mostrar la tabla del anexo de la propuesta en la primera reunión |
| D5 | La interfaz de Ley Chile entrega el texto separado por artículo | La respuesta de la norma 1226950 trae cada artículo como elemento propio | Una solicitud con la clave, desde R |
| D6 | La tarea mensual corre y entrega lo pedido | La corrida del 5 de enero trae las dos tablas y los tres pendientes | Abrir la corrida |
| D7 | Las Circulares 193 y 812 existen con texto digital | El PDF descargado tiene más de 0 palabras | `pdftools::pdf_text()` sobre cada archivo |
| D8 | La Ley 21.719 rige desde el 1 de diciembre de 2026 | Ley Chile muestra esa fecha y no hay ley de postergación publicada | Consultar la norma y el boletín 18.623-07 |
| D9 | Los instrumentos de `tests/` siguen dando lo mismo en el repositorio de hoy | 806 segmentos, 848 destinos y 8 de 10 consultas presentes | `Rscript tests/inventario_anclas.R` y `Rscript tests/medir_buscador.R` |

De las ocho del v04: D1 y D2 las absorben las situaciones de convivencia; D3 pasa a D3; D5 y D6 pierden objeto con el nuevo propósito; D9 pasa a D9; D10 y D11 quedaron resueltas por el cierre anterior.

### 11.5 Auditoría de cifras

Omitida por gatillo verificado: `50_documentacion/andamios/logs/auditorias_log.md` no existe (fuente: listado de la carpeta, esta sesión).

### 11.6 Ruta sugerida para la próxima sesión

1. **Encargo 1 (P1).** Corrige lo que hoy orienta mal y permite que entren los textos nuevos. Criterio: el de P1.
2. **Borrador de la primera ruta (P7),** mientras corre el encargo. Criterio: listo el 13 de enero.
3. **Encargo 2 (P2).** Criterio: los dos casos plantados.

**Conviene diferir:** ordenación del repositorio (P13), piezas en borrador (P14) y comparación de reglamentos internos.

## 12. Instrucciones específicas para la próxima sesión

- ⚠️ NO tocar la extracción ni la segmentación sin las anclas congeladas (encargo 2).
- ⚠️ NO dar una fuente por presente por su nombre o su fila en el catálogo: contar las páginas y leer la primera.
- ⚠️ NO revisar a mano las 48 páginas transcritas de la Resolución 482: quedó sin efecto.
- ⚠️ NO escribir en `20_insumos/` fuera de la delegación aprobada: encargos 1, 4 y 8, limitados a los 24 textos, sus metadatos con fuente y las novedades aprobadas.
- ⚠️ NO escribir código de clase 2 antes de declararlo en `CLAUDE.md` §10.
- ⚠️ NO guardar un caso, ni sus vectores, en el repositorio.
- ⚠️ NO volver a plantear la dirección del sitio ni quién autoriza publicar: el titular avisa cuando haya servidor institucional.
- ⚠️ NO agregar al campo «Autor» nada más que el Área de Monitoreo.
- ✅ ANTES de emitir el encargo 1, leer el protocolo de encargos vigente del kit y revalidar cada ruta contra el árbol de ese día.
- ✅ ANTES de cargar una circular, comprobar si su texto se selecciona. Si es un escaneo, pedir la versión digital antes de transcribirla.
- ✅ ANTES de citar una cifra de esta sesión en un encargo, recontarla en R: se obtuvieron con herramientas del entorno.
- 🔒 Cita textual, trazabilidad por insignia, solo derecho chileno, anclas públicas estables, reproducibilidad de `40_salidas/`, firma humana sobre todo lo interpretativo, relaciones derivadas de metadatos, la situación no sale del computador, los casos no entran al repositorio y una noticia nunca funda una orientación.

## 13. Fragmentos de código de referencia

Sin patrones nuevos; los estables viven en `CLAUDE.md` §11 y los parámetros del motor, en el §9 de este traspaso.

## 14. Síntesis para la apertura

- **Dónde quedó:** El propósito, los bordes, el mapa de 109 fuentes y la ruta de nueve encargos están aprobados y versionados. El producto publicado no cambió desde septiembre: el buscador acierta en primer lugar 0 de 10 y el sitio orienta mal sobre revisión de mochilas. El piloto parte el 3 de marzo de 2027.
- **Foco propuesto:** encargo 1, avisos urgentes y puerta abierta. Criterio de éxito: los archivos nuevos dejan de estar ignorados en las cuatro rutas, los dictámenes 65 y 78 y las normas 181, 482 y 586 dicen lo que son, y ningún resultado aparece sin tipo ni estado.
- **Acciones al abrir:** (1) leer `50_documentacion/activa/50_ruta_desarrollo.md` y la decisión de propósito; (2) preguntar qué textos de la primera carga ya están descargados y qué fechas tienen las dos reuniones; (3) redactar el encargo 1 con el protocolo vigente; (4) mientras corre, redactar el borrador de la ruta de violencia y acoso.
- **Contingencias:**
  - si la sesión abre después del 5 de enero, entonces leer primero la corrida de la búsqueda mensual.
  - si no hay fecha para la primera reunión el 8 de enero, entonces el piloto parte con las rutas que alcancen a firmarse, aunque sea una.
  - si la clave de Ley Chile no llegó el 11 de enero, entonces el encargo 3 sigue con los PDF.
  - si la Resolución 852 solo existe como escaneo, entonces pedir la versión digital antes de transcribirla.
- **Insumos de la próxima sesión:**
  1. *Normativos (no se adjuntan con el kit o el proyecto conectado):* `POLITICA_PROYECTO.md`, `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`; `SETTINGS_Y_PROMPTS_OPERACIONALES.md`, `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo`.
  2. *Opcionales según el foco:* `CLAUDE.md` del proyecto; protocolo de encargos y su guía, en `encargos_autonomos/` del kit.
  3. *Específicos, se leen del disco:* `traspaso_cierre_v05.md`, `50_documentacion/activa/50_ruta_desarrollo.md`, `50_documentacion/activa/decisiones/20261231_decision_proposito_alcance.md`, `50_documentacion/andamios/20261231_escaneo_integral_v1.md` (§3, §4 y §6) y los PDF que el titular haya descargado.
- **Nota final:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo debajo del mensaje de apertura.

## 15. Errores del asistente

### Sesión 6

Registro tomado de `50_documentacion/andamios/registro_errores_sesion06.md`.

| # | `momento` | `disparador` | `que_paso` | `regla_violada` | `causa_raiz` | `salvaguarda_presente` | `patron` | `gatillo_observable` | `intentos_previos` | `costo` |
|---|---|---|---|---|---|---|---|---|---|---|
| E1 | Ruta de apertura, prioridad 2 | asistente lo señaló espontáneamente | Se fijó como criterio de éxito de la reparación del extractor que ninguna ancla cambiaría, sin leer la función que las numera; el sufijo depende del conteo | SETTINGS §1.2.6, no afirmar el contenido de un archivo no leído; traspaso v04 §12 | Se tomó el invariante documentado como descripción de la conducta del código | SETTINGS, POLITICA §0.6 y traspaso v04 | PAT-01, sobre conducta de un mecanismo | `afirmar-sin-leer`: criterio de éxito sobre `segmentar_por_articulos()` antes de abrir `32_segmentar_articulos.R` | 0 | ninguno |
| E2 | Escaneo de apertura, vía A | asistente lo señaló espontáneamente | Se propuso entregar 9 borradores a convivencia sin haber abierto ninguno; las 21 fichas y preguntas frecuentes tienen la respuesta en blanco | SETTINGS §1.2.6, marcador de fuente | Se leyó el estado de cada archivo y se supuso el resto por lo que dice la pauta | SETTINGS y POLITICA §0.6 | PAT-01, sobre contenido de archivo | `afirmar-sin-leer`: recomendación sobre piezas con solo su encabezado leído | 0 | una recomendación corregida en el turno siguiente |
| E3 | Decisión de propósito y revisión integral | la consola lo señaló al publicar | Los encabezados de dos documentos publicados declaraban la asistencia de la herramienta | SETTINGS §1.2.6, sin atribución a la herramienta | Se copió el encabezado de la decisión del 2026-09-10, que ya traía la frase | SETTINGS §1.2.6 y los ganchos, que no reconocen esa forma | PAT-07, regla leída y no aplicada al encabezado | `restriccion-no-propagada`: campo «Autor» con algo más que el Área de Monitoreo | 0 | cuatro documentos corregidos; la frase queda en el historial |
| E4 | Mapa de fuentes, versión 1 | asistente lo señaló espontáneamente | Se contó la Circular 586 como presente sin abrir el archivo; es una lámina de una página | SETTINGS §1.2.6, no afirmar el contenido de un archivo no leído | Se tomó el nombre del archivo y su fila en el catálogo como prueba de contenido | SETTINGS y POLITICA §0.6 | PAT-01, sobre contenido de archivo | `afirmar-sin-leer`: estado de una fuente asignado desde el catálogo | 1 (E2, misma sesión) | cifras del mapa y de la decisión corregidas después de publicarse |

### Sesión 5

La tabla completa iba en `registro_errores_sesion05.md`, que no llegó a esta sesión ni está en el repositorio (P16). Se registra lo que traía el mensaje de apertura; los campos sin dato se declaran así y no se reconstruyen.

| # | `momento` | `disparador` | `que_paso` | `regla_violada` | `causa_raiz` | `salvaguarda_presente` | `patron` | `gatillo_observable` | `intentos_previos` | `costo` |
|---|---|---|---|---|---|---|---|---|---|---|
| S5-E1 | Sin dato | Sin dato | Un `git status` dejó un `.git/index.lock` que habría impedido commitear | Sin dato | Sin dato | Sin dato | PAT-03 | `comando-entorno`: sin dato del caso | Sin dato | Sin dato |
| S5-E2 | Acuse de apertura | Sin dato | El acuse se entregó como archivo sin destino | Sin dato | Sin dato | Sin dato | PAT-06 | `entrega-sin-destino-o-nombre`: sin dato del caso | Sin dato | Sin dato |
| S5-E3 | Presentación de cuatro decisiones | Sin dato | Cuatro decisiones con alternativas reales se presentaron con una sola recomendación al final | Sin dato | Sin dato | Sin dato | PAT-04 | `otro`: sin dato del caso | Sin dato | Sin dato |
| S5-E4 | Propuesta de precedencia | Sin dato | Se construyó sin cruzarla contra los veredictos de las revisiones externas | Sin dato | Sin dato | Sin dato | PAT-07 | `restriccion-no-propagada`: sin dato del caso | Sin dato | Sin dato |
| S5-E5 | Recomendación de la regla 2 | Sin dato | Se recomendó firmarla sin haber leído `busqueda.html`, el mecanismo que la ejecuta | Sin dato | Sin dato | Sin dato | PAT-01 | `afirmar-sin-leer`: sin dato del caso | Sin dato | Sin dato |

### Registro de fricciones

- friccion: se planteó al final un borde que el titular ya tenía presente → quedó resuelto en la decisión y como instrucción de no volver a plantearlo.
- friccion: el propósito devuelto en la revisión era más estrecho que el del titular → la entrevista lo reemplazó antes de planificar.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| Modelo recortado, vectores y guiones de medición | Entorno temporal de la sesión | El encargo 5 los rehace como componente del proyecto con los parámetros del §9; no se entregan porque no están en el lenguaje de su clase |
| Copias de PDF de terceros usadas para medir (852, 781 y 586) | Entorno temporal de la sesión | Las direcciones de la 852 y la 781 están en el mapa, §8; la 586 con texto digital se leyó en https://www.afunpro.cl/sites/default/files/2024-01/Circular-Ley-de-Autismo.pdf. Al corpus entra solo la versión oficial |
| Tarea programada de la búsqueda mensual | Cuenta del titular | Su instrucción completa está en `50_documentacion/activa/50_busqueda_mensual.md` |
| Calendario visual de la ruta | Conversación | Repite la tabla del §1 de la ruta |
| `registro_errores_sesion05.md` | Sin ubicar | Sus cinco errores están resumidos en el §15; si aparece, se deposita (P16) |

La sesión no escribió en la base de conocimiento del Project. En la memoria del Project hay un resumen del propósito, de la ruta y de la instrucción de no volver a plantear la dirección del sitio; todo está también en el repositorio.
