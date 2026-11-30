# Informe de práctica

En esta carpeta reúno el desarrollo del **informe de práctica** de mi práctica profesional del segundo semestre 2026.

## Hitos de trabajo

### Inicio y planificación

Comencé la práctica aprendiendo a trabajar con **Git** y **GitHub** desde la terminal, haciendo una copia del repositorio y planificando el semestre. En paralelo investigué referentes sonoros, como Alvin Lucier y Steve Reich, y referentes para el diseño de carcasas, e hice las primeras pruebas de materiales. Luego empecé a modelar de forma **paramétrica en OpenSCAD**, definiendo los principales parámetros que debía registrar.

Semanas: [01](../semana-01/README.md), [02](../semana-02/README.md).

### Popusíntesis y el entorno de desarrollo

Leí el borrador de la tesis **Popusíntesis**, que busca popularizar la síntesis sonora con hardware y software de fuente abierta, de bajo costo y documentado en español. De esa lectura rescato la **permacomputación**, el sintetizador como **instrumento pedagógico** y la necesidad de un **glosario**. También armé mi entorno de desarrollo con GitHub y **VCV Rack**, y leí *Arte y cosmotécnica*.

Semanas: [03](../semana-03/README.md), [04](../semana-04/README.md).

### Paneles y cajas Eurorack

Mi trabajo principal fue diseñar las carcasas de los **Popusintes** en formato **Eurorack**: paneles, cajas y botes que se actualizan desde un mismo código común. Modelé el panel del módulo Relo, escribí el seudocódigo de Rerelo y fui iterando con impresión 3D. Estandaricé las perillas, los jacks y los potenciómetros, ajusté tolerancias y cambié el ancho de los paneles a **5 y 10 HP**, después de comprobar que dos jacks no cabían lado a lado en 4 HP. Con estos cambios llegué a la versión **0.0.9**. También ajusté los módulos en VCV Rack y aprendí a versionar con **SemVer**.

actualizacion del estado de los modulos:

| Módulo   | Función                               | Ancho  |
| :------- | :------------------------------------ | :----- |
| ataconso | Interacciones entre dos chips 555     | 5 HP   |
| compa    | Comparadora                           | 5 HP   |
| secu     | Secuenciadora                         | 10 HP  |
| suma     | Sumadora (mezclador de tres entradas) | 5 HP   |
| atenu

existe en placa pero no en eurorack

| relo     | Relojes                               | 5 HP   |
| rerelo   | Más relojes                           | 10 HP  |

esto esta la idea pero no el circuito

| compa    | Comparadora                           | 5 HP   |
| envo     | Generadora de envolventes             | 5 HP   |
| recta    | Osciladores de ondas rectangulares    | 5 HP   |

este es para agregar notas de papeles

| noti     |                                       | 10 HP  |

este esta vacio

| pane     | Panel ciego, sin componentes          | 5 HP   |

Además está **grilla**, un panel de referencia en 5 y 10 HP que uso para probar las medidas, y el atenuador de dos canales **atenu**, que tiene su propio repositorio.

Semanas: [03](../semana-03/README.md), [05](../semana-05/README.md), [06](../semana-06/README.md), [07](../semana-07/README.md), [08](../semana-08/README.md).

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

El informe se escribe en LaTeX, en la carpeta [latex](./latex/). El archivo principal es [main.tex](./latex/main.tex) y cada parte del informe está en [latex/secciones](./latex/secciones/), siguiendo la estructura de la pauta. Lo que falta completar aparece en color magenta como **[Pendiente: …]**.

## Recursos

- [Pauta y rúbrica del informe de práctica](./recursos/pauta-rubrica-informe-practica.pdf): formato, estructura de contenidos y rúbrica de evaluación del informe.
