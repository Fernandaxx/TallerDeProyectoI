= Cronograma final <ap:cronograma-final>

En la @tab:cronograma-final se presenta la distribución
temporal de las actividades realizadas a lo largo del
proyecto, desde su inicio hasta la instancia final de
integración, validación y documentación del prototipo.

Se conservan las etapas y el código de colores utilizados
en los cronogramas anteriores, actualizando los períodos
de ejecución de las tareas y contemplando la entrega
final prevista para el 11 de diciembre de 2026.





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
          [31], [1–15], [16–30], [1–15], [16–31],
          [1–5], [6–12], [13], [14–16], [17], [18–23], [24], [25–29],
          [30/11–6/12], [7–9], [10–11],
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

#pagebreak()


= Manual de usuario <ap:manual-usuario>

El presente manual describe las instrucciones necesarias
para la puesta en funcionamiento y utilización del
tocadiscos digital.

== Puesta en funcionamiento

+ Conectar el equipo a la fuente de alimentación de 5 V.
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
- Detener la reproducción retirando el disco del plato.

Al finalizar la canción, la pantalla indica el fin
de pista. Para reproducir nuevamente el mismo disco,
se debe retirarlo y volver a colocarlo sobre el plato.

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
+ Confirmar la configuración mediante el pulsador
  correspondiente.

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
  archivos FAT32.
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



#pagebreak()
