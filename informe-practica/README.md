# Informe de Práctica Profesional

Escuela de Diseño, Facultad de Arquitectura, Arte y Diseño, Universidad Diego Portales.

| | |
| :-- | :-- |
| **Alumna** | Bernardita Jesús Lobo Baeza |
| **Empresa** | Piruetas |
| **Fecha de realización** | Julio a noviembre de 2026 |
| **Total de horas** | 301 horas |

**[Pendiente: logo oficial de la FAAD]**

## Índice

1. [Introducción](#1-introducción)
2. [Perfil de la organización receptora](#2-perfil-de-la-organización-receptora)
3. [Organigrama de la organización receptora](#3-organigrama-de-la-organización-receptora)
4. [Metodología de trabajo](#4-metodología-de-trabajo)
5. [Carta Gantt](#5-carta-gantt)
6. [Desarrollo](#6-desarrollo)
7. [Conclusiones](#7-conclusiones)
8. [Anexo: registro fotográfico](#anexo-registro-fotográfico)

## 1. Introducción

Durante el segundo semestre de 2026 realicé mi práctica profesional en Piruetas, como apoyo en el proyecto de tesis **Popusíntesis**, que busca popularizar la síntesis sonora a través de hardware y software de fuente abierta, de bajo costo y documentado en español. En total dediqué 301 horas, entre el LID, República 180, mi casa y distintas salidas a terreno.

**[Pendiente: cómo conseguí la práctica]**

Mi trabajo principal fue diseñar las carcasas de los Popusintes en formato Eurorack, modeladas de forma paramétrica en OpenSCAD. En paralelo diseñé la caja de Tacto 48, un amplificador para micrófono piezoeléctrico, trabajé en las correcciones y la fabricación del bote, la caja que reúne varios módulos, y armé mi portafolio web.

En este informe presento la organización en la que realicé la práctica, su metodología de trabajo y cómo me inserté en ella, el cronograma de los proyectos, el desarrollo de cada uno y mis conclusiones. Entre los principales aprendizajes están el valor del registro y de la iteración como formas de diseñar, la importancia del lenguaje dentro del diseño y el trabajo en comunidad.

## 2. Perfil de la organización receptora

Piruetas es **[Pendiente: descripción de Piruetas: ámbito, ubicación, estructura, tamaño, actividades y productos]**.

Uno de sus proyectos principales es **Popusíntesis**, la tesis de doctorado de [Aarón](https://github.com/montoyamoraga) Montoya-Moraga, que busca popularizar la síntesis sonora con hardware y software de fuente abierta, de bajo costo y documentado en español. Dentro de este proyecto se desarrollan los **Popusintes**, una colección de sintetizadores modulares en formato Eurorack, junto con su versión virtual en VCV Rack. Todo el trabajo se publica en repositorios abiertos en GitHub, bajo la organización piruetasxyz, y se trabaja principalmente en el LID y en República 180.

Como referente tomamos a Oskitone, una empresa que tiene como quehacer la educación. Me parece muy admirable y siento que es un movilizante importante para Piruetas: expandir esta pasión por el arte sonoro, hacerlo más cercano y costeable, más entendible y ameno para su comprensión.

### Misión, visión y objetivos

**[Pendiente: misión, visión y objetivos de Piruetas]**

### Recursos humanos y materiales

**[Pendiente: equipo de trabajo, impresoras 3D (Bambu Lab), herramientas y espacios]**

## 3. Organigrama de la organización receptora

**[Pendiente: esquema del organigrama]**

El equipo con el que trabajé durante la práctica estuvo formado por:

| Persona | Rol y tareas |
| :-- | :-- |
| [Aarón Montoya-Moraga](https://github.com/montoyamoraga) | Director de Piruetas y del proyecto Popusíntesis, y supervisor de mi práctica. **[Pendiente: revisar]** |
| [Matías Serrano](https://github.com/misaaaaaa) | Diseño electrónico de las placas, como la de Tacto 48 y la fuente de poder. **[Pendiente: revisar]** |
| [Mateo Arce](https://github.com/matbutom) | **[Pendiente: rol]** |
| [Janis Sepúlveda](https://github.com/janisepulveda) | **[Pendiente: rol]** |
| Bernardita Jesús Lobo Baeza | Diseñadora en práctica: diseño paramétrico de carcasas, fabricación digital y documentación. |

**[Pendiente: cómo visualizo mi rol en cuanto a responsabilidad y jerarquía dentro del equipo]**

## 4. Metodología de trabajo

**[Pendiente: infografía o esquema de la metodología]**

La metodología de trabajo de Piruetas se basa en la **iteración** y el **registro**. Cada pieza se modela con código, se fabrica, se prueba físicamente y se vuelve a ajustar, y cada versión queda registrada.

1. **Modelado paramétrico:** Las piezas se modelan con código en OpenSCAD, con constantes y módulos comunes, para que un cambio en una medida se aplique a todas las piezas.
2. **Fabricación digital:** Las piezas se imprimen en 3D para probarlas.
3. **Prueba física:** Se comprueba que los componentes calcen, se miden las tolerancias y se detectan los problemas.
4. **Ajuste:** Se corrige el código y se genera una nueva versión.
5. **Control de versiones:** Cada versión se graba en la pieza impresa y se registra en Git y GitHub.
6. **Documentación:** El proceso se documenta en Markdown, en español, en repositorios abiertos.

Me inserté en este proceso como responsable del diseño de las carcasas: programaba los modelos, los imprimía, los probaba y registraba cada cambio, en diálogo constante con Aarón, que revisaba los avances y los integraba a los repositorios del proyecto.

Cuando haces una práctica iterativa, debes estar dispuesto a aprender de ese ejercicio en la repetición. No esperas un resultado; la iteración le da el valor, la iteración es la materialización. Por eso, cada vez que nos encontrábamos con un conflicto, me enfocaba en probar los elementos para buscar soluciones desde lo concreto. A la vez, fui organizando mis métodos de registro, volviendo a darle valor como un medio para captar y compartir mis aprendizajes.

## 5. Carta Gantt

La siguiente carta Gantt muestra los proyectos y tareas de la práctica por semana. Varias etapas se desarrollaron en paralelo, como el diseño de los paneles y la lectura de la tesis, o la caja de Tacto 48 y la fuente de poder. Entre la semana 08 y la 09 hubo una semana de receso.

| Tarea | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 |
| :-- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| Inicio y planificación | ■ | ■ | | | | | | | | | | | | | | | | | |
| Popusíntesis y entorno de desarrollo | | | ■ | ■ | | | | | | | | | | | | | | | |
| Paneles y cajas Eurorack | | | ■ | ■ | ■ | ■ | ■ | ■ | | | | | | | | | | | |
| Portafolio web | | | | | | | | ■ | | | | | | | | | | | |
| Proyectos de apoyo | | | | | | | | | ■ | | | | | | | | | | |
| Caja de Tacto 48 | | | | | | | | | | ■ | ■ | ■ | ■ | | | | | | |
| Fuente de poder Eurorack | | | | | | | | | | | | ■ | | | | | | ■ | |
| Salidas y comunidad | | | | | ■ | ■ | ■ | ■ | ■ | | | | | ■ | | | | | |
| Bote v0.1 rev-d y fabricación | | | | | | | | | | | | | | | | | ■ | ■ | |
| Cierre e informe de práctica | | | | | | | | | | | | | | | ■ | ■ | ■ | ■ | ■ |

Las horas por semana están en la tabla "Distribución de trabajo" del [README principal](../README.md).

## 6. Desarrollo

En este capítulo presento los proyectos en los que participé durante la práctica. Para cada uno describo el encargo, cómo lo desarrollé, los fundamentos de las decisiones de diseño, los resultados y su ficha.

### 6.1 Cajas y paneles de los Popusintes

#### Visión general del proyecto

El encargo vino de [Aarón](https://github.com/montoyamoraga), como parte de su tesis Popusíntesis. Consistía en diseñar las carcasas de los **Popusintes**, una colección de sintetizadores modulares, en formato **Eurorack**, para normar las dimensiones, las formas y el lenguaje de los sintetizadores que se producen en Piruetas. Las carcasas debían modelarse con código, para que fueran replicables, modificables y documentadas en español.

Me hizo mucho sentido con la tesis el valor que le estamos dando al modelado 3D con código, no solo para poder hacerlo escalable, lo cual me parece una promesa muy bella, sino también para tomar la responsabilidad de hacer proyectos replicables, que se puedan modificar y potenciar: la **permacomputación** como lo contrario de la obsolescencia programada, pura resistencia. También me hizo sentido usar los sintetizadores como un **instrumento pedagógico**, y facilitar el acceso a hacer ruido y aprender de síntesis, ya que, a veces, solo conocer las posibilidades de aprendizaje puede llegar a ser un privilegio.

Los módulos de los Popusintes están en distintas etapas de desarrollo:

| Estado | Módulo | Función | Ancho |
| :-- | :-- | :-- | :-- |
| En formato Eurorack | ataconso | Interacciones entre dos chips 555 | 5 HP |
| En formato Eurorack | compa | Comparadora | 5 HP |
| En formato Eurorack | secu | Secuenciadora | 10 HP |
| En formato Eurorack | suma | Sumadora (mezclador de tres entradas) | 5 HP |
| En formato Eurorack | atenu | Atenuador de dos canales | |
| Existe en placa, pero no en Eurorack | relo | Relojes | 5 HP |
| Existe en placa, pero no en Eurorack | rerelo | Más relojes | 10 HP |
| Está la idea, pero no el circuito | envo | Generadora de envolventes | 5 HP |
| Está la idea, pero no el circuito | recta | Osciladores de ondas rectangulares | 5 HP |
| Panel para agregar notas de papel | noti | Notas de papel | 10 HP |
| Panel vacío | pane | Panel ciego, sin componentes | 5 HP |

#### Desarrollo

Modelé las carcasas de forma **paramétrica en OpenSCAD**: paneles, cajas y botes que se actualizan desde un mismo código común, con las medidas de cada componente guardadas como constantes. Partí con el panel del módulo Relo, tomando como referencia su versión en VCV Rack, y fui iterando con impresión 3D en la Bambu Lab. En cada versión grabé el número de versión en la pieza, para que cada impresión quedara asociada a su código.

![foto](../semana-05/imagenes/foto-10.jpeg)

*Panel de Relo encajado en su caja: la tolerancia funcionó.*

#### Fundamentos

En las pruebas físicas comprobé que, en los módulos de 4 HP, dos jacks no cabían uno al lado del otro sin dejar un margen demasiado débil. Por eso cambié el ancho de los paneles a **5 y 10 HP**. También unifiqué las perillas a un solo tamaño, porque se montan sobre el mismo potenciómetro y solo cambia la tapa; además, creo que sería incompatible usar perillas de más de 10 mm de diámetro. Propuse usar potenciómetros de eje tipo D, porque permiten fabricar perillas y tapas propias sin que se desgaste el material en exceso.

#### Resultados

Llegué a la versión **0.0.9** de las cajas y paneles, con todos los módulos en 5 y 10 HP. Los cambios quedaron en el código común, así que se aplican a todos los paneles a la vez.

**[Pendiente: impresión de Aarón y del equipo sobre el resultado]**

#### Ficha del proyecto

| | |
| :-- | :-- |
| **Nombre** | Cajas y paneles de los Popusintes |
| **Cliente** | Piruetas, proyecto Popusíntesis |
| **Fechas** | Julio a septiembre de 2026 |
| **Autores** | Bernardita Jesús Lobo Baeza, Aarón Montoya-Moraga |
| **Realización técnica** | OpenSCAD, impresión 3D en PLA (Bambu Lab), Git y GitHub |

### 6.2 Caja de Tacto 48

#### Visión general del proyecto

**Tacto 48** es un amplificador para micrófono piezoeléctrico. El encargo consistía en diseñar su caja, con un conector XLR y un jack TS, en un formato tipo pedal, como una caja de aluminio Hammond 1590A.

#### Desarrollo

Primero diseñé una caja impresa en 3D, la versión **v0.0.1**, para probar que los conectores calzaran. Después pasé a la caja de aluminio 1590A. Antes de diagramar dónde debía ir cada elemento, desarmé un pedal para ver otras soluciones de diseño que han tomado algunas marcas al usar cajas Hammond. Como la caja viene armada, diseñé **guías impresas en 3D** para marcar y perforar sus extremos, y las fui corrigiendo hasta la versión **v0.0.4**.

![foto](../semana-13/imagenes/foto-36.jpg)

*Guías de la versión v0.0.4 junto a la caja de aluminio ya perforada.*

#### Fundamentos

El corte láser CO2, el que hay en la universidad, no corta aluminio, y la caja ya viene armada, así que no se puede cortar en una cortadora plana. Por eso opté por perforar con taladro, con guías impresas que abrazan la caja para que no se mueva. Separé las guías en una para marcar y otra para perforar, agregué discos para marcar el centro de las perforaciones grandes y subí la tolerancia de 0,2 a 0,4 mm, porque las guías no calzaban bien en la caja.

#### Resultados

Con las guías v0.0.4 perforé la caja e instalé el XLR y el jack. El proceso de fabricación de las perforaciones terminó convirtiéndose en una manualidad y una artesanía, ya que la broca que escogí no fue la correcta. Perdón por eso, [Aarón](https://github.com/montoyamoraga). Aprendí que la perforación grande del XLR debería hacerse con una **broca corona** y que conviene tener un Dremel para desbastar la tapa.

![foto](../semana-13/imagenes/foto-37.jpg)

*Caja de aluminio terminada, con el XLR y el jack instalados.*

#### Ficha del proyecto

| | |
| :-- | :-- |
| **Nombre** | Caja de Tacto 48 |
| **Cliente** | Piruetas |
| **Fechas** | Septiembre y octubre de 2026 |
| **Autores** | Bernardita Jesús Lobo Baeza; diseño de la placa: Matías Serrano y Aarón Montoya-Moraga |
| **Realización técnica** | OpenSCAD, impresión 3D en PLA, caja de aluminio Hammond 1590A, taladro y brocas |

### 6.3 Bote v0.1 rev-d

#### Visión general del proyecto

El **bote** es la caja que reúne varios módulos Eurorack de los Popusintes, con rieles para atornillar los paneles. El encargo fue corregir sus dimensiones, su altura y sus perforaciones, e incorporar la fuente de poder **chufe** y el bus **chufebu**, diseñados por [Aarón](https://github.com/montoyamoraga) junto a [Mati](https://github.com/misaaaaaa), para fabricar los botes finales de la tesis de diciembre.

#### Desarrollo

Junto a Aarón bajamos la profundidad útil a 60 mm, agregamos postes en el piso para atornillar la fuente y el bus, y subimos los agujeros piloto de los rieles a 2,9 mm, después de imprimir una prueba de agujeros. Yo rediseñé los agujeros del bus de poder en las paredes laterales.

![captura](../semana-17/imagenes/captura-26.png)

*Prueba de pared con la nueva perforación en forma de trapecio.*

#### Fundamentos

El bote se imprime con la base sobre la cama, así que el borde de arriba de la perforación queda sin apoyo. El rectángulo dejaba un puente recto largo y la media elipse quedaba en voladizo. Por eso pasé a un **trapecio** de 70 mm abajo y 35 mm arriba, con los lados a unos 63 grados, que se imprime sin soportes. Antes de imprimir la caja completa, probé la perforación en un tramo de pared.

#### Resultados

Compramos filamentos de PLA amarillo, naranja y verde y comenzamos a fabricar los botes finales, uno para cada comisión de la tesis. En ellos montamos la fuente de poder y las entradas para los módulos Eurorack.

![captura](../semana-18/imagenes/captura-29.png)

*Bote v0.1 rev-d con la fuente chufe y el bus chufebu montados.*

**[Pendiente: fotos de los botes impresos y opinión del equipo]**

#### Ficha del proyecto

| | |
| :-- | :-- |
| **Nombre** | Bote v0.1 rev-d |
| **Cliente** | Piruetas, proyecto Popusíntesis |
| **Fechas** | Noviembre de 2026 |
| **Autores** | Aarón Montoya-Moraga, Bernardita Jesús Lobo Baeza |
| **Realización técnica** | OpenSCAD, impresión 3D en PLA, PCB chufe y chufebu |

### 6.4 Portafolio web

#### Visión general del proyecto

[Aarón](https://github.com/montoyamoraga) me encargó trabajar en mi **portafolio**, ya que es necesario para postular a cualquier trabajo o ayudantía y para mostrar mis proyectos.

#### Desarrollo y fundamentos

Hice una selección de proyectos de los que tenía buenos registros; por experiencia, nuevamente reitero que el registro es importante en un proceso artístico y creativo. Tomé como referente la web de lav.io, por sus previsualizaciones de los proyectos, su simpleza, que todo funciona como vínculo y que las descripciones son breves. Armé una web con tres secciones: Proyectos, Docencia y Sobre mí.

#### Resultados

**[Pendiente: resultado del portafolio y su link]**

#### Ficha del proyecto

| | |
| :-- | :-- |
| **Nombre** | Portafolio web |
| **Cliente** | Proyecto personal, por encargo de Aarón Montoya-Moraga |
| **Fechas** | Septiembre de 2026 |
| **Autores** | Bernardita Jesús Lobo Baeza |
| **Realización técnica** | HTML y CSS, GitHub |

### 6.5 Otras actividades

Además de estos proyectos, ajusté los módulos de los Popusintes en **VCV Rack** y aprendí a versionarlos con SemVer, preparé un Excel para organizar la remuneración de la práctica y modelé en OpenSCAD una caja para una cámara con una mini protoboard, para el proyecto de título de Emilia. También participé como apoyo técnico en presentaciones, ensayos y tocatas, y asistí a clases, simposios, congresos y lanzamientos.

De esos eventos rescato lo bonito y esperanzador que es ver cómo participan personas que se dan el tiempo y dedican atención activa a escuchar poesía, propuestas o proyectos. Me parece un acto bello y humilde escuchar al otro. Puede sonar algo muy mínimo, pero creo que tiene un enorme valor apoyar y celebrar el trabajo de los demás.

## 7. Conclusiones

Lo que más rescato de esta práctica es el valor del registro y de la iteración como formas de diseñar. Aprendí a resolver los problemas desde lo concreto, a imprimir, probar, medir y volver a ajustar, entendiendo que cada versión, incluso la que no funciona, aporta al desarrollo del proyecto. Registrar el proceso no solo me permitió llevar un control de versiones, sino también compartir lo que aprendí y volver sobre mis propias decisiones.

También aprendí a trabajar con clientes y a traducir sus ideas en propuestas concretas, entendiendo qué necesitaban y cómo materializarlo.

Reconocí la importancia del lenguaje dentro del diseño. Nombrar las cosas, buscar las palabras precisas e incluso crear otras nuevas es parte del trabajo, ya que nos permite comunicar y desarrollar un proyecto en distintos contextos, con personas que se dedican a la síntesis, con académicos o con quienes simplemente sienten curiosidad por el ruido. En esa misma línea, tomé conciencia de la necesidad urgente de construir una bibliografía que permita respaldar nuestras decisiones, dar sustento a lo que hacemos y situar el proyecto dentro de una conversación más amplia.

Me gusta pensar en mi paso por esta práctica como una metamorfosis hacia una vida académica y creativa más exigente y comprometida. Creo que este semestre fue crucial en mi vida profesional, ya que pude crecer sin miedo, reconocer nuevos caminos por los que podría desarrollarme y descubrir otras formas de ejercer la interdisciplinariedad que tanto buscamos. Esta es una de las razones por las que pretendo dedicarme a la academia y por las que me cautiva tanto la Popusíntesis: hacer las cosas más populares, abrir estos espacios a más personas, crear instancias para compartir conocimientos y discutir ideas, porque de esos espacios llenos de sensibilidad y de ese apoyo surgen cosas bonitas.

Nuevamente, rescato la importancia de trabajar en comunidad, en pequeños grupos de profesionales. Entiendo a un profesional como alguien que dedica su tiempo a desarrollarse integralmente, a compartir sus conocimientos y a ponerlos en práctica junto a otras personas. Incluso entre amigues, creo que estas instancias de colaboración son indispensables.

**[Pendiente: primeras impresiones y adaptación, si me sentí preparada por la formación de la Escuela, y cómo vislumbro mi futuro profesional]**

## Anexo: registro fotográfico

![foto](../semana-02/imagenes/foto05.jpg)

*Semana 02: primera prueba de OpenSCAD y de materialidad, una PCB en formato Eurorack impresa en PLA.*

![foto](../semana-05/imagenes/foto-11.jpeg)

*Semana 05: registro de versiones grabado en las piezas de Relo y Recta.*

![foto](../semana-11/imagenes/foto-34.jpg)

*Semana 11: tapas impresas de Tacto 48, versión v0.0.1, con el conector XLR y el jack.*

![foto](../semana-13/imagenes/foto-35.jpg)

*Semana 13: guías de las versiones v0.0.2 y v0.0.3, con sus discos del XLR.*

![captura](../semana-17/imagenes/captura-27.png)

*Semana 17: bote rev-d antes del cambio, con la perforación en media elipse.*
