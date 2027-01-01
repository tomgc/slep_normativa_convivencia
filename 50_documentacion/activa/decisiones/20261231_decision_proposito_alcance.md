# Decisión: propósito y bordes del proyecto

> **Destino:** `50_documentacion/activa/decisiones/20261231_decision_proposito_alcance.md`
> **Fecha:** 2026-12-31, sesión 6. **Autor:** Área de Monitoreo, con asistencia del asistente de chat.
> **Origen:** definición del titular y entrevista de cuatro rondas del mismo día. Lo marcado **(propuesto)** no se preguntó: espera aprobación.
> **Relación con lo anterior:** amplía `20260825_decision_funcionalidad_sitio.md` y manda sobre ella donde difieran (§10).
> **Respaldo:** `50_documentacion/andamios/20261231_propuesta_motor_sin_ia_externa_v1.md` y `50_documentacion/andamios/20261231_mapa_fuentes_corpus_v1.md`.

---

## 1. Propósito

Un motor de búsqueda avanzado para la asesoría en convivencia educativa. Una persona experta describe una situación, sin datos de identificación, y recibe lo que conviene tener presente antes de responder, con su fundamento en la normativa vigente en Chile.

Complementa la experiencia del equipo. No decide por él ni corrige su criterio: le ahorra tiempo y le asegura las mejores fuentes para los procedimientos que emprende, las recomendaciones que da a los establecimientos y las acciones que impulsa.

## 2. Para quién

| Etapa | Quiénes | Acceso |
|---|---|---|
| Piloto | Equipo de convivencia del SLEP Costa Central | Sitio abierto, con rótulo «en calibración» (propuesto) |
| Después | Se suman los equipos de convivencia de los establecimientos | Abierto, sin cuentas |

## 3. Bordes

| El motor sí | El motor no |
|---|---|
| Reconoce de qué trata la situación y deja corregirlo | Decide qué hacer ni qué sanción corresponde |
| Muestra una orientación escrita y firmada por convivencia | Redacta respuestas propias |
| Cita el artículo literal, con su fuerza y su vigencia | Presenta una guía o una noticia como si obligara |
| Dice qué no está resuelto o no está en el corpus | Rellena un vacío con una suposición |
| Responde con la norma de hoy y avisa si antes regía otra | Reconstruye el derecho vigente en cualquier fecha pasada |
| Cubre todos los niveles, desde el jardín infantil hasta la educación de adultos | Cubre contabilidad, infraestructura, planes de estudio ni educación superior |

Comparar los reglamentos internos de los establecimientos con la normativa (backlog, entrada 32) queda fuera hasta terminar el piloto (propuesto).

## 4. Cómo responde

1. **Reconoce la situación** con un modelo de lenguaje pequeño que corre en el computador de quien pregunta. El texto no viaja a ningún servicio externo.
2. **Orienta** con la ruta firmada de ese tipo de situación.
3. **Fundamenta** con los artículos más cercanos, en texto literal.

Cada ruta trae cuatro contenidos: pasos obligatorios y plazos, qué averiguar antes de responder, a quién avisar o derivar, y qué no está resuelto. Si no hay ruta firmada, el motor lo dice y muestra solo los artículos.

Las cuatro primeras rutas: violencia y acoso entre estudiantes; expulsión y medidas disciplinarias; vulneración de derechos y denuncia; desregulación, autismo e inclusión.

## 5. Corpus

Alcance **Integral**, cargado por tandas: 106 fuentes, de las que 85 hay que conseguir o actualizar (fuente: mapa de fuentes §2). Las leyes transversales entran por artículos. Toda fuente declara su fuerza: obliga, interpreta, orienta o resolvió un caso. Los tratados entran por el decreto que los promulgó en Chile, de modo que el invariante de derecho chileno se mantiene.

## 6. Invariantes

Siguen vigentes los cuatro de 2026-08-25 (fuente visible, cita literal, solo derecho chileno, nada interpretativo sin firma) y se agregan tres:

5. 🔒 **La situación no sale del computador de quien pregunta.** El sitio público no la envía ni la guarda.
6. 🔒 **Los casos del piloto nunca entran al repositorio**, que es público. Tampoco sus representaciones numéricas, porque de ellas se puede recuperar parte del texto. Al sitio llegan solo ejemplos redactados de nuevo.
7. 🔒 **Una noticia nunca funda una orientación.** Informa, con su propia etiqueta.

## 7. Piloto y calibración

- **Registro.** En el piloto se guarda todo: la situación, lo que respondió el motor y la respuesta del equipo. La página genera un archivo, que se guarda en la carpeta institucional de OneDrive del proyecto y que R lee desde ahí. El titular se hace responsable de que no lleve datos personales. Un filtro detiene RUT, correos y teléfonos antes de guardar (propuesto).
- **Comparación.** El equipo responde primero, sin ver el motor; después se comparan las dos respuestas. Mandan los expertos: el motor se ajusta a su criterio.
- **Qué se anota de cada diferencia** (propuesto): el motor omitió algo, agregó algo útil, se equivocó, o hay diferencia de criterio. Esta última no se corrige.
- **Qué aporta cada caso:** formas reales de describir una situación, rutas que faltan y fuentes que faltan.
- **Reserva** (propuesto): uno de cada cuatro casos se guarda sin usar para ajustar y sirve solo para evaluar. Si se ajusta y se evalúa con los mismos casos, el motor parece mejor de lo que es.
- **Salida del piloto** (propuesto): en los casos reservados, ninguna omisión grave (un plazo legal o un deber de denuncia).
- Los registros calibran el motor. No evalúan a las personas.

## 8. Vigencia y novedades

- **Dos vías de aviso:** un cambio puede detectarlo el Área de Monitoreo o el equipo de convivencia.
- **Búsqueda mensual programada** de documentos oficiales y noticias, el día 5 de cada mes. Entrega una lista para revisar; no publica ni escribe en el repositorio.
- **Módulo de novedades** en el sitio, con dos secciones separadas: cambios normativos (qué cambió, desde cuándo y qué rutas toca) y noticias.
- **Reglas del módulo** (propuesto): cada noticia lleva título, medio, fecha, enlace y una frase propia, sin copiar texto ni imágenes; no entran casos donde se pueda reconocer a un estudiante; una persona aprueba antes de publicar.
- Cuando cambia una norma citada en una ruta, la ruta queda marcada «en revisión» hasta que convivencia la confirme.

## 9. Responsables

| Tarea | Quién |
|---|---|
| Firmar las rutas | Equipo de convivencia |
| Detectar cambios normativos | Área de Monitoreo y equipo de convivencia |
| Construir y mantener el motor y el corpus | Área de Monitoreo |
| Descargar los textos oficiales | Área de Monitoreo |
| Cuidar que los casos no lleven datos personales | Titular del Área de Monitoreo |

## 10. Qué cambia de lo ya decidido

| Antes | Ahora |
|---|---|
| D-A, versión del texto por ancla: sin tomar | Se adopta la opción 1, sin la cual no se puede marcar una ruta «en revisión» (propuesto) |
| D-B, búsqueda por significado: diferida hasta tener 100 consultas reales | Se construye ahora: el propósito es recibir situaciones escritas en oraciones |
| D-C, captura de consultas: formulario y dueño por nombrar | La reemplaza el registro del piloto |
| D-D, firma: unidad y forma por definir | Firma convivencia. Falta definir si firma una persona o el equipo con acta |
| Orientación en vivo redactada por un modelo externo | Se descarta. Queda la orientación escrita y firmada |
| `CLAUDE.md` §10: todo el proyecto es clase 1 (R) | El reconocimiento en el navegador es clase 2 (JavaScript). Se declara antes de la primera línea de código |
| `CLAUDE.md` §11.2: rama A, sin datos privados | El sitio sigue en rama A; los casos del piloto siguen la rama B, con raíz de datos propia |
| Orden de resultados por precedencia (2026-09-10) | Sigue vigente para quien busca una norma por nombre o por tema. Se revisan las filas afectadas por las normas nuevas |

## 11. Ruta a marzo de 2027

| Etapa | Cuándo | Qué | Necesita del equipo |
|---|---|---|---|
| 1. Base | Primera quincena de enero | Permitir que entren archivos nuevos al repositorio, congelar las anclas publicadas, reparar la lectura de los PDF, declarar las clases y la raíz de datos del piloto | Nada |
| 2. Núcleo | Enero | Las 28 fuentes del Núcleo y los artículos de denuncia y protección que usan las cuatro rutas | Descargar los textos |
| 3. Rutas y motor | Segunda quincena de enero y febrero | Cuatro rutas en borrador, motor de reconocimiento, página del piloto y módulo de novedades | **Convivencia corrige y firma** |
| 4. Piloto | Desde el inicio del año escolar | Comparación con casos reales y ajuste | Casos y respuestas del equipo |
| 5. Integral | Desde el segundo trimestre | Resto del corpus, más rutas, apertura a los establecimientos | Descargar y firmar |

El plazo depende de la firma, no del código: si convivencia toma vacaciones en febrero, los borradores tienen que estar en sus manos en enero.

## 12. Riesgos aceptados y puntos abiertos

- **Firma solo convivencia**, también en la ruta de vulneración y denuncia, que tiene plazos y deberes penales. Se recomienda pedir una lectura al área jurídica, aunque no firme.
- **Un relato sin nombres puede permitir reconocer a alguien** en una comunidad pequeña. Por eso los casos quedan en la raíz privada.
- **La circular de medidas formativas y disciplinarias está por salir** y cambiará la ruta de expulsión.
- **Abiertos:** quién firma por convivencia y con qué forma; aprobación de lo marcado como propuesto.
