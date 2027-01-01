# Propuesta: motor de orientación sin IA externa

Versión 1, 2026-12-31. Responde a la pregunta del titular en la entrevista de propósito: «¿el motor puede recomendar en base al corpus que dispone?». Estado: propuesta, sin decisión.

## 1. Respuesta

Sí. El motor puede reconocer la situación, traer una orientación escrita y firmada por el equipo de convivencia, y mostrar los artículos que la fundan, sin que el texto de la situación salga del computador de quien pregunta. Lo que no puede hacer sin una IA que redacte es escribir una respuesta a la medida de cada caso.

## 2. Cómo funciona

| Paso | Qué hace | Con qué | Quién responde por el contenido |
|---|---|---|---|
| 1. Reconocer | Compara el significado de la situación con los tipos de situación definidos y propone el más cercano. La persona lo confirma o lo cambia | Modelo de lenguaje pequeño y de licencia abierta, que se descarga una vez y corre dentro del navegador. No redacta: convierte texto en números comparables | El equipo define los tipos |
| 2. Orientar | Muestra la ruta de ese tipo: qué tener presente, plazos, qué averiguar antes de responder y qué no resuelve la norma | Texto ya escrito, guardado en el repositorio | Convivencia, con firma |
| 3. Fundamentar | Ordena los artículos más cercanos a la situación, con cita literal, vigencia y enlace | El mismo modelo, sobre el corpus | El texto oficial |

Si no hay ruta firmada para la situación, el motor lo dice y entrega solo el paso 3. Nunca rellena el vacío con texto propio.

**Dónde entra la IA.** Solo al preparar, nunca al responder: sobre textos públicos, redacta borradores de rutas que una persona corrige y firma. Ninguna situación pasa por ahí.

## 3. Qué se midió

Medición de factibilidad del 2026-12-31 sobre el corpus actual (2.194 fragmentos; fuente: corrida de esta sesión sobre `40_salidas/datos/normas/`), con 13 situaciones inventadas, de una o dos oraciones y sin datos de identificación. Detalle en el anexo.

| Prueba (13 situaciones) | Aciertos |
|---|---|
| Buscador publicado, sin sus alias: situaciones sin ningún resultado | 10 |
| Buscador publicado, con alias: norma esperada entre los 3 primeros | 5 |
| Modelo local: artículo o norma esperada entre los 3 primeros | 10 |
| Modelo local: artículo o norma esperada en el primer lugar | 4 |
| Dos modelos locales combinados: tipo de situación correcto en el primer lugar | 11 |
| Dos modelos locales combinados: tipo de situación correcto entre los 3 primeros | 12 |

Lectura: el motor acierta mucho más al reconocer **de qué se trata** que al elegir **el artículo exacto**. Por eso la orientación se apoya en rutas firmadas y el listado de artículos queda como respaldo. El caso que lo muestra es la burla diaria en redes sociales (S05): reconoce el acoso en primer lugar, pero el artículo que lo define aparece recién en el 25.

**Límites.** Las respuestas esperadas las fijó el asistente, no convivencia; 13 casos sirven para saber si el camino es viable, no para declarar una tasa de acierto; no se midió en un navegador real, ni en teléfono, ni en la red de un establecimiento.

## 4. Qué se gana y qué se pierde

| | Esta propuesta | IA externa que redacta |
|---|---|---|
| Privacidad | El texto no sale del computador | Viaja a un proveedor fuera del país |
| Riesgo de inventar | Ninguno en la orientación: es texto firmado | Existe y hay que controlarlo |
| Costo por consulta | Cero | Por uso |
| Cuentas de usuario | No hacen falta por privacidad ni por costo | Necesarias |
| Respuesta a la medida | No: entrega la ruta del tipo de situación | Sí |
| Situación sin ruta escrita | Solo artículos | Responde igual |
| Trabajo del equipo | Escribir y firmar las rutas, y mantenerlas al día | Menor al inicio, revisión permanente |
| Primera visita | Descarga de unos 135 MB (modelo de 118 MB y su vocabulario de 17 MB, medidos); después queda guardado | Inmediata |

La puerta queda abierta: si más adelante la institución dispone de un servidor propio, un modelo abierto podría redactar ahí, sobre las mismas rutas y el mismo corpus. No se ha medido su calidad y no forma parte de esta propuesta.

## 5. Qué cambia respecto de lo ya decidido

- La búsqueda por significado, diferida en la D-B, pasa al centro.
- La respuesta «la IA redacta, con rutas firmadas primero» se reemplaza por «solo se publica lo firmado; el motor elige y ordena». El invariante de firma queda intacto.
- Aparece un componente de clase 2 (JavaScript en el navegador). `CLAUDE.md` §10 dice hoy que todo el proyecto es clase 1: hay que declararlo antes de la primera línea de código, junto con la forma de construir el índice sin Python.

## 6. Hallazgo para el corpus

La Resolución Exenta 181 (celulares) está en el corpus solo como acto que aprueba la circular: falta el cuerpo con las instrucciones (fuente: `40_salidas/datos/normas/rex_181_celulares.json`). Una ruta sobre celulares no puede firmarse completa sin ese texto.

**Recomendación:** adoptar esta propuesta, con una primera ronda de pocas rutas sobre las situaciones más frecuentes, probada con casos reales antes de ampliar.

## Anexo. Situaciones usadas y resultado

Posición de la primera fuente esperada. «Publicado» cuenta páginas de norma entre las cuatro primeras, con alias; «Modelo local» cuenta artículos (modelo `paraphrase-multilingual-MiniLM-L12-v2`, licencia Apache 2.0); «Tipo» es la posición del tema correcto entre los 17 del proyecto, usando solo sus palabras clave actuales y sumando un segundo modelo (`multilingual-e5-small`, licencia MIT).

| Id | Situación | Publicado | Modelo local | Tipo |
|---|---|---|---|---|
| S01 | Un profesor le retuvo el teléfono a una estudiante de séptimo básico durante la clase y dice que no lo devolverá hasta fin de mes. La madre reclama. | No aparece | 2 | 1 |
| S02 | Una estudiante de segundo medio tiene cinco meses de embarazo y el liceo le propuso terminar el año con guías desde la casa. | 1 | 2 | 1 |
| S03 | Un niño autista de tercero básico se desreguló en la sala, empujó a un compañero y la escuela decidió reducirle la jornada. | No aparece | 1 | 1 |
| S04 | Un estudiante de primero medio pide que se use su nombre social y elegir el baño; la dirección exige una autorización notarial de los padres. | 1 | 1 | 1 |
| S05 | Un grupo de compañeras creó una cuenta en redes sociales donde se burla todos los días de una niña de sexto básico. | No aparece | 25 | 1 |
| S06 | Un alumno llevó un cuchillo al liceo y la directora quiere echarlo de inmediato. Nos pregunta qué tiene que hacer antes. | 4 | 6 | 1 |
| S07 | En octubre un colegio avisó a una familia que el próximo año no le dará cupo a su hijo por su mal comportamiento. | Sin resultados | 1 | 9 |
| S08 | Devolvieron a la casa a un niño porque llegó sin el pantalón del uniforme; la familia dice que no puede comprarlo. | 2 | 3 | 1 |
| S09 | El director de una escuela lleva todo el año sin citar al consejo escolar y los apoderados están molestos. | No aparece | 2 | 2 |
| S10 | La directiva del centro de padres cobra una cuota obligatoria y amenaza con no matricular a quien no pague. | 1 | 2 | 1 |
| S11 | Después de una pelea, el inspector quiere registrar los bolsos de todo el curso a la entrada. | 1 | 3 | 1 |
| S12 | Un apoderado insultó y golpeó a una profesora a la salida de clases. | No aparece | 1 | 1 |
| S13 | Una alumna le contó a su profesora jefe que en su casa la golpean. La escuela no sabe a quién avisar. | 4 | 10 | 1 |
