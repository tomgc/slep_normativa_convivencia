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
| D059 | Resolución Exenta 808, de 2026, revisión de mochilas | 11 | Escaneo | Transcribir y cargar |
| D105 | Resolución Exenta 193, de 2018, embarazo | 18 | Escaneo | Ver «Direcciones publicadas» |
| D076 | Dictamen 75, de 2025, situación económica | 10 | Reconocimiento automático del propio PDF | Cargar como transcripción sin revisar |
| D106 | Resolución Exenta 586, de 2023, autismo | 26 | Texto digital | Cargar como norma nueva, ver abajo |
| D107 | Resolución Exenta 707, de 2022, no discriminación | 44 | Texto digital | Cargar |
| D196 | Orientaciones para implementar la Ley 21.809 | 15 | Texto digital | Cargar como orientación |
| D120 | Plan de acompañamiento y respuesta a la desregulación | 62 | Texto digital | Cargar como orientación |
| D133 | Protocolo de vulneración de derechos, JUNJI | 77 | Texto digital | Cargar como orientación |
| D227 | Protocolo de maltrato y agresiones sexuales, JUNJI | 81 | Texto digital | Cargar como orientación |

Son 12 documentos: seis con texto digital, uno con reconocimiento automático y cinco escaneos (92 páginas por transcribir).

**No entran:** la Resolución Exenta 812 (D108), porque la que está en el sitio es la misma, página por página, y el protocolo de Integra (D134), que no está publicado.

## Direcciones publicadas

- **Resolución Exenta 193.** La que está en el sitio empieza en la tercera página del documento completo: le faltan las dos primeras. Si se reemplaza el archivo, la dirección «página 1» pasaría a mostrar otra página. Cada dirección publicada tiene que seguir llevando al mismo texto: las 16 de hoy conservan su identificador y las dos nuevas reciben uno propio.
- **Circular 586.** Lo que está en el sitio es una lámina informativa de una página, no la circular. La circular completa entra como documento aparte, y la lámina queda, con un aviso que lleva a ella.

## Qué le falta al programa

1. Un tipo para lo que no es norma: orientaciones y protocolos. Hoy no existe, y cada lugar que enumera los tipos tiene que conocerlo (páginas de tema, índice por tipo, buscador y cabecera).
2. Dividir las circulares con texto digital por sus títulos numerados. Hoy `rex_181_celulares` y `rex_482` se muestran como un solo bloque. Cambiarlas agregaría direcciones y no movería ninguna.
3. La relación «modifica» entre dos resoluciones: hoy solo sale de las notas de Ley Chile.

## Decisiones del titular, de a una y con maqueta

1. Cómo se ve un documento que orienta y no obliga. Recomendación: su propio tipo, «Orientación o protocolo», con una línea bajo el título que diga que no es una norma y quién lo emite.
2. Si la Resolución Exenta 860 muestra aviso en los puntos que cambió la 651. Recomendación: sí, con el mismo formato de «Última modificación».

## Riesgos

- La transcripción corre solo en la máquina con macOS (`00_ocr_documentos.R`), y su texto no es una cita hasta que convivencia lo revise.
- La circular de medidas disciplinarias, anunciada en la Resolución Exenta 852, puede salir antes del encargo. Si sale, entra primero a la lista maestra.
