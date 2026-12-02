# Semana-19

## Resumen de días, temas y horas

| Fecha      | Día      | Temas                                                | Lugar     | Horas día / hora semana |
| :--------- | :------- | :--------------------------------------------------- | :-------- | :---------------------- |
| 2026-11-30 | Lunes    | Visualizaciones de Tacto 48, bote y paneles, Registro fotográfico |           | 007 / 007               |
| 2026-12-01 | Martes   |                                                      |           | 000 / 000               |
| 2026-12-03 | Jueves   |                                                      |           | 000 / 000               |
| 2026-12-04 | Viernes  |                                                      |           | 000 / 000               |
| 2026-12-05 | Sábado   |                                                      |           | 000 / 000               |
| 2026-12-06 | Domingo  |                                                      |           | 000 / 000               |

## Visualizaciones para el portafolio

Hice **renders 3D** de los paneles, del bote y de Tacto 48 para agregarlos a mi **[portafolio](https://github.com/Bernardita-Jesus/portafolio)**. Los modelos se ven en un **visualizador 3D** dentro de la web, donde se pueden rotar y acercar, y se ven los componentes que van dentro: las placas, las perillas, los jacks, y en el bote, la fuente **chufe** y el bus **chufebu**.

En la siguiente captura se puede ver la página de cajas y paneles de mi portafolio, con el bote y los módulos atenu y suma montados en el visualizador 3D.

![captura](./imagenes/captura-36.png)

## Evolución del bote en renders

En mi portafolio, el bote se ve en una **línea temporal** con sus cinco revisiones, de **rev-a** a **rev-e**, siempre con la misma cámara y a la misma distancia, para comparar sus tamaños. El bote pasó de 48 HP y 90 mm de profundidad útil a 40 HP y 60 mm, y desde **rev-d** lleva la fuente **chufe** y el bus **chufebu** atornillados en el piso.

En las siguientes capturas se puede ver cada revisión del bote, de rev-a a rev-e.

![captura](./imagenes/captura-37.png)

![captura](./imagenes/captura-38.png)

![captura](./imagenes/captura-39.png)

![captura](./imagenes/captura-40.png)

![captura](./imagenes/captura-41.png)

## Registro fotográfico de los módulos y el bote

Fotografié los dos módulos que quedaron completamente listos y funcionales, **atenu** y **suma**, armados con sus paneles impresos en PLA y las perillas unificadas.

En las siguientes fotos se puede ver el módulo **atenu**, en amarillo, en perspectiva y de frente.

![foto](./imagenes/foto-38.jpg)

![foto](./imagenes/foto-39.jpg)

En las siguientes fotos se puede ver el módulo **suma**, en naranjo, en perspectiva y de frente.

![foto](./imagenes/foto-40.jpg)

![foto](./imagenes/foto-41.jpg)

También fotografié un **bote** impreso en PLA amarillo, con el módulo suma, la fuente **chufe** y el bus **chufebu** conectados, mientras probábamos la señal en un osciloscopio.

En las siguientes fotos se puede ver el bote armado junto al osciloscopio, desde dos ángulos.

![foto](./imagenes/foto-42.jpg)

![foto](./imagenes/foto-43.jpg)

## Informe de práctica

Esta semana creé la carpeta del **[informe de práctica](../informe-practica/latex/)** y ordené los **hitos de trabajo** del semestre: el inicio y la planificación, Popusíntesis y el entorno de desarrollo, los paneles y cajas Eurorack, el portafolio web, los proyectos de apoyo, la caja de Tacto 48, la fuente de poder Eurorack, el bote v0.1 rev-d y su fabricación, las salidas y la comunidad, y el cierre de la práctica.

## Actualización del estado de los módulos

Esta semana actualicé el estado de los módulos de los **Popusintes**, según en qué etapa de desarrollo está cada uno:

| Estado                               | Módulo   | Función                               | Ancho |
| :----------------------------------- | :------- | :------------------------------------ | :---- |
| En formato Eurorack                  | ataconso | Interacciones entre dos chips 555     | 5 HP  |
| En formato Eurorack                  | compa    | Comparadora                           | 5 HP  |
| En formato Eurorack                  | secu     | Secuenciadora                         | 10 HP |
| En formato Eurorack                  | suma     | Sumadora (mezclador de tres entradas) | 5 HP  |
| En formato Eurorack                  | atenu    | Atenuador de dos canales              |       |
| Existe en placa, pero no en Eurorack | relo     | Relojes                               | 5 HP  |
| Existe en placa, pero no en Eurorack | rerelo   | Más relojes                           | 10 HP |
| Está la idea, pero no el circuito    | envo     | Generadora de envolventes             | 5 HP  |
| Está la idea, pero no el circuito    | recta    | Osciladores de ondas rectangulares    | 5 HP  |
| Panel para agregar notas de papel    | noti     | Notas de papel                        | 10 HP |
| Panel vacío                          | pane     | Panel ciego, sin componentes          | 5 HP  |
| En PCB                               | chufe    | Fuente de poder                       |       |
| En PCB                               | chufebu  | Bus de poder para los módulos         |       |

## Datos de Piruetas

Para completar el perfil de Piruetas en el informe usé la postulación de Piruetas a la residencia 2027 del Centro Cultural de España en Santiago. De ahí rescato dos conceptos:

- **Luthería electrónica:** Es el oficio de diseñar, fabricar y reparar instrumentos musicales electrónicos, que Piruetas entiende como una práctica artística, bajo principios de código abierto, bajo costo y reparabilidad.

- **OSHWA (Open Source Hardware Association):** Es la organización que certifica que un proyecto de hardware cumple con la definición de hardware abierto. Dos placas de los Popusintes, la fuente **chufe** y el bus **chufebu**, tienen esa certificación.

En esa postulación, el equipo se organiza en tres áreas, y yo estoy en la de documentación, fotografía y tutoriales.

## Hitos de trabajo

Estos son los hitos de trabajo que ordené para el informe, con las semanas donde está el detalle de cada uno. Me sirven como guía, pero no van tal cual en el documento.

### Inicio y planificación

Comencé la práctica aprendiendo a trabajar con **Git** y **GitHub** desde la terminal, haciendo una copia del repositorio y planificando el semestre. En paralelo investigué referentes sonoros, como Alvin Lucier y Steve Reich, y referentes para el diseño de carcasas, e hice las primeras pruebas de materiales. Luego empecé a modelar de forma **paramétrica en OpenSCAD**, definiendo los principales parámetros que debía registrar.

Semanas: [01](../semana-01/README.md), [02](../semana-02/README.md).

### Popusíntesis y el entorno de desarrollo

Leí el borrador de la tesis **Popusíntesis**, que busca popularizar la síntesis sonora con hardware y software de fuente abierta, de bajo costo y documentado en español. De esa lectura rescato la **permacomputación**, el sintetizador como **instrumento pedagógico** y la necesidad de un **glosario**. También armé mi entorno de desarrollo con GitHub y **VCV Rack**, y leí *Arte y cosmotécnica*.

Semanas: [03](../semana-03/README.md), [04](../semana-04/README.md).

### Paneles y cajas Eurorack

Mi trabajo principal fue diseñar las carcasas de los **Popusintes** en formato **Eurorack**: paneles, cajas y botes que se actualizan desde un mismo código común. Modelé el panel del módulo Relo, escribí el seudocódigo de Rerelo y fui iterando con impresión 3D. Estandaricé las perillas, los jacks y los potenciómetros, ajusté tolerancias y cambié el ancho de los paneles a **5 y 10 HP**, después de comprobar que dos jacks no cabían lado a lado en 4 HP. Con estos cambios llegué a la versión **0.0.9**. También ajusté los módulos en VCV Rack y aprendí a versionar con **SemVer**.

Además está **grilla**, un panel de referencia en 5 y 10 HP que uso para probar las medidas, y el atenuador de dos canales **atenu**, que tiene su propio repositorio.

En la semana 18 montamos los paneles impresos en los módulos, y quedaron completamente listos y funcionales **atenu** y **suma**.

Semanas: [03](../semana-03/README.md), [05](../semana-05/README.md), [06](../semana-06/README.md), [07](../semana-07/README.md), [08](../semana-08/README.md), [14](../semana-14/README.md), [18](../semana-18/README.md).

### Portafolio web

Por encargo de [Aarón](https://github.com/montoyamoraga), armé mi **portafolio web** con una selección de proyectos de los que tenía buenos registros, tomando como referente la web de lav.io. El portafolio tiene tres secciones: Proyectos, Docencia y Sobre mí.

Semana: [08](../semana-08/README.md).

### Proyectos de apoyo

Preparé un **Excel para organizar la remuneración** de la práctica y modelé en **OpenSCAD** una caja para una cámara con una mini protoboard, para el proyecto de título de Emilia.

Semana: [09](../semana-09/README.md).

### Caja de Tacto 48

Diseñé la caja de **Tacto 48**, un amplificador para micrófono piezoeléctrico. Partí con una caja impresa en 3D (versión **v0.0.1**) para probar los conectores y luego pasé a una **caja de aluminio Hammond 1590A**. Investigué las limitaciones del corte láser en aluminio y diseñé **guías impresas en 3D** para marcar y perforar la caja, que fui corrigiendo hasta la versión **v0.0.4**. Con ellas perforé la caja e instalé el XLR y el jack, y aprendí que la perforación grande debería hacerse con una **broca corona**.

Semanas: [10](../semana-10/README.md), [11](../semana-11/README.md), [12](../semana-12/README.md), [13](../semana-13/README.md).

### Fuente de poder Eurorack

Llegaron las PCB de la fuente de poder diseñadas por [Aarón](https://github.com/montoyamoraga) junto a [Mati](https://github.com/misaaaaaa): la fuente **chufe** y el bus **chufebu**, pensados para los Popusintes y para ofrecerse como producto independiente. Las probamos conectándolas a distintos módulos y registré el proceso con fotografías.

Semanas: [12](../semana-12/README.md), [18](../semana-18/README.md).

### Bote v0.1 rev-d y fabricación

Junto a [Aarón](https://github.com/montoyamoraga) corregimos las dimensiones, la altura y las perforaciones del **bote**. Agregamos postes para atornillar la fuente y el bus, y yo rediseñé los agujeros del bus de poder, que pasaron de rectángulo a media elipse y finalmente a **trapecio**, para imprimirlos sin soportes. Después comenzamos a fabricar los botes finales en PLA para la tesis de diciembre y montamos en ellos la fuente de poder y las entradas para los módulos.

Semanas: [17](../semana-17/README.md), [18](../semana-18/README.md).

### Salidas y comunidad

Durante el semestre participé en tocatas, ensayos y presentaciones como apoyo técnico, y asistí a clases, simposios, congresos y lanzamientos, como Popusintetizando en USACH, el Simposio de Literatura Comparada y el lanzamiento de *La academia como creación*. Estas instancias me acercaron a la comunidad del arte sonoro y a la vida académica.

Semanas: [05](../semana-05/README.md), [06](../semana-06/README.md), [07](../semana-07/README.md), [08](../semana-08/README.md), [09](../semana-09/README.md), [14](../semana-14/README.md).

### Cierre de práctica

Organicé el cierre de la práctica, ordené el material del semestre y comencé a escribir este informe. En la [semana 16](../semana-16/README.md) dejé un resumen de la práctica y las ideas que más rescato: el valor del registro y de la iteración, la importancia del lenguaje en el diseño y del trabajo en comunidad.

Semanas: [15](../semana-15/README.md), [16](../semana-16/README.md), [17](../semana-17/README.md).

## Informe en LaTeX

El informe lo escribo directamente en LaTeX en la carpeta [informe-practica/latex](../informe-practica/latex/), en los archivos **portada.tex** y **cuerpo.tex**. El script **reducir-imagenes.sh** hace copias livianas de las fotos para que el PDF no supere los 24 MB que pide la pauta, y **Tectonic** lo compila.

Para la identidad gráfica me guié por el informe de práctica de [Mateo](https://github.com/matbutom): títulos grandes en mayúscula, texto a dos columnas y el nombre de cada sección arriba de la página. Usé las tipografías **IBM Plex Sans** para los títulos e **IBM Plex Mono** para el texto, con un rosado de acento, el mismo de los renders.

## Permalink del informe

Junto a [Aarón](https://github.com/montoyamoraga) preparé un **permalink** para compartir el PDF del informe con mis supervisores. Un permalink es un enlace permanente: siempre es el mismo, pero lleva a la última versión del archivo.

Para eso creé una **GitHub Action**, en el archivo **informe-pdf.yml**, que se ejecuta cada vez que subo un cambio a la carpeta **informe-practica**. La action reduce las imágenes, compila el informe con **Tectonic** y publica el PDF en un **release** del repositorio llamado **informe**, reemplazando la versión anterior. Como el nombre del release y del archivo no cambian, el enlace tampoco:

[https://github.com/Bernardita-Jesus/2026-practica-bernardita-jesus/releases/download/informe/informe-practica.pdf](https://github.com/Bernardita-Jesus/2026-practica-bernardita-jesus/releases/download/informe/informe-practica.pdf)

Para que funcionara en GitHub, cambié **reducir-imagenes.sh**: usaba **sips**, que solo existe en macOS, y ahora usa **ImageMagick** cuando corre en Linux. También dejé el enlace al principio del [README principal](../README.md), para tenerlo a mano.

Además, borré el README del informe, porque duplicaba lo que ya estaba en LaTeX. Ahora escribo el informe solo en los archivos **.tex**, y con eso dejé de necesitar **md2tex.py**, el script que convertía el README a LaTeX.

## Recursos

- [Pauta y rúbrica del informe de práctica](../informe-practica/recursos/pauta-rubrica-informe-practica.pdf): formato, estructura de contenidos y rúbrica de evaluación del informe.

- [Popusintes en piruetas.xyz](https://piruetas.xyz/popusintes/): última versión de los paneles.
