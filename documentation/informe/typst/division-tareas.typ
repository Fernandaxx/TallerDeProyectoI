= División de tareas del grupo

Con el fin de organizar el desarrollo y permitir el trabajo en paralelo, las principales tareas del proyecto se distribuyeron entre los integrantes del grupo. Cada integrante tendrá responsabilidades principales sobre determinados bloques del sistema, aunque las etapas de integración, pruebas, validación y documentación se realizarán de manera conjunta.

En la @tab-tareas se presenta la división de tareas del grupo, actualizada según el trabajo realizado, y las horas computadas por cada integrante.

#figure(
  table(
    columns: (1.1fr, 3fr, 0.87fr),
    align: (left, left, left),
    stroke: 0.4pt + gray,
    inset: 7pt,

    table.header([*Integrante*], [*Tareas asignadas*], [*Horas computadas*]),

    [Acuña, Lucía],
    [
      Efectos de iluminación y movimiento:
      - Programación de los LEDs NeoPixel.
      - Programación del motor.
      - Desarrollo de la biblioteca de efectos.
    ],
    [23 h],

    [Avila, Fernanda],
    [
      Reproducción de audio e identificación RFID:
      - Programación del reproductor de audio.
      - Ruido del amplificador.
      - Programación del lector RFID.
    ],
    [24 h],

    [Bejarano, Abril],
    [
      Interfaz, almacenamiento y lógica principal:
      - Diseño de la arquitectura del firmware y máquina de estados.
      - Programación de la pantalla OLED.
      - Programación de la memoria EEPROM.
      - Desarrollo de la biblioteca de discos.
    ],
    [25 h],

    [Seijo, Gerónimo],
    [
      Hardware e integración física:
      - Asignación de pines de la EDU-CIAA-NXP.
      - Diseño del esquemático.
      - Diseño de la PCB tipo poncho.
    ],
    [28 h],
  ),

  caption: [División de tareas y horas invertidas por cada integrante del grupo.],
  kind: table,
) <tab-tareas>


El cronograma final de las actividades realizadas y el hito de entrega del 11/12/2026 se presentan en el @ap:cronograma-final.
