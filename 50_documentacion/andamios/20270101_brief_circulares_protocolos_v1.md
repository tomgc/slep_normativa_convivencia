# Preparación del segundo encargo: circulares y protocolos de las cuatro rutas

> **Destino:** `50_documentacion/andamios/20270101_brief_circulares_protocolos_v1.md`
> **Fecha:** 2027-01-01. **Autor:** Área de Monitoreo.
> Medido sobre los PDF descargados y el commit `8349c49`. Las rutas y las cifras se vuelven a medir antes de redactar el encargo.

## Qué entra

| Fila | Documento | Páginas | Cómo viene | Qué hacer |
|---|---|---:|---|---|
| D060 | Resolución Exenta 852, de 2026, reglamentos internos | 25 | Escaneo | Transcribir en la máquina con macOS y cargar con su rótulo |
| D130 | Resolución Exenta 860, de 2018, reglamentos de parvularia | 32 | Escaneo | Transcribir y cargar |
| D128 | Resolución Exenta 651, de 2026, modifica la 860 | 6 | Escaneo | Transcribir y cargar, con su relación con la 860 |
| D126 | Resolución Exenta 594, de 2019, modifica la 860 | 3 | Escaneo | Transcribir y cargar. La sumó el titular en la decisión 2 |
| D059 | Resolución Exenta 808, de 2026, revisión de mochilas | 11 | Escaneo | Transcribir y cargar |
| D105 | Resolución Exenta 193, de 2018, embarazo | 18 | Escaneo | Ver «Direcciones publicadas» |
| D076 | Dictamen 75, de 2025, situación económica | 10 | Reconocimiento automático del propio PDF | Cargar como transcripción sin revisar |
| D106 | Resolución Exenta 586, de 2023, autismo | 26 | Texto digital | Cargar como norma nueva, ver abajo |
| D107 | Resolución Exenta 707, de 2022, no discriminación | 44 | Texto digital | Cargar |
| D196 | Orientaciones para implementar la Ley 21.809 | 15 | Texto digital | Cargar como orientación |
| D120 | Plan de acompañamiento y respuesta a la desregulación | 62 | Texto digital | Cargar como orientación |
| D133 | Protocolo de vulneración de derechos, JUNJI | 77 | Texto digital | Cargar como orientación |
| D227 | Protocolo de maltrato y agresiones sexuales, JUNJI | 81 | Texto digital | Cargar como orientación |

Son 13 documentos: seis con texto digital, uno con reconocimiento automático y seis escaneos (95 páginas por transcribir).

**No entran:** la Resolución Exenta 812 (D108), porque la que está en el sitio es la misma, página por página, y el protocolo de Integra (D134), que no está publicado.

## Direcciones publicadas

- **Resolución Exenta 193.** La que está en el sitio empieza en la tercera página del documento completo: le faltan las dos primeras. Si se reemplaza el archivo, la dirección «página 1» pasaría a mostrar otra página. Cada dirección publicada tiene que seguir llevando al mismo texto: las 16 de hoy conservan su identificador y las dos nuevas reciben uno propio.
- **Circular 586.** Lo que está en el sitio es una lámina informativa de una página, no la circular. La circular completa entra como documento aparte, y la lámina queda, con un aviso que lleva a ella.

## Qué le falta al programa

1. Un tipo para lo que no es norma: orientaciones y protocolos. Hoy no existe, y cada lugar que enumera los tipos tiene que conocerlo (páginas de tema, índice por tipo, buscador y cabecera).
2. Dividir las circulares con texto digital por sus títulos numerados. Hoy `rex_181_celulares` y `rex_482` se muestran como un solo bloque. Cambiarlas agregaría direcciones y no movería ninguna.
3. La relación «modifica» entre dos resoluciones: hoy solo sale de las notas de Ley Chile.

## Decisiones del titular, de a una y con maqueta

1. Cómo se ve un documento que orienta y no obliga. **Resuelta el 2027-01-01:** `50_documentacion/activa/decisiones/20270101_decision_circulares_orientaciones.md`, sección 1.
2. Cómo se marca en la Resolución Exenta 860 lo que cambió después. **Resuelta el 2027-01-01:** sección 2 del mismo archivo.

## Riesgos

- La transcripción corre solo en la máquina con macOS (`00_ocr_documentos.R`), y su texto no es una cita hasta que convivencia lo revise.
- La circular de medidas disciplinarias, anunciada en la Resolución Exenta 852, puede salir antes del encargo. Si sale, entra primero a la lista maestra.

## Lo que se encontró al preparar las decisiones (2027-01-01)

- **La 860 cambió dos veces, no una.** El PDF oficial es el original de 2018. La 594, de 2019, reemplazó el punto ii del anexo 5 (página 30), y la 651, de 2026, agregó el punto 2.2 del capítulo VI, que el original no trae (va en la página 15). Entre medio hubo otras dos, la 301 y la 349, de 2023, que ya no rigen. En marzo de 2026 la Resolución Exenta 202 dictó otra circular de parvularia, y en abril la 324 la derogó y dejó vigente la 860.
- **Las demás circulares no han cambiado.** La 852, de diciembre de 2026, cita a la 193, la 586, la 808 y la 812 sin modificaciones, y cuando una las tiene lo dice (la 30, «modificada por la 432»). Ley Chile tiene en versión única el extracto de la 707 (1 de enero de 2027) y el de la 586 (agosto de 2025, en una copia). Buscadas además en la web y en el Diario Oficial: no aparece ninguna que las cambie.
- **El programa no muestra un aviso en una página transcrita.** `avisos_articulos` solo se ve en las normas con artículos, y no avisa que lo ignoró. Falta una línea en `30_procesamiento/34_generar_paginas.R`: `aviso_articulo(a),` después de la que escribe «Transcripción sin revisar». Está probada en una copia.
- **Los dos protocolos de JUNJI están escritos para sus propios jardines.** Su texto trata aparte a los que administra otro sostenedor. El manual de transferencia de fondos de JUNJI (Resolución Exenta 1289, de 2025, punto IX.10, fila D280) confirma el aviso aprobado: cada jardín tiene que contar con su propio protocolo, y los de JUNJI van «a modo de referencia».
- **Dos borradores de piezas enlazan a secciones del Dictamen 78 que no existen,** `faq_revision_de_mochilas.md` y `faq_seguridad_y_deteccion.md`. No están publicados.

## Una tarea más, aprobada por el titular el 2027-01-01

La decisión: `50_documentacion/activa/decisiones/20270101_decision_leyes_al_dia.md`, sección 7.

**Un artículo que cambia otra norma lo dice.** En 11 leyes del sitio, 48 artículos muestran el texto que agregaron a otra norma el día en que se dictaron, sin decir si después cambió. Los que se transcriben como artículo aparte ya llevan esa línea («y después cambió. El que rige es…»), y el resto no. Llevan una línea fija, calculada por el programa y no escrita a mano: «Este artículo cambió otra norma. Lo que rige hoy se lee en ella», con su enlace cuando está en el sitio. Se reconocen por cómo empieza el artículo («Introdúcense», «Modifícase», «Efectúanse» y parecidos), y diez de la Ley 19.968 llevan antes un título («Modificaciones al Código Civil.»): un primer recuento que no lo consideró dio 37. Son las leyes 19.968 (10), 21.809 (8), 19.979 (7), 21.430, 21.643 y 21.827 (5 cada una), 20.845 (4), y 20.370, 21.057, 21.545 y 21.801 (1 cada una). El encargo los vuelve a contar y los lee uno por uno antes de poner la línea.

**Y un aviso en el Decreto 24,** artículos 2 y 5, redactado para su aprobación junto con los demás textos del encargo: en un Servicio Local el Consejo Escolar resuelve sobre el calendario y el reglamento interno (Ley 19.979, artículo 8 en el texto que rige en los Servicios Locales, que el sitio ya muestra; lo cambió la Ley 21.040, artículo 79). Corregido el 2027-01-02: decía además que se exige en cada establecimiento desde julio de 2026, y se exige en los que reciben subvenciones o aportes del Estado (Ley General de Educación, artículo 15).

Con esto el encargo queda en nueve tareas, el máximo.

## Los textos que aprobó el titular en las maquetas

Las maquetas se vieron en la conversación. Estos son sus textos, tal como se aprobaron. El encargo los instala sin cambiarlos.

| Dónde | Rótulo | Texto |
|---|---|---|
| Orientaciones del Ministerio, aviso arriba | No es una norma. | El Ministerio explica aquí cómo aplicar la Ley 21.809. Lo que obliga es la ley: para citar una obligación, use la Ley General de Educación (con enlace) |
| Protocolos de JUNJI, aviso arriba | No es una norma. | JUNJI lo escribió para sus propios jardines. En un jardín de otro sostenedor sirve de referencia: lo que se aplica ahí es el protocolo de su reglamento interno. |
| Resolución Exenta 860, aviso arriba | Cambió en dos puntos | Es el texto de 2018. Después se le agregó un procedimiento para dar de baja la matrícula (punto 2.2) y se reemplazó una regla sobre las salidas pedagógicas (anexo 5, punto ii). En cada página va el aviso. Todo lo demás sigue igual. |
| La misma, en los resultados del buscador | | Es el texto de 2018. Cambió en dos puntos, y cada uno lleva su aviso. |
| La misma, página 15 | Aquí falta el punto 2.2, que se agregó después | Dice cómo dar de baja la matrícula de un niño o niña que se ausenta sin justificación. Va antes del punto 3. (Enlace: Resolución Exenta 651, de 2026, página 4) |
| La misma, página 30 | El punto ii cambió en 2019 | El texto que sigue muestra el anterior. El que rige dice que acompaña la salida el personal de aula, y que las familias pueden participar siempre que lo pidan y no alteren la organización. (Enlace: Resolución Exenta 594, de 2019, página 3) |

La línea bajo el título dice el tipo, el año y quién lo emite: «Orientación, 2026. Ministerio de Educación»; «Protocolo, 2025. Junta Nacional de Jardines Infantiles». Las orientaciones sobre desregulación llevan el mismo aviso del Ministerio con su propia ley, la 21.545: ese texto todavía no lo ha visto el titular.
