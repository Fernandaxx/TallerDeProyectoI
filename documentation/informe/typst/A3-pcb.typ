= PCB del poncho

En este apéndice se muestran las dos caras del PCB y una vista 3D preliminar, generadas con KiCad @kicad. La cara superior (TOP) indica la ubicación de cada componente, y la cara inferior (BOTTOM) muestra el cobre. Los criterios de diseño se explican en la @sec:pcb.

#figure(
  image("../images/pcb_top.png", width: 62%),
  caption: [Cara superior (TOP): ubicación de los componentes.],
) <fig:pcb-top>

#figure(
  image("../images/pcb_bottom.png", width: 62%),
  caption: [Cara inferior (BOTTOM): capa de cobre, vista desde el lado de los componentes.],
) <fig:pcb-bottom>

#figure(
  image("../images/pcb_3d.png", width: 80%),
  caption: [Vista 3D preliminar del poncho. Algunos componentes (DFPlayer y tiras de pines de P1 y P2) no tienen modelo 3D y solo se ven sus pads.],
) <fig:pcb-3d>




= Protocolos de comunicación

== Protocolo de comunicación del DFPlayer <ap:protocolo-dfplayer>

La comunicación entre la EDU-CIAA-NXP y el módulo
DFPlayer se realiza mediante UART a 9600 baudios,
utilizando tramas de comandos de 10 bytes, según
el protocolo del fabricante @dfrobot_dfplayer.

En la @tab:comandos-dfplayer se presentan los comandos
utilizados en la implementación del driver y los
parámetros correspondientes a cada operación.

#figure(
  table(
    columns: (0.8fr, 2fr, 2fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: (center, left, left),

    table.header([*Comando*], [*Función*], [*Parámetro*]),

    [`0x0F`], [Reproducir pista], [Número de carpeta y pista],
    [`0x16`], [Detener reproducción], [0],
    [`0x0E`], [Pausar reproducción], [0],
    [`0x0D`], [Continuar reproducción], [0],
    [`0x06`], [Ajustar volumen], [0 a 30],
    [`0x19`], [Desactivar repetición de pista], [1],
    [`0x11`], [Desactivar repetición global], [0],
    [`0x4E`], [Consultar cantidad de pistas], [Carpeta 02],
  ),
  caption: [
    Comandos del DFPlayer utilizados en el firmware.
  ],
) <tab:comandos-dfplayer>


= Videos demostrativos <ap:videos-demostrativos>

== Funcionamiento con disco conocido

El siguiente video muestra el funcionamiento integral del tocadiscos digital, incluyendo la identificación de discos, la reproducción musical, el movimiento del motor, la iluminación, control de potencia y volumen y la pausa de la reproducción.

*Enlace:* #link("https://drive.google.com/file/d/1kpn3DBgLu1OKccfNsnSgHvUCwqqudLrb/view?usp=sharing")[Video en funcionamiento]

== Funcionamiento con disco desconocido

El siguiente video muestra el modo configuración cuando se detecta un disco desconocido, donde se puede seleccionar la pista a reproducir, el color y el efecto de la iluminación.

*Enlace:* #link("https://drive.google.com/file/d/1kFM8dDG9ECxsMEE8E3o7fXh0d-X6SLu5/view?usp=sharing")[Video modo configuración]

#pagebreak()
= Fabricación y montaje del PCB <ap:fabricacion-pcb>

Una vez finalizado el diseño del circuito impreso y
aprobado por la cátedra, se procedió a su fabricación
mediante el método de transferencia térmica de tóner.
El proceso se llevó a cabo en el ATEI y comprendió las siguientes
etapas:

+ *Preparación de la placa:* se cortó la placa de cobre
  según las dimensiones establecidas en el diseño del PCB
  y se limpió su superficie para eliminar impurezas y
  favorecer la adherencia del tóner.

+ *Transferencia del circuito:* se imprimió el diseño
  de las pistas mediante una impresora láser y se
  transfirió a la superficie de cobre mediante el
  planchado durante aproximadamente 10 minutos.

+ *Ataque químico:* se sumergió la placa en una solución
  corrosiva para eliminar el cobre que no se encontraba
  protegido por el tóner, conservando las pistas y los
  pads correspondientes al diseño.

+ *Perforación:* se realizaron las perforaciones
  correspondientes a los terminales de los componentes
  y conectores mediante una perforadora de banco.

+ *Montaje y soldadura:* se colocaron los componentes
  sobre la placa y se soldaron sus terminales,
  respetando la distribución y orientación establecidas
  en el diseño.

En la @fig:proceso-fabricacion-pcb se presentan distintas
etapas del proceso de fabricación y montaje.

#figure(
  grid(
    columns: (1fr, 1fr),
    column-gutter: 12pt,
    row-gutter: 12pt,
    [
      // Compensa el margen transparente de la imagen sin alterar la foto.
      #box(width: 100%, height: 4.7cm, clip: true)[
        #place(center + horizon)[
          #image("../images/pcb_fabricacion.png", width: 140%)
        ]
      ]
      #align(center)[(a) Placa antes de la perforación.]
    ],
    [
      #image("../images/pcb_perforado.png", width: 100%, height: 4.7cm, fit: "contain")
      #align(center)[(b) Placa perforada.]
    ],

    [
      #image("../images/pcb_soldadura.png", width: 100%, height: 7cm, fit: "contain")
      #align(center)[(c) Soldadura de los componentes.]
    ],
    [
      #image("../images/pcb_montado.png", width: 100%, height: 7cm, fit: "contain")
      #align(center)[(d) Componentes montados.]
    ],
  ),
  kind: image,
  placement: none,
  caption: [Etapas del proceso de fabricación y montaje del circuito impreso.],
) <fig:proceso-fabricacion-pcb>

El único inconveniente durante la fabricación fue
la superposición de los nombres de los
integrantes impresos sobre la placa. Este defecto
es exclusivamente estético y resulta prácticamente
imperceptible una vez integrado el PCB en el prototipo,
sin afectar su funcionamiento ni su montaje sobre
la EDU-CIAA-NXP.




= Organización y documentación del proyecto <ap:estructura-proyecto>

Los archivos generados durante el desarrollo del
proyecto se organizan en directorios que reúnen el
firmware de la EDU-CIAA-NXP, las bibliotecas utilizadas,
el diseño electrónico y la documentación técnica.

== Estructura de archivos

En la @fig:estructura-proyecto se presenta la estructura
de los principales archivos y directorios del proyecto.
Para facilitar su lectura, se omiten los ejemplos,
las plantillas y las bibliotecas del entorno
firmware_v3 que no se utilizan en la aplicación.

#figure(
  {
    set text(size: 8.5pt)
    raw(read("estructura_proyecto.txt"), block: true)
  },
  kind: image,
  placement: none,
  caption: [
    Estructura general de los archivos del proyecto.
  ],
) <fig:estructura-proyecto>

El directorio `program/` contiene el código fuente
del firmware y sus correspondientes archivos de
encabezado, organizados de acuerdo con la arquitectura
descripta en el capítulo de diseño de software.
El archivo `config.mk`, junto con el `Makefile` del
entorno firmware_v3, establece la configuración de
compilación de la aplicación.

Las bibliotecas utilizadas se encuentran en `libs/`
e incluyen sAPI, LPCOpen, CMSIS y U8g2.

Por su parte, el directorio `Kicad/JUKEBOX/` reúne
los archivos del diseño electrónico, incluyendo
el esquemático, el PCB del poncho y las bibliotecas
locales de símbolos y huellas.

El directorio `test/` contiene los programas utilizados
durante los ensayos individuales de hardware y software.

Finalmente, el directorio `documentation/` contiene
la documentación técnica de los componentes y los
archivos correspondientes a los informes del proyecto,
incluyendo sus figuras y referencias bibliográficas.

== Herramientas y programas utilizados

En la @tab:herramientas-desarrollo se resumen las
principales herramientas utilizadas durante las etapas
de diseño, desarrollo y documentación del proyecto.

#figure(
  table(
    columns: (1.5fr, 3fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: left + horizon,

    table.header([*Herramienta*], [*Aplicación en el proyecto*]),

    [Visual Studio Code], [Edición y desarrollo del código fuente del firmware.],

    [GNU Arm Embedded Toolchain],
    [Compilación del firmware para el procesador
      ARM Cortex-M4.],

    [Make],
    [Automatización del proceso de compilación
      del firmware.],

    [Firmware v3 / sAPI],
    [Entorno de desarrollo y acceso a los periféricos
      de la EDU-CIAA-NXP.],

    [LPCOpen y CMSIS],
    [Bibliotecas de soporte del microcontrolador
      LPC4337 y del núcleo ARM Cortex-M4.],

    [U8g2],
    [Biblioteca gráfica utilizada para el control
      de la pantalla OLED.],

    [KiCad],
    [Diseño del esquemático y del circuito impreso.
      Verificación de reglas eléctricas (ERC) y
      de diseño (DRC).],

    [Git y GitHub],
    [Control de versiones, seguimiento de modificaciones
      y desarrollo colaborativo.],

    [Typst],
    [Redacción, composición y generación de los
      informes técnicos.],
  ),
  kind: table,
  placement: none,
  caption: [
    Herramientas y bibliotecas utilizadas durante
    el desarrollo del proyecto.
  ],
) <tab:herramientas-desarrollo>

== Repositorio del proyecto

Durante el desarrollo se utilizó GitHub como plataforma
de control de versiones, permitiendo mantener un registro
de las modificaciones realizadas y facilitar el trabajo
colaborativo entre los integrantes del grupo.

El código fuente del firmware, las bibliotecas utilizadas,
los programas de ensayo, los archivos de diseño electrónico
y la documentación generada durante las distintas etapas
del proyecto se encuentran disponibles en el siguiente
enlace: #link("https://github.com/Fernandaxx/TallerDeProyectoI")[
  Repositorio — Taller de Proyecto I.
]
#pagebreak()
