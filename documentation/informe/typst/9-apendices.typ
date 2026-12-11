// Apéndices unificados del informe final.
// Incluir desde Informe.typ después de configurar la numeración alfabética.
// Mantener este archivo en documentation/informe/typst/.
// Eliminar las inclusiones individuales de los apéndices anteriores.
// Si se conserva la división de tareas en el capítulo 7, referenciar
// @tab-tareas o trasladar el bloque, sin duplicar la etiqueta.

= Lista de materiales

En la @tab:bom se detalla la lista de materiales del proyecto, agrupados por función. Para cada componente del poncho se indica su encapsulado y la huella (footprint) que se le asignó en el PCB. Las huellas son de una biblioteca propia (`jukebox`), armada a partir de las de KiCad pero con los pads y orificios de la norma de la cátedra (ver @tab:pcb-reglas). Los elementos sin referencia se montan fuera de la placa y se conectan por cable.

#[
  #show figure: set block(breakable: true)   // permite partir la tabla entre páginas
  #set par(justify: false)                   // evita espacios raros dentro de las celdas
  #set text(size: 9pt)
  #show raw: set text(size: 8pt)
  #figure(
    table(
      columns: (0.45fr, 2fr, 1.25fr, 1.9fr, 1.75fr, 0.5fr),
      inset: 4pt,
      stroke: 0.5pt,
      align: (center + horizon, left + horizon, left + horizon, left + horizon, left + horizon, center + horizon),
      table.header([*Ítem*], [*Componente (ref.)*], [*Valor*], [*Encapsulado*], [*Huella en el PCB*], [*Cant.*]),

      table.cell(colspan: 6, align: center)[_Módulos y placas_],
      [1], [Placa de control EDU-CIAA-NXP], [LPC4337], [Placa], [—], [1],
      [2], [Lector RFID RC522 (por cable a J4)], [13,56 MHz], [Módulo], [—], [1],
      [3], [Etiquetas NFC NTAG], [—], [Adhesivas], [—], [5],
      [4],
      [Reproductor DFPlayer Mini (U1)],
      [MP3-TF-16P],
      [Módulo de 2 × 8 pines, paso 2,54 mm],
      [`DFPlayer_Mini`],
      [1],
      [5], [Tarjeta microSD], [≤ 32 GB, FAT32], [microSD], [—], [1],
      [6], [Pantalla OLED SH1106 (por cable a J3)], [1,3", 128 × 64], [Módulo de 4 pines], [—], [1],
      [7], [Amplificador PAM8403 con potenciómetro (por cable a J6 y J7)], [2 × 3 W], [Módulo de panel], [—], [1],
      [8], [Parlantes], [4 Ω / 3 W], [—], [—], [2],
      [9], [Potenciómetro deslizante (por cable a J10)], [B10K, lineal], [Panel], [—], [1],
      [10], [Motor 28BYJ-48 + módulo ULN2003 (por cable a J8 y J9)], [5 V], [Motor + módulo], [—], [1],
      [11], [Tira de LEDs WS2812B (por cable a J11)], [22 LEDs, 5 V], [Tira], [—], [1],
      [12], [Pulsadores (por cable a J12)], [—], [Panel], [—], [2],

      table.cell(colspan: 6, align: center)[_Alimentación_],
      [13], [Cargador], [5 V / 3 A], [Externo, plug de 2,1 × 5,5 mm], [—], [1],
      [14], [Jack de alimentación (J1)], [2,1 × 5,5 mm], [Jack de chasis para placa, THT], [`BarrelJack_H`], [1],

      table.cell(colspan: 6, align: center)[_Semiconductores_],
      [15], [EEPROM I2C 24LC256-I/P (U2)], [256 kbit], [DIP-8], [`DIP-8_Socket`], [1],
      [16], [MOSFET canal N 2N7000 (Q1)], [—], [TO-92], [`TO-92_Wide`], [1],

      table.cell(colspan: 6, align: center)[_Capacitores_],
      [17], [Electrolítico (C1, C15)], [1000 µF / 16 V], [Radial, Ø 10 mm, paso 5 mm], [`CP_D10_P5.00`], [2],
      [18], [Electrolítico (C6, C11)], [470 µF / 16 V], [Radial, Ø 8 mm, paso 3,5 mm], [`CP_D8_P3.50`], [2],
      [19], [Cerámico (C2, C3, C4, C7, C10, C12, C13)], [100 nF], [Disco, paso 5 mm], [`C_Disc_D4.7_P5.00`], [7],
      [20], [Electrolítico (C5)], [10 µF], [Radial, Ø 5 mm, patas a 5 mm], [`CP_D5_P5.00`], [1],
      [21], [Cerámico (C14, C17)], [10 nF], [Disco, paso 5 mm], [`C_Disc_D4.7_P5.00`], [2],
      [22], [Cerámico (C16, C18)], [1 µF], [Disco, paso 5 mm], [`C_Disc_D5_P5.00`], [2],

      table.cell(colspan: 6, align: center)[_Resistencias (1/4 W)_],
      [23], [Resistencia (R1, R2, R3, R4, R10)], [1 kΩ], [Axial, paso 10,16 mm], [`R_Axial_P10.16`], [5],
      [24], [Resistencia (R5, R6, R7, R8)], [10 kΩ], [Axial, paso 10,16 mm], [`R_Axial_P10.16`], [4],
      [25], [Resistencia (R9)], [330 Ω], [Axial, paso 10,16 mm], [`R_Axial_P10.16`], [1],

      table.cell(colspan: 6, align: center)[_Conectores y montaje_],
      [26],
      [Tira de pines macho doble para P1 y P2 (XA1)],
      [44 pines en bloques de 2 × 2, 2 × 3, 2 × 6 y 2 × 7],
      [Tira doble, paso 2,54 mm],
      [`Poncho_Grande_Reducido`],
      [1],
      [27], [Tira de pines hembra para el DFPlayer (U1)], [1 × 8], [Tira simple, paso 2,54 mm], [(huella de U1)], [2],
      [28], [Bornera de salida a P4 (J2)], [2 polos], [Bornera de tornillo, paso 5,08 mm], [`TB_P5.08_1x02`], [1],
      [29], [Tira de pines macho (J4)], [1 × 8], [Tira simple, paso 2,54 mm], [`PinHeader_1x08`], [1],
      [30], [Tira de pines macho (J3, J8)], [1 × 4], [Tira simple, paso 2,54 mm], [`PinHeader_1x04`], [2],
      [31], [Tira de pines macho (J10, J11, J12)], [1 × 3], [Tira simple, paso 2,54 mm], [`PinHeader_1x03`], [3],
      [32],
      [Cable estéreo blindado al PAM8403 (soldado en J7)],
      [3 hilos],
      [Pads de 3 × 3 mm, paso 5,08 mm],
      [`Cable_1x03_P5.08`],
      [1],
      [33], [Tira de pines macho (J5, J6)], [1 × 2], [Tira simple, paso 2,54 mm], [`PinHeader_1x02`], [2],
      [34],
      [Tira de pines macho (J9)],
      [1 × 2],
      [Tira simple, paso 2,54 mm],
      [`PinHeader_1x02_Robusto` (pads agrandados)],
      [1],
      [35], [Cables Dupont], [Hembra-hembra], [—], [—], [40],
      [36], [Placa virgen], [Simple faz, al menos 86 × 137 mm], [—], [—], [1],
    ),
    caption: [Lista de materiales con encapsulados y huellas del PCB.],
  ) <tab:bom>
]


#pagebreak(weak: true)

= Esquemático completo

El esquemático completo del poncho se realizó en KiCad @kicad. Para el DFPlayer se creó un símbolo propio; la EEPROM y el transistor 2N7000 (Q1) usan símbolos de la biblioteca estándar, y el resto de los módulos se representa mediante su conector. Las conexiones entre bloques se realizan con etiquetas globales. El verificador de reglas eléctricas (ERC) no reporta errores ni advertencias.

#figure(
  rotate(-90deg, reflow: true, image("../images/esquematico.png", width: 18.5cm)),
  caption: [Circuito esquemático completo del poncho.],
) <fig:esquematico>

#pagebreak(weak: true)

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

#pagebreak(weak: true)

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
  {
    set par(justify: false, leading: 0.35em)
    grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 6pt,
      [
        // Compensa el espacio transparente sin modificar la fotografía.
        #box(width: 100%, height: 3.5cm, clip: true)[
          #place(center + horizon)[
            #image("../images/pcb_fabricacion.png", width: 140%)
          ]
        ]
        #v(2pt)
        #align(center)[#text(size: 10pt)[(a) Placa sin perforar.]]
      ],
      [
        #image("../images/pcb_perforado.png", width: 100%, height: 3.4cm, fit: "contain")
        #v(2pt)
        #align(center)[#text(size: 10pt)[(b) Placa perforada.]]
      ],
      [
        #image("../images/pcb_montado.png", width: 100%, height: 3.4cm, fit: "contain")
        #v(2pt)
        #align(center)[#text(size: 10pt)[(c) Componentes montados.]]
      ],
    )
  },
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

#pagebreak()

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
    set text(size: 8pt)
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

#pagebreak(weak: true)

= Protocolos de comunicación

En la @tab:protocolos-sistema se resumen las interfaces utilizadas. Los detalles de implementación se describen en el capítulo de diseño de software.

#figure(
  table(
    columns: (1fr, 1.5fr, 3fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: left + horizon,
    table.header([*Protocolo*], [*Dispositivo*], [*Características*]),
    [SPI], [MFRC522], [Comunicación serie síncrona mediante SCK, MOSI, MISO y NSS.],
    [ISO/IEC 14443A],
    [Etiquetas RFID/NFC],
    [Comunicación inalámbrica a 13,56 MHz; detección, anticolisión y selección de etiquetas.],

    [I²C], [OLED y EEPROM], [Bus compartido a 100 kHz; direcciones `0x3C` y `0x50`, respectivamente.],
    [UART], [DFPlayer], [Comunicación serie asíncrona a 9600 baudios.],
    [WS2812B], [NeoPixel], [Una línea de datos, codificación por duración de pulsos y 24 bits por LED en orden GRB.],
  ),
  kind: table,
  placement: none,
  caption: [Interfaces y protocolos de comunicación del sistema.],
) <tab:protocolos-sistema>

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
  placement: none,
  caption: [
    Comandos del DFPlayer utilizados en el firmware.
  ],
) <tab:comandos-dfplayer>

#pagebreak(weak: true)

= Hojas de datos y documentación técnica <ap:hojas-datos>

Las hojas de datos y manuales de referencia utilizados durante el diseño se presentan en la @tab:documentacion-tecnica. Los documentos completos se conservan en el repositorio del proyecto, evitando duplicarlos en el informe.

#figure(
  table(
    columns: (1.5fr, 2.5fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: left + horizon,
    table.header([*Componente*], [*Documentación técnica*]),
    [EDU-CIAA-NXP], [Esquemático, distribución de pines y dimensiones.],
    [LPC4337], [Hoja de datos LPC435x/3x/2x/1x y manual UM10503.],
    [ARM Cortex-M4], [Documentación de arquitectura y periféricos del núcleo.],
    [MFRC522], [Hoja de datos del lector RFID/NFC.],
    [MP3-TF-16P / DFPlayer], [Hoja de datos y protocolo UART.],
    [SH1106], [Hoja de datos del controlador OLED.],
    [24LC256], [Hoja de datos de la memoria EEPROM.],
    [PAM8403], [Hoja de datos del amplificador clase D.],
    [28BYJ-48], [Especificaciones del motor paso a paso.],
    [ULN2003], [Hoja de datos del controlador del motor.],
    [WS2812B], [Hoja de datos y temporización de los LEDs.],
    [2N7000], [Hoja de datos del MOSFET.],
  ),
  kind: table,
  placement: none,
  caption: [Documentación técnica de los principales componentes.],
) <tab:documentacion-tecnica>

La documentación recopilada puede consultarse desde el
#link("https://github.com/Fernandaxx/TallerDeProyectoI")[repositorio del proyecto],
en el directorio `documentation/`.

// PENDIENTE: verificar que estén todas las hojas de datos en GitHub y agregar


#pagebreak(weak: true)

= Cronograma final (REVISAR) <ap:cronograma-final>

En la @tab:cronograma-final se presenta la distribución
temporal de las actividades realizadas a lo largo del
proyecto, desde su inicio hasta la instancia final de
integración, validación y documentación del prototipo.

Se conservan las etapas y el código de colores utilizados
en los cronogramas anteriores, actualizando los períodos
de ejecución de las tareas y contemplando la entrega
final prevista para el 11 de diciembre de 2026.





// PENDIENTE: confirmar la entrega final y actualizar las marcas de cierre.
#let e = table.cell(fill: rgb("#b6d7a8"))[]
#let v = table.cell(fill: rgb("#a2c4c9"))[]
#let d = table.cell(fill: rgb("#ffe599"))[]
#let c = table.cell(fill: rgb("#f9cb9c"))[]
#let f = table.cell(fill: rgb("#b4a7d6"))[]
#let p = table.cell(fill: rgb("#eeeeee"), align: center)[○]
#let m = table.cell(fill: rgb("#f2d9d9"), align: center)[
  #text(fill: rgb("#b02020"), weight: "bold")[◆]
]
#let mp = table.cell(fill: rgb("#f2d9d9"), align: center)[
  #text(fill: rgb("#b02020"), weight: "bold")[◇]
]

#let periodo(nombre) = (
  table.cell(colspan: 17, fill: rgb("#eeeeee"))[*#nombre*],
)

#let fila(nombre, marca, indices) = ([#nombre],) + range(16).map(i => if i in indices { marca } else { [] })

#figure(
  {
    set text(size: 8pt)
    set par(leading: 0.35em)

    table(
      columns: (4.8cm,) + (1fr,) * 16,
      align: (left,) + (center,) * 16,
      stroke: 0.4pt + gray,
      inset: (x: 2pt, y: 3pt),

      table.header(
        table.cell(rowspan: 2, align: horizon)[*Actividad*],
        [*Ago.*],
        table.cell(colspan: 2)[*Septiembre*],
        table.cell(colspan: 2)[*Octubre*],
        table.cell(colspan: 8)[*Noviembre*],
        [*Nov./dic.*],
        table.cell(colspan: 2)[*Diciembre*],

        ..(
          [31],
          [1–15],
          [16–30],
          [1–15],
          [16–31],
          [1–5],
          [6–12],
          [13],
          [14–16],
          [17],
          [18–23],
          [24],
          [25–29],
          [30/11–6/12],
          [7–9],
          [10–11],
        ).map(dia => text(size: 6.5pt, dia)),
      ),

      ..periodo("Etapa inicial e investigación"),

      ..fila(
        "Inicio del proyecto e informe inicial",
        e,
        (0, 1),
      ),
      ..fila(
        "Componentes, protocolos y requerimientos",
        v,
        (1, 2, 3),
      ),

      ..periodo("Diseño de hardware y software"),

      ..fila(
        "Esquemático y asignación de pines",
        d,
        (2, 3, 5, 13, 14),
      ),
      ..fila(
        "Arquitectura y máquina de estados",
        d,
        (3, 4, 5, 13, 14),
      ),
      ..fila(
        "Diseño y revisión del PCB",
        d,
        (5, 14),
      ),

      ..periodo("Desarrollo e integración del firmware"),

      ..fila(
        "Preparación del entorno y compilación",
        c,
        (2, 3),
      ),
      ..fila(
        "Pantalla OLED y adaptación de U8g2",
        c,
        (3, 4),
      ),
      ..fila(
        "Lector RFID, motor y NeoPixel",
        c,
        (3, 4, 5, 13, 14),
      ),
      ..fila(
        "DFPlayer e integración de audio",
        c,
        (4, 5, 13, 14),
      ),
      ..fila(
        "EEPROM y biblioteca de discos",
        c,
        (4, 5, 14),
      ),
      ..fila(
        "Botones y control de volumen",
        c,
        (13, 14),
      ),
      ..fila(
        "Modo configuración y cinco efectos",
        c,
        (14,),
      ),

      ..periodo("Construcción y validación"),

      ..fila(
        "Fabricación, soldadura y montaje del poncho",
        f,
        (7, 9, 11),
      ),
      ..fila(
        "Pruebas del sistema sobre el poncho",
        f,
        (11, 12, 13, 14, 15),
      ),

      ..fila(
        "Ajustes de integración y funciones faltantes",
        c,
        (11, 12, 13, 14, 15),
      ),

      ..periodo("Documentación y cierre"),

      ..fila(
        "Informes inicial y de avance",
        f,
        (1, 3, 5),
      ),
      ..fila(
        "Informe final, fotografías y anexos",
        f,
        (14,),
      ),

      [Revisión final y preparación de la entrega],
      [], [], [], [], [], [], [], [], [], [], [], [], [], [], f, p,

      ..periodo("Hitos de entrega de informes"),

      ..fila(
        "Informe inicial — 10/09/2026",
        m,
        (1,),
      ),
      ..fila(
        "Avance 1 — 05/10/2026",
        m,
        (3,),
      ),
      ..fila(
        "Avance 2 — 05/11/2026",
        m,
        (5,),
      ),
      ..fila(
        "Informe final — 11/12/2026",
        mp,
        (15,),
      ),
    )
  },
  kind: table,
  placement: none,
  caption: [
    Cronograma final de actividades del proyecto.
  ],
) <tab:cronograma-final>

#text(size: 8.5pt)[
  *Referencias:*

  #box(fill: rgb("#b6d7a8"), width: 0.7em, height: 0.7em)
  Etapa inicial ·
  #box(fill: rgb("#a2c4c9"), width: 0.7em, height: 0.7em)
  Investigación ·
  #box(fill: rgb("#ffe599"), width: 0.7em, height: 0.7em)
  Diseño ·
  #box(fill: rgb("#f9cb9c"), width: 0.7em, height: 0.7em)
  Desarrollo de firmware ·
  #box(fill: rgb("#b4a7d6"), width: 0.7em, height: 0.7em)
  Integración y documentación. \
  ◆ Entrega realizada · ◇ Entrega prevista ·
  ○ Actividad prevista.
]

El cronograma refleja la ejecución simultánea de distintas
actividades de diseño, desarrollo e integración, así como
las sucesivas revisiones realizadas durante el proyecto.

Se mantuvo el objetivo planteado en el informe inicial
de anticipar la presentación final a diciembre de 2026.

#pagebreak(weak: true)

= División de tareas del grupo (Agreguen sus horas y modifiquen lo que quieran, agg total) <ap:division-tareas>

La @tab-tareas presenta las responsabilidades principales y los aportes de cada integrante. El grupo colaboró en los informes, la integración y los ensayos, y en tareas de apoyo a los demás.

/*
Fuentes para la atribución de tareas:
- Responsabilidades de diseño KiCad, impresión 3D y fabricación física del PCB:
  confirmación de Fernanda en este chat. No se infieren de la cantidad de commits.
- Lucía: 771c931 (primera implementación del fader), fd6d9a6 (informe de software).
- Fernanda: b049725 (driver DFPlayer, servicio de reproducción y programa de prueba),
  2a9fb80 y 4217adf (actualización del informe).
- Abril: afb96f6 (compilación), cece986 (OLED/U8g2 y MEF), edb0c26 (RFID,
  motor y NeoPixel), 3e4b4a1 (integración y EEPROM), c66fb48 (biblioteca),
  c5500f3 (efectos), 567f622 (botones), 5a9bc73 (fin de pista y volumen),
  6174839 (configuración y cinco efectos), dd96c65 (sentido del fader y pausa).
- Gerónimo: 9d31946 y 97ee283 (esquemático), 64ab6b1 y 633b3fb (KiCad/PCB),
  bd39fbb y 07bce83 (hardware, materiales, bibliografía y mediciones).
Las horas 23/24/25/28 corresponden al registro anterior: no se estiman horas
nuevas contando commits. Revisarlas con el grupo si falta computar impresión 3D,
fabricación, integración, ensayos o documentación final.
*/

#figure(
  {
    set text(size: 10pt)
    set par(leading: 0.3em)
    table(
      columns: (1.15fr, 4fr, 0.7fr),
      align: left + horizon,
      stroke: 0.4pt + gray,
      inset: 5pt,
      table.header([*Integrante*], [*Responsabilidades y tareas realizadas*], [*Horas registradas*]),

      [Acuña, Lucía],
      [
        *Impresión 3D y colaboración en firmware:*
        - Impresión 3D de las piezas del tocadiscos para su integración en el prototipo.
        - Implementación inicial del control de volumen con el fader y el ADC, incluyendo filtrado y conversión de la lectura.
        - Colaboración en la integración y las pruebas, y en la documentación de drivers y servicios.
      ],
      [9+ 23 + ? h],

      [Avila, Fernanda],
      [
        *Fabricación del PCB y sistema de audio:*
        - Fabricación física de la placa de circuito impreso.
        - Desarrollo del driver del DFPlayer
        - Ensayos de audio con el PAM8403 y los parlantes; colaboración en la resolución del ruido y en el cableado definitivo.

      ],
      [40 h],

      [Bejarano, Abril],
      [
        *Desarrollo principal e integración del firmware:*
        - Organización del código y adaptación del sistema de compilación.
        - Desarrollo de la arquitectura del firmware, la máquina de estados y la planificación de tareas.
        - Programación del OLED con U8g2, RFID, control del motor, NeoPixel, EEPROM y biblioteca de discos.
        - Integración del reproductor, los botones y el fader; correcciones de inicialización y fin de pista.
        - Implementación del modo configuración, los cinco efectos luminosos, la pausa y los ajustes finales del volumen.
      ],
      [9+25 + ?h],

      [Seijo, Gerónimo],
      [
        *Diseño de hardware y trabajo en KiCad:*
        - Diseño electrónico del sistema, interfaces y asignación de pines de la EDU-CIAA-NXP.
        - Elaboración del esquemático y diseño completo del PCB tipo poncho en KiCad.
        - Preparación y ajuste de símbolos, huellas, pads, ruteo y reglas de diseño para la fabricación.
        - Revisión del diseño a partir de las devoluciones de la cátedra.
        - Documentación del hardware, lista de materiales, bibliografía y registro de mediciones del prototipo.
      ],
      [12 +28 + ? h],

      table.cell(colspan: 3, fill: rgb("#eeeeee"))[
        *Tareas compartidas por todo el grupo*
      ],
      table.cell(colspan: 3)[
        Elaboración, revisión y corrección de los informes; análisis y discusión de las decisiones de diseño; pruebas de componentes; integración del hardware, el firmware y las piezas impresas; ensayos del prototipo; resolución de problemas y colaboración en tareas de los demás integrantes.
      ],
      table.cell(colspan: 2)[*Total de horas registradas*], [*x h*],
    )
  },
  caption: [Responsabilidades principales, colaboración del grupo y horas registradas.],
  kind: table,
  placement: none,
) <tab-tareas>


#pagebreak(weak: true)

= Manual de usuario <ap:manual-usuario>

El presente manual describe las instrucciones necesarias
para la puesta en funcionamiento y utilización del
tocadiscos digital.

== Puesta en funcionamiento

+ Conectar el equipo a la fuente de alimentación de 5 V / 3 A.
+ Encender el equipo y esperar a que finalice la
  secuencia de inicialización.
+ Una vez que la pantalla indique que el sistema está
  listo, colocar un disco sobre el plato.

== Reproducción musical

Al colocar un disco registrado sobre el plato, el
sistema identifica automáticamente su etiqueta RFID/NFC,
reproduce la canción asociada, activa el giro del plato
y ejecuta el efecto luminoso correspondiente.

Durante la reproducción, el usuario puede:

- Regular el volumen mediante el potenciómetro deslizante.
- Ajustar el volumen del amplificador mediante la perilla.
- Pausar y reanudar la canción mediante el pulsador de pausa.
  Durante la pausa se detienen el motor y la iluminación;
  al reanudar se activan nuevamente.
- Detener la reproducción retirando el disco del plato.

Al finalizar la canción, la pantalla indica el fin
de pista. Para reproducir nuevamente el mismo disco,
se debe retirar el disco y volver a colocarlo sobre el plato.

== Registro de un nuevo disco

Para incorporar un nuevo disco a la biblioteca del
tocadiscos, se deben realizar los siguientes pasos:

+ Colocar un disco con una etiqueta RFID/NFC no registrada.
+ Presionar el pulsador de configuración.
+ Seleccionar la pista musical mediante el potenciómetro
  deslizante.
+ Ajustar sucesivamente las componentes R, G y B
  del color deseado.
+ Seleccionar uno de los cinco efectos luminosos
  disponibles: _Static_, _Blink_, _Breath_, _Chase_
  o _Comet_.
+ Confirmar la configuración presionando el pulsador
  de configuración desde la última etapa.

El pulsador de configuración permite avanzar entre
las etapas, mientras que el pulsador de pausa permite
retroceder. Al retroceder desde la primera etapa,
se cancela el procedimiento sin guardar los cambios.

Durante el procedimiento se recomienda mantener el
disco sobre el plato hasta finalizar la configuración.

Una vez confirmada la asignación, los parámetros
quedan almacenados en la memoria EEPROM, conservándose
incluso después de apagar el equipo.

== Preparación de la tarjeta microSD

Para incorporar archivos musicales al reproductor:

+ Apagar el equipo y retirar la tarjeta microSD.
+ Conectar la tarjeta a una computadora.
+ Verificar que la tarjeta utilice el sistema de
  archivos FAT32. Si es necesario formatearla, realizar
  antes una copia de seguridad de sus archivos.
+ Crear una carpeta denominada `02`, si no existe.
+ Incorporar los archivos MP3 utilizando nombres
  numerados de tres cifras, como `001.mp3`,
  `002.mp3` y `003.mp3`.
+ Expulsar la tarjeta de forma segura y colocarla
  nuevamente en el reproductor.

Se recomienda conservar la numeración de los archivos
ya asociados a discos registrados, dado que la
identificación de las pistas se realiza mediante
su número.



#pagebreak(weak: true)

= Videos demostrativos <ap:videos-demostrativos>

== Funcionamiento con disco conocido

El siguiente video muestra el funcionamiento integral del tocadiscos digital, incluyendo la identificación de discos, la reproducción musical, el movimiento del motor, la iluminación, control de potencia y volumen y la pausa de la reproducción.

*Enlace:* #link("https://drive.google.com/file/d/1kpn3DBgLu1OKccfNsnSgHvUCwqqudLrb/view?usp=sharing")[Video en funcionamiento]

== Funcionamiento con disco desconocido

El siguiente video muestra el modo configuración cuando se detecta un disco desconocido, donde se puede seleccionar la pista a reproducir, el color y el efecto de la iluminación.

*Enlace:* #link("https://drive.google.com/file/d/1kFM8dDG9ECxsMEE8E3o7fXh0d-X6SLu5/view?usp=sharing")[Video modo configuración]


