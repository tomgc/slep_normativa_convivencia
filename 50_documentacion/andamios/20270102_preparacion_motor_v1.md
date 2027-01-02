# Preparación del motor de reconocimiento

> **Destino:** `50_documentacion/andamios/20270102_preparacion_motor_v1.md`
> **Fecha:** 2027-01-02, sesión 9. **Autor:** Área de Monitoreo.
> **Estado:** preparación del encargo del motor (ruta, encargos 5 y 6). No hay código del motor en el repositorio: lo que se probó vive fuera, y el encargo lo escribe con su clase declarada en `CLAUDE.md` §10.
> **Depende de:** `50_documentacion/activa/decisiones/20270102_decision_orden_ley_primero.md` y los textos de `569d1c0`.

## 1. Lo que se midió

Con los 46 documentos de ese commit, partidos en 4.321 trozos, y 43 preguntas de prueba: las 13 situaciones de la propuesta, 20 nuevas sobre las cuatro rutas y las 10 consultas históricas (fuente: corridas de esta sesión, fuera del repositorio).

| Qué se probó | Resultado |
|---|---|
| Reconocer el tipo de situación: correcto en primer lugar | 34 de 43 |
| Reconocer el tipo: correcto entre los tres primeros | 42 de 43 |
| Texto esperado entre los tres primeros, buscando solo por significado | 25 de 43 |
| Lo mismo, con el tipo que reconoce el motor y su lista de textos | 37 de 43 |
| Lo mismo, cuando la persona confirma o corrige el tipo | 43 de 43 |
| Consultas históricas con la respuesta en primer lugar | 8 de 10 |

**Qué enseña.** Lo que hace acertar no es un modelo mejor, es que cada tipo de situación traiga su lista corta de textos. Por eso el tipo se muestra siempre y se puede cambiar con un toque.

**Qué no dice.** Los tipos, las listas, las situaciones y las respuestas esperadas las escribió la misma sesión, así que el resultado real será menor. Las 20 situaciones de convivencia son la prueba de verdad. Tampoco se midió en un teléfono.

## 2. Cambios respecto de lo que se pensaba en diciembre

| Antes | Ahora | Por qué |
|---|---|---|
| Dos modelos juntos | Uno solo, `Xenova/multilingual-e5-small` | Con ejemplos por tipo, uno acierta 34 y 42, y los dos juntos 33 y 43. La descarga baja a la mitad |
| El tipo se reconoce con las palabras clave de los 17 temas | Con una descripción y entre cuatro y seis ejemplos por tipo | El primer lugar pasa de 27 con la descripción sola a 34 |
| Los 17 temas son los tipos | 15 tipos de situación, escritos como los cuenta quien pregunta | Un tema ordena textos; un tipo ordena lo que pasó. «Agresión de un apoderado» no es un tema |
| Un aviso cuando la similitud es baja | Nunca se rechaza por similitud baja | La situación con el puntaje más bajo de las 43 es un relato de abuso sexual. Un umbral la habría dejado fuera |

## 3. Cómo responde

1. **Reconoce.** Compara la situación con cada tipo: promedio de sus dos ejemplos más parecidos, más la descripción. Muestra los tres primeros, con el primero elegido.
2. **Ordena.** Primero la lista del tipo (tabla de la sección 4). Si la lista nombra un documento entero, abre la parte que más se parece a la situación. Después, el resto por significado y palabras, sin lo que dejó de regir ni lo que solo modifica a otra norma.
3. **Avisa lo que no puede faltar.** En violencia y acoso, vulneración de derechos y agresiones con adultos, el plazo de 24 horas para denunciar un delito aparece siempre, sin depender de que el motor lo reconozca (Código Procesal Penal, artículos 175 y 176). Una omisión así es la falla grave que fija la decisión de propósito, §7.
4. **Dice cuando algo no es de convivencia.** Tres grupos de contraste (gestión administrativa, currículum y trámites personales) compiten con los tipos. Detectaron 9 de 14 preguntas ajenas y no rechazaron ninguna de las 43 propias. Si gana uno de ellos, el motor lo dice y deja elegir un tipo igual.
5. **Si nombran una norma,** manda la regla 1 de `50_documentacion/activa/decisiones/20260910_decision_precedencia_buscador.md`. Las siglas cortas van por palabras y no por significado: con «TEA», el modelo puso el autismo en octavo lugar.

## 4. Los tipos de situación

Borrador para la primera reunión con convivencia. Los nombres y los ejemplos los corrige el equipo.

| Tipo | Qué incluye | Textos que van primero, en este orden |
|---|---|---|
| Violencia y acoso entre estudiantes | Agresiones, peleas, amenazas, burlas, hostigamiento o ciberacoso entre estudiantes, dentro o fuera del establecimiento | Ley General de Educación, artículo 16 B; Ley General de Educación, artículo 16 E; Resolución 852, página 15; Código Procesal Penal, artículo 175 |
| Expulsión y medidas disciplinarias | Expulsar, cancelar la matrícula, suspender o sancionar a un estudiante por una falta al reglamento, y el procedimiento, los plazos y la apelación | Ley de Subvenciones, artículo 6º; Ley General de Educación, artículo 16 E; Dictámenes 52 y 77, la parte más cercana |
| Vulneración de derechos y denuncia | Sospecha o relato de maltrato, abuso sexual, negligencia o abandono de un niño, niña o adolescente, y a quién denunciar o derivar | Código Procesal Penal, artículo 175; Código Procesal Penal, artículo 176; Resolución 852, página 15; Ley 21.057, la parte más cercana |
| Autismo, desregulación e inclusión | Estudiantes autistas, con discapacidad o con necesidades educativas especiales: crisis o desregulación emocional, apoyos, reducción de jornada e ingreso al establecimiento | Ley 21.545, artículo 18; Circular 586, la parte más cercana; Circular 707, la parte más cercana; Resolución 852, página 13 |
| Revisión de mochilas y objetos peligrosos | Revisar mochilas, bolsos o casilleros, detectores de metales y porte de armas u objetos prohibidos | Ley General de Educación, artículo 16 J; Resolución 808, la parte más cercana; Resolución 852, página 13 |
| Uso de celulares | Teléfonos, celulares y otros dispositivos móviles en clases: prohibición, excepciones y retención del aparato | Ley General de Educación, artículo 10 bis; Resolución 181 |
| Embarazo, maternidad y paternidad | Estudiantes embarazadas, madres o padres: permanencia, asistencia, evaluaciones y permisos | Ley General de Educación, artículo 11; Circular 193, la parte más cercana; Circular 707, punto IV.4.2 f) |
| Identidad de género | Estudiantes trans o no binarios: nombre social, uso de baños, uniforme y apoyo del establecimiento | Circular 812, la parte más cercana; Circular 707, punto IV.4.2 i) |
| Discriminación | Trato desigual por nacionalidad, origen, religión, apariencia, orientación sexual o situación familiar | Ley General de Educación, artículo 3º; Circular 707, la parte más cercana; Ley General de Educación, artículo 16 B |
| Uniforme y presentación personal | Exigencia del uniforme, costo, excepciones y sanciones por no usarlo | Decreto 215, artículo primero; Circular 707, punto IV.4.2 g); Resolución 852, página 10 |
| Agresiones y conflictos con adultos | Violencia, amenazas o malos tratos entre adultos del establecimiento: apoderados, docentes y asistentes de la educación | Ley General de Educación, artículo 16 B; Ley General de Educación, artículo 10; Ley 21.643, la parte más cercana; Código Procesal Penal, artículo 175 |
| Participación de la comunidad | Consejo escolar, centro de padres, centro de estudiantes y comité de buena convivencia: quiénes lo integran, cuándo sesionan y qué atribuciones tienen | Ley General de Educación, artículo 15; Ley 19.979, artículo 7º; Decreto 24, la parte más cercana; Decreto 565, la parte más cercana |
| Reglamento interno y gestión de la convivencia | Contenido y actualización del reglamento interno, protocolos, plan de gestión y coordinador o encargado de convivencia | Ley General de Educación, artículo 16 E; Ley General de Educación, artículo 15; Resolución 852, página 14 |
| Cobros, matrícula y situación económica | Cobros obligatorios, deudas, útiles, admisión y matrícula condicionadas al pago | Ley de Subvenciones, artículo 6º; Dictamen 75, la parte más cercana; Decreto 565, la parte más cercana |
| Convivencia en educación parvularia | Situaciones en salas cuna y jardines infantiles: agresiones entre niños pequeños, normas, salidas y retiro | Ley General de Educación, artículo 16 E; Resolución 860, la parte más cercana; Resolución 594, la parte más cercana; Resolución 651, la parte más cercana |

**Ejemplos con que se reconoce cada tipo**

| Tipo | Ejemplos |
|---|---|
| Violencia y acoso entre estudiantes | A mi hijo lo molestan todos los días sus compañeros / Unos estudiantes pelearon a golpes en el patio / Le crearon un perfil falso a una alumna para humillarla / Un curso aísla y pone apodos a una compañera / Un estudiante amenazó a otro con pegarle a la salida / Difunden fotos íntimas de una estudiante |
| Expulsión y medidas disciplinarias | El colegio quiere expulsar a un estudiante / Le cancelaron la matrícula a mi hija / Suspendieron a un alumno por una semana / No le renuevan la matrícula por mala conducta / El director puede sancionar sin escuchar al estudiante / Un estudiante llevó un arma y quieren aplicar aula segura |
| Vulneración de derechos y denuncia | Un niño cuenta que su papá le pega / Sospechamos que una alumna sufre abuso sexual / Un estudiante vive solo y nadie lo cuida / Un profesor maltrató a un alumno / Cuándo hay que denunciar un posible delito / La familia no lleva a la niña al médico aunque está enferma |
| Autismo, desregulación e inclusión | Un estudiante con autismo tuvo una crisis en la sala / La escuela no acepta a mi hija por su discapacidad / Un niño se desregula y nadie sabe contenerlo / Le acortaron el horario a un alumno con necesidades especiales / Piden que la mamá acompañe a su hijo autista en clases / Qué apoyos corresponden a un estudiante con diagnóstico |
| Revisión de mochilas y objetos peligrosos | Quieren revisar los bolsos en la puerta / Instalar un detector de metales en el liceo / Un funcionario abrió el casillero de un alumno / Le registraron la mochila a mi hija sin permiso |
| Uso de celulares | Le quitaron el celular a un estudiante / Mi hijo usa el teléfono en clases por una razón médica / El colegio prohibió los teléfonos / No devuelven el aparato que le requisaron |
| Embarazo, maternidad y paternidad | Una alumna está embarazada / Una estudiante que es mamá falta para llevar a su guagua al control / Un estudiante va a ser papá y pide permiso / Le piden a una embarazada que no venga más |
| Identidad de género | Una estudiante trans quiere que la llamen por otro nombre / Un alumno pide usar el uniforme que corresponde a su género / Qué baño puede usar un estudiante trans / Los padres no aceptan la transición de su hijo |
| Discriminación | Se burlan de un niño por ser haitiano / No dejan entrar a un alumno por su corte de pelo / A una estudiante la tratan distinto por su religión / Un colegio rechaza a una familia migrante |
| Uniforme y presentación personal | No dejaron entrar a un estudiante sin uniforme / Exigen comprar el uniforme en una tienda / Una familia no tiene dinero para el buzo del colegio / Pueden sancionar por no usar zapatos negros |
| Agresiones y conflictos con adultos | Una mamá amenazó a la directora / Un apoderado agredió a un docente / Una profesora denuncia acoso laboral / Dos funcionarios se insultaron frente a los niños / Prohibieron la entrada a un apoderado |
| Participación de la comunidad | No han constituido el consejo escolar / Quién puede votar en el centro de padres / El centro de alumnos no puede reunirse / Cuántas veces al año sesiona el consejo |
| Reglamento interno y gestión de la convivencia | Hay que actualizar el reglamento interno / Quién debe ser el coordinador de convivencia / Qué protocolos son obligatorios / Cómo se hace el plan de gestión de la convivencia |
| Cobros, matrícula y situación económica | No le entregan las notas por una deuda / Cobran por dar una prueba / Exigen pagar una cuota para matricular / Condicionan el viaje de estudios a estar al día en los pagos |
| Convivencia en educación parvularia | Un niño del jardín muerde a sus compañeros / En la sala cuna se accidentó una guagua / El jardín dio de baja la matrícula por inasistencias / Quién puede retirar a un niño del jardín infantil |

**Lo que conviene preguntar a convivencia:** si falta un tipo, si alguno sobra y cómo los llaman ellos. «Discriminación» y «Convivencia en educación parvularia» son los dos que más se confunden con otros.

## 5. Parámetros

| Parámetro | Valor |
|---|---|
| Modelo | `Xenova/multilingual-e5-small`, `onnx/model_quantized.onnx` (118.308.185 bytes sin recortar), promedio de tokens y norma 1. Se aloja en el sitio |
| Vocabulario | Recortado como dice el §9 del traspaso v05: 33 MB sin cambiar el resultado. Hay que volver a recortarlo, porque entraron textos nuevos |
| Prefijos | `query: ` para la situación y los ejemplos; `passage: ` para los textos y las descripciones |
| Trozos | 150 palabras con avance de 110, precedidos por el nombre de la norma y el artículo. Sin encabezados, sin resuelvos y sin los documentos que son solo ficha |
| Puntaje de cada texto | El mejor de sus trozos: significado estandarizado, más 0,7 por coincidencia de palabras estandarizada |
| Fuera de la lista | Lo que dejó de regir y los artículos que solo modifican a otra norma que está en el sitio. Siguen en el buscador |

## 6. Pruebas del encargo

| Prueba | Valor |
|---|---|
| Tipo correcto entre los tres primeros, en las 43 preguntas | 40 o más. Hoy, 42 |
| Lo mismo, en las 20 situaciones de convivencia | 18 o más. Es la que decide |
| Consultas históricas con la respuesta en primer lugar | 8 de 10 o más, con las respuestas esperadas de la decisión del 2027-01-02 |
| Ninguna situación de denuncia pierde el plazo de 24 horas | 0 omisiones |
| Después de cargar la página, escribir y consultar no abre ninguna conexión | 0 |
| Las preguntas propias rechazadas como ajenas | 0 |
| El índice sale igual en dos corridas | 0 diferencias |

Las preguntas de prueba viven en `tests/`, escritas como código R, igual que las de hoy.

## 7. Cómo se reparte el trabajo

Un megaencargo con los encargos 5 y 6 de la ruta, si el titular lo prefiere así:

1. Declarar el componente en `CLAUDE.md` §10, con su ruta.
2. Tipos, ejemplos y listas como datos de la curaduría, con una prueba que se detenga si un texto no existe o dejó de regir.
3. Las reglas de orden aprobadas, en el buscador de hoy.
4. El modelo recortado y alojado en el sitio, con su licencia.
5. El índice, construido por el mismo código que consulta, y su paso en el proceso.
6. Reconocer y ordenar, con sus pruebas.
7. La página de orientación: situación, tipo, ruta firmada si existe, textos y lo que no está resuelto. **Necesita una maqueta aprobada** antes de programarse.
8. Documentos.

**Falta antes de redactarlo:** la maqueta de la página.

## 8. Las preguntas de prueba

Inventadas y sin datos de identificación. «S» son las de diciembre, «T» las de hoy y «C» las históricas.

| Id | Situación o consulta | Tipo esperado |
|---|---|---|
| S01 | Un profesor le retuvo el teléfono a una estudiante de séptimo básico durante la clase y dice que no lo devolverá hasta fin de mes. La madre reclama. | Uso de celulares |
| S02 | Una estudiante de segundo medio tiene cinco meses de embarazo y el liceo le propuso terminar el año con guías desde la casa. | Embarazo, maternidad y paternidad |
| S03 | Un niño autista de tercero básico se desreguló en la sala, empujó a un compañero y la escuela decidió reducirle la jornada. | Autismo, desregulación e inclusión |
| S04 | Un estudiante de primero medio pide que se use su nombre social y elegir el baño; la dirección exige una autorización notarial de los padres. | Identidad de género |
| S05 | Un grupo de compañeras creó una cuenta en redes sociales donde se burla todos los días de una niña de sexto básico. | Violencia y acoso entre estudiantes |
| S06 | Un alumno llevó un cuchillo al liceo y la directora quiere echarlo de inmediato. Nos pregunta qué tiene que hacer antes. | Expulsión y medidas disciplinarias |
| S07 | En octubre un colegio avisó a una familia que el próximo año no le dará cupo a su hijo por su mal comportamiento. | Expulsión y medidas disciplinarias |
| S08 | Devolvieron a la casa a un niño porque llegó sin el pantalón del uniforme; la familia dice que no puede comprarlo. | Uniforme y presentación personal |
| S09 | El director de una escuela lleva todo el año sin citar al consejo escolar y los apoderados están molestos. | Participación de la comunidad |
| S10 | La directiva del centro de padres cobra una cuota obligatoria y amenaza con no matricular a quien no pague. | Cobros, matrícula y situación económica |
| S11 | Después de una pelea, el inspector quiere registrar los bolsos de todo el curso a la entrada. | Revisión de mochilas y objetos peligrosos |
| S12 | Un apoderado insultó y golpeó a una profesora a la salida de clases. | Agresiones y conflictos con adultos |
| S13 | Una alumna le contó a su profesora jefe que en su casa la golpean. La escuela no sabe a quién avisar. | Vulneración de derechos y denuncia |
| T01 | Tres alumnos de octavo le esconden la ropa a otro cada vez que hay educación física y lo graban. Viene pasando desde marzo. | Violencia y acoso entre estudiantes |
| T02 | Dos niñas de quinto se agarraron del pelo en el recreo, una sola vez. La mamá exige que se active el protocolo de bullying. | Violencia y acoso entre estudiantes |
| T03 | Circula por whatsapp una foto de una alumna sin ropa que hizo un compañero con inteligencia artificial. | Violencia y acoso entre estudiantes |
| T04 | Un estudiante dejó de venir porque sus compañeros lo amenazan a la salida. La familia dice que el colegio no ha hecho nada. | Violencia y acoso entre estudiantes |
| T05 | En un liceo hubo una riña con varios lesionados y uno terminó en la urgencia. Quieren saber si hay que ir a Carabineros. | Violencia y acoso entre estudiantes |
| T06 | La dirección suspendió a un joven de tercero medio por veinte días mientras resuelve si lo expulsa. | Expulsión y medidas disciplinarias |
| T07 | Un apoderado recibió una carta que dice que a su hijo se le cancela la matrícula por repetir de curso. | Expulsión y medidas disciplinarias |
| T08 | Quieren sacar del colegio a un alumno que rompió los vidrios de la biblioteca. Preguntan quién decide y si se puede apelar. | Expulsión y medidas disciplinarias |
| T09 | A un niño de kínder lo mandaron tres días para la casa por morder a otro. | Convivencia en educación parvularia |
| T10 | Un inspector castigó a todo el curso sin recreo por una semana porque nadie dijo quién tiró la silla. | Expulsión y medidas disciplinarias |
| T11 | Un niño llega todos los días sin comer, sucio y con la misma ropa. Nadie contesta el teléfono en la casa. | Vulneración de derechos y denuncia |
| T12 | Una estudiante de doce años dijo que el pololo de su mamá la toca en la noche. | Vulneración de derechos y denuncia |
| T13 | Una educadora de párvulos vio moretones en la espalda de un niño de tres años al mudarlo. | Vulneración de derechos y denuncia |
| T14 | La psicóloga quiere entrevistar varias veces a una niña que denunció un abuso para tener más antecedentes. | Vulneración de derechos y denuncia |
| T15 | Una mamá acusa a un asistente de la educación de haberle pegado a su hijo en el baño. | Vulneración de derechos y denuncia |
| T16 | Cada vez que suena la alarma, un alumno con espectro autista grita y se golpea la cabeza. Llaman a la mamá para que lo retire. | Autismo, desregulación e inclusión |
| T17 | La mamá de un niño con TEA faltó al trabajo porque el colegio la llamó por una crisis, y el empleador le descontó el día. | Autismo, desregulación e inclusión |
| T18 | Un colegio le pide a una familia que su hija con síndrome de Down vaya solo en la mañana y con una tutora pagada por ellos. | Autismo, desregulación e inclusión |
| T19 | Preguntan si pueden tomar en brazos a un alumno que está tirando mesas en plena crisis para que no se haga daño. | Autismo, desregulación e inclusión |
| T20 | En una escuela dicen que no pueden recibir a un niño autista porque no tienen especialista. | Autismo, desregulación e inclusión |
| C01 | pueden revisar la mochila de un alumno | Revisión de mochilas y objetos peligrosos |
| C02 | se puede usar el celular en la sala de clases | Uso de celulares |
| C03 | es obligatorio tener un encargado de convivencia en el colegio | Reglamento interno y gestión de la convivencia |
| C04 | qué es el bullying | Violencia y acoso entre estudiantes |
| C05 | una alumna embarazada puede seguir yendo al colegio | Embarazo, maternidad y paternidad |
| C06 | cuántos días tiene el apoderado para apelar una expulsión | Expulsión y medidas disciplinarias |
| C07 | quiénes tienen que estar en el consejo escolar | Participación de la comunidad |
| C08 | el colegio puede obligar a los alumnos a usar uniforme | Uniforme y presentación personal |
| C09 | un alumno trans pide que lo llamen por su nombre social | Identidad de género |
| C10 | se puede suspender al alumno mientras dura el proceso de expulsión | Expulsión y medidas disciplinarias |

**Ajenas a la convivencia:** cómo se obtiene la licencia de conducir / cómo se calcula el finiquito de un docente / cómo se solicita la pensión de alimentos / dónde se renueva el pasaporte / Se rompió la caldera del colegio y necesitamos cotizar una nueva. / Cuántas horas de matemática tiene el plan de estudio de quinto básico. / Un proveedor no nos ha pagado la factura del mes pasado. / Qué puntaje se necesita para entrar a medicina.
