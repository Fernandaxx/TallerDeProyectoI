= Conclusiones <sec:conclusiones>

== Cumplimiento de los objetivos

El desarrollo del proyecto permitió obtener un prototipo
funcional de tocadiscos digital controlado mediante la
EDU-CIAA-NXP, integrando los componentes electrónicos,
el firmware y la estructura mecánica en un único equipo.

Se alcanzaron los objetivos primarios planteados en
la @sec:objetivos: la identificación de discos mediante
etiquetas RFID/NFC, la asociación de dichas etiquetas
con pistas musicales, la reproducción de archivos de
audio almacenados localmente, el control de volumen
y la presentación de información mediante una pantalla
OLED. Asimismo, se desarrolló y fabricó un PCB tipo
poncho para integrar los periféricos y se incorporó
el mecanismo de giro del disco durante la reproducción.

Respecto de los objetivos secundarios, se logró
implementar la iluminación mediante LEDs direccionables,
con cinco efectos luminosos seleccionables: _Static_,
_Blink_, _Breath_, _Chase_ y _Comet_.

También se incorporó un modo de configuración que
permite registrar nuevos discos directamente desde
el prototipo, seleccionando la pista musical, el
color RGB y el efecto luminoso asociado. Estas
asignaciones se almacenan en una memoria EEPROM
externa, permitiendo conservarlas después de apagar
el equipo sin necesidad de modificar el firmware.

Finalmente, se implementaron los controles físicos
de pausa y reanudación, además del ajuste de volumen.
La selección de canciones se realiza mediante el
intercambio de discos físicos, en lugar de incorporar
un control independiente de cambio de pista.

En consecuencia, se alcanzó el objetivo general
del proyecto y se implementaron las funcionalidades
principales y complementarias previstas, obteniendo
un prototipo autónomo que conserva la forma de
interacción característica de un tocadiscos
convencional.

== Cumplimiento de los requerimientos

A continuación se evalúa el cumplimiento de los
requerimientos establecidos durante la etapa inicial
del proyecto, respetando su clasificación y numeración
original.

La evaluación contempla las funcionalidades
implementadas en el prototipo final, las decisiones
adoptadas durante su desarrollo y las limitaciones
identificadas durante la integración.

=== Requerimientos funcionales de hardware

En la @tab:cumplimiento-hardware se presenta la
evaluación de los requerimientos funcionales de
hardware.

#figure(
  table(
    columns: (0.45fr, 1.65fr, 0.95fr, 3fr),
    align: (center, left, center, left),
    inset: 5pt,
    stroke: 0.4pt + gray,

    table.header([*N.º*], [*Requerimiento*], [*Estado*], [*Resultado obtenido*]),

    table.cell(
      colspan: 4,
      fill: rgb("#eeeeee"),
    )[*Requerimientos primarios*],

    [1],
    [Unidad central de control],
    [Cumplido],
    [La EDU-CIAA-NXP controla los periféricos y
      coordina el funcionamiento general del equipo.],

    [2],
    [Identificación RFID/NFC],
    [Cumplido],
    [Se incorporó el lector MFRC522 mediante
      comunicación SPI.],

    [3],
    [Reproducción de audio],
    [Cumplido],
    [Se integró el DFPlayer mediante UART para
      reproducir archivos almacenados en una microSD.],

    [4],
    [Amplificación de audio],
    [Cumplido],
    [Se incorporó un amplificador PAM8403 y dos
      parlantes para la reproducción estéreo.],

    [5],
    [Pantalla OLED],
    [Cumplido],
    [Se integró una pantalla SH1106 mediante I2C.],

    [6],
    [Control físico de volumen],
    [Cumplido],
    [Se incorporó un potenciómetro deslizante
      conectado al ADC de la EDU-CIAA-NXP.],

    [7],
    [Alimentación del sistema],
    [Cumplido],
    [Se implementó una alimentación de 5 V y dos
      redes de 3,3 V, con referencia de masa común.],

    [8],
    [PCB tipo poncho],
    [Cumplido],
    [Se diseñó, fabricó y montó una placa compatible
      con los conectores de expansión de la EDU-CIAA.],

    [9],
    [Mecanismo de giro],
    [Cumplido],
    [Se incorporó el motor 28BYJ-48 y su controlador
      ULN2003 para accionar el plato giratorio.],

    table.cell(
      colspan: 4,
      fill: rgb("#eeeeee"),
    )[*Requerimientos secundarios*],

    [10],
    [Iluminación direccionable],
    [Cumplido],
    [Se incorporó una tira de 22 LEDs WS2812B
      controlada por la EDU-CIAA-NXP.],

    [11],
    [Memoria EEPROM externa],
    [Cumplido],
    [Se integró una memoria 24LC256 mediante I2C
      para almacenar las asociaciones.],

    [12],
    [Integración de módulos secundarios],
    [Cumplido],
    [El PCB definitivo contempla las conexiones
      de todos los módulos secundarios previstos.],
  ),
  kind: table,
  placement: none,
  caption: [
    Evaluación de los requerimientos funcionales
    de hardware.
  ],
) <tab:cumplimiento-hardware>

Durante el desarrollo del hardware fue necesario
modificar algunas asignaciones de pines respecto
de las versiones iniciales del esquemático, con
el objetivo de facilitar el ruteo del PCB.

También se realizaron modificaciones en la cadena
de audio y en el conexionado de los módulos para
resolver las dificultades observadas durante los
ensayos preliminares.

Estos cambios no modificaron las funcionalidades
previstas, sino que permitieron mejorar su
implementación e integración en el prototipo.

=== Requerimientos funcionales de software

En la @tab:cumplimiento-software se presenta la
evaluación de los requerimientos funcionales de
software.

#figure(
  table(
    columns: (0.45fr, 1.65fr, 0.95fr, 3fr),
    align: (center, left, center, left),
    inset: 5pt,
    stroke: 0.4pt + gray,

    table.header([*N.º*], [*Requerimiento*], [*Estado*], [*Resultado obtenido*]),

    table.cell(
      colspan: 4,
      fill: rgb("#eeeeee"),
    )[*Requerimientos primarios*],

    [1],
    [Lectura del UID],
    [Cumplido],
    [Se implementó la detección de etiquetas
      RFID/NFC y la lectura de su identificador.],

    [2],
    [Asociación de discos y canciones],
    [Cumplido],
    [La biblioteca de discos permite asociar cada
      UID registrado con una pista musical.],

    [3],
    [Reproducción automática],
    [Cumplido],
    [La MEF inicia la reproducción al identificar
      un disco registrado.],

    [4],
    [Información en pantalla],
    [Cumplido],
    [Se desarrollaron interfaces gráficas para los
      estados del sistema y el modo configuración.],

    [5],
    [Discos no registrados],
    [Cumplido],
    [El sistema informa dicha condición sin iniciar
      automáticamente la reproducción.],

    [6],
    [Gestión no bloqueante y responsividad],
    [Parcial],
    [Se implementó una planificación cooperativa
      y la actualización de pantalla por páginas.
      No obstante, algunas comunicaciones y retardos
      continúan siendo bloqueantes.],

    [7],
    [Control de volumen],
    [Cumplido],
    [Se implementó la lectura del ADC, el filtrado,
      la histéresis y la conversión a los niveles
      admitidos por el DFPlayer.],

    [8],
    [Control del motor],
    [Cumplido],
    [El giro del disco se coordina con los estados
      de reproducción, pausa y finalización.],

    table.cell(
      colspan: 4,
      fill: rgb("#eeeeee"),
    )[*Requerimientos secundarios*],

    [9],
    [Efectos luminosos],
    [Cumplido],
    [Se implementaron cinco efectos luminosos
      asociados a los discos registrados.],

    [10],
    [Modo configuración],
    [Cumplido],
    [Se permite registrar nuevos discos y seleccionar
      sus parámetros sin modificar el firmware.],

    [11],
    [Persistencia de las asociaciones],
    [Cumplido],
    [Se implementó el almacenamiento de los registros
      en una memoria EEPROM externa.],

    [12],
    [Controles de reproducción],
    [Cumplido],
    [Se incorporaron las funciones de pausa,
      reanudación y ajuste de volumen. La selección
      de pista se realiza mediante los discos.],
  ),
  kind: table,
  placement: none,
  caption: [
    Evaluación de los requerimientos funcionales
    de software.
  ],
) <tab:cumplimiento-software>

La principal limitación respecto de los requerimientos
iniciales de software se encuentra en la planificación
temporal. Si bien se adoptó una arquitectura
cooperativa que permite distribuir la ejecución
de las tareas, algunas operaciones de comunicación
con los periféricos presentan tiempos de ejecución
superiores al período base del lazo principal.

Para reducir su influencia sobre el funcionamiento
del equipo se implementó la actualización de la
pantalla por páginas y se trasladó el control
periódico del motor a la interrupción de SysTick.

Por otra parte, la incorporación del modo configuración
y de la función de pausa requirió ampliar la máquina
de estados principal y los servicios asociados.
También se ajustaron el procesamiento de las lecturas
del ADC y el tratamiento de los eventos del lector
RFID durante la integración final.


== División de tareas y horas de ingeniería

La distribución de responsabilidades permitió avanzar
en paralelo en el diseño del hardware, el desarrollo
del firmware y la construcción del prototipo, mientras
que las actividades de integración, validación y
documentación se realizaron de manera colaborativa.

En la @tab-tareas se detallan las actividades realizadas
por cada integrante, las tareas compartidas y las horas
de dedicación individual.

La suma de las horas registradas por los integrantes
del grupo da como resultado un total de *XX horas
de ingeniería*.

// PENDIENTE: completar el total de horas de ingeniería.

La distribución temporal de las actividades realizadas
se presenta en el @ap:cronograma-final.


== Conclusiones generales (puro chamuyo, mejorar)

El desarrollo del tocadiscos digital permitió aplicar
de manera integrada conocimientos adquiridos durante
la carrera, particularmente en las áreas de
electrónica, programación y sistemas embebidos.


Uno de los aspectos más relevantes de la experiencia
fue abordar el desarrollo de un sistema completo
desde su concepción inicial hasta la construcción
de un prototipo funcional. Esto implicó no solo
seleccionar componentes y desarrollar el firmware,
sino también resolver problemas de compatibilidad
eléctrica, comunicación, temporización e integración
mecánica.

La realización de ensayos individuales y la posterior
integración permitieron identificar dificultades
que no resultaban evidentes durante las primeras
etapas de diseño, destacando la importancia de
la experimentación y de la revisión progresiva
de las soluciones adoptadas.

Asimismo, el trabajo en equipo, la distribución
de responsabilidades y el uso de herramientas de
control de versiones permitieron organizar el
desarrollo y coordinar las contribuciones de
los distintos integrantes.

Resultó especialmente satisfactorio alcanzar no
solo las funcionalidades principales, sino también
incorporar los objetivos secundarios planteados
al inicio del proyecto, como la configuración
de nuevos discos, el almacenamiento persistente
y los efectos luminosos.

Como posibles mejoras futuras se identifican
la optimización de las operaciones bloqueantes
del firmware, la ampliación de las opciones
de configuración y la realización de mediciones
temporales más exhaustivas sobre el sistema integrado.

En conclusión, el proyecto permitió adquirir
experiencia en las distintas etapas de un desarrollo
de ingeniería, desde la definición de los
requerimientos hasta la fabricación, programación,
integración y documentación de un producto final.

#pagebreak()
