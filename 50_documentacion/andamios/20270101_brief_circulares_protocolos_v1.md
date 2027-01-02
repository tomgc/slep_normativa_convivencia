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
- **El programa no muestra un aviso en una página transcrita.** `avisos_articulos` solo se ve en las normas con artículos, y no avisa que lo ignoró. Falta una línea en `30_procesamiento/34_generar_paginas.R`, probada en una copia.
- **Los dos protocolos de JUNJI están escritos para sus propios jardines.** Su texto trata aparte a los que administra otro sostenedor. El aviso aprobado necesita una precisión: el manual de transferencia de fondos de JUNJI (Resolución Exenta 1289, de 2025) pide que cada jardín tenga su propio protocolo y cita los de JUNJI como referencia, pero el convenio de los Servicios Locales obliga a cumplir las directrices de JUNJI. El aviso tiene que decir que un jardín con convenio revise además lo que su convenio le exige.
- **Dos borradores de piezas enlazan a secciones del Dictamen 78 que no existen,** `faq_revision_de_mochilas.md` y `faq_seguridad_y_deteccion.md`. No están publicados.
