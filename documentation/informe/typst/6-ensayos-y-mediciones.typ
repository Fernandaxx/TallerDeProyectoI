
= Ensayos y mediciones (agregen sus dificultades) <sec:ensayos>

== Construcción e integración del prototipo

Durante el desarrollo del proyecto se realizaron
ensayos individuales de los componentes y pruebas
progresivas de integración, hasta obtener el sistema
completo sobre el PCB conectado a la EDU-CIAA-NXP.

La fabricación del circuito impreso, su perforación
y la soldadura de los componentes se realizaron
sin inconvenientes significativos. El procedimiento
de fabricación se presentan
en el @ap:fabricacion-pcb.

Una vez finalizado el montaje del PCB, se procedió
a conectar los periféricos y a distribuir los
componentes dentro del gabinete del tocadiscos.

En la @fig:montaje-interno se observa la disposición
interna de los componentes del prototipo.

#figure(
  image("../images/montaje_interno.jpg", width: 80%),
  placement: none,
  caption: [
    Distribución interna de los componentes
    y conexionado del prototipo.
  ],
) <fig:montaje-interno>


== Ensayos y dificultades de hardware

Durante las primeras etapas del proyecto se realizaron
pruebas individuales de algunos componentes utilizando
una placa ESP32, entre ellos la pantalla OLED. Esto
permitió familiarizarse con los dispositivos y comprobar
su funcionamiento antes de desarrollar los controladores
sobre la EDU-CIAA-NXP.

Una de las principales dificultades encontradas durante
las pruebas preliminares fue la presencia de ruido
audible en los parlantes al conectar el reproductor
DFPlayer y el amplificador PAM8403 mediante una
protoboard.

El problema se resolvió al trasladar el circuito al PCB
y realizar el conexionado definitivo. Para reducir la
susceptibilidad a interferencias se utilizaron cables
trenzados para las conexiones a los parlantes y un
cable estéreo mallado entre las salidas DAC del
DFPlayer y las entradas del amplificador.

También se detectó durante las pruebas la necesidad
de establecer una referencia de masa común para las
señales de audio entre ambos módulos.

La mejora obtenida permite atribuir el problema
inicial al montaje y conexionado sobre protoboard,
aunque no se realizaron mediciones que permitan
determinar el aporte individual de cada modificación.

En la @tab:ensayos-audio se resumen las observaciones
realizadas durante las pruebas de audio.

#figure(
  table(
    columns: (1.4fr, 2.2fr, 2.4fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: left + horizon,

    table.header([*Montaje*], [*Problema observado*], [*Resultado*]),

    [Protoboard], [Presencia de ruido audible en los parlantes.], [Reproducción musical con interferencias.],

    [Conexión sin masa de señal], [Ausencia de sonido.], [Se incorporó la referencia de masa común.],

    [PCB y cableado definitivo],
    [No se percibe el ruido observado inicialmente.],
    [Reproducción musical satisfactoria.],
  ),
  kind: table,
  placement: none,
  caption: [
    Resultados cualitativos de los ensayos
    de la cadena de audio.
  ],
) <tab:ensayos-audio>


== Ensayos y dificultades de software

El desarrollo del firmware se realizó de manera modular,
probando los controladores y servicios antes de su
integración con la máquina de estados principal.

Una de las primeras dificultades fue la comunicación
con la pantalla OLED sobre la EDU-CIAA-NXP. Para
resolverla se adaptó la biblioteca U8g2 a las funciones
de comunicación y temporización de la sAPI.
Posteriormente, se implementó la actualización por
páginas para reducir el tiempo ocupado por la pantalla
en cada ejecución del lazo principal.

Durante la integración también fue necesario revisar
la correspondencia entre las conexiones del PCB y
las asignaciones de GPIO del firmware, particularmente
las señales del motor, el lector RFID y la entrada
BUSY del reproductor de audio.

Otro aspecto que requirió especial atención fue la
coordinación temporal de los periféricos. Se separó
la actualización del motor de las tareas del lazo
principal, ejecutándola desde la interrupción de
SysTick para favorecer la regularidad del giro.

Asimismo, se incorporaron mecanismos de filtrado
para las lecturas del potenciómetro y del lector
RFID, junto con un algoritmo de antirrebote para
los pulsadores.

Estas modificaciones permitieron integrar las
distintas funcionalidades en una única aplicación,
cuya implementación definitiva se describe en el
capítulo de diseño de software.



== Validación del sistema final

Una vez integrado el hardware con el firmware,
se realizaron pruebas funcionales sobre el PCB
construido, verificando la interacción entre los
distintos componentes del sistema.

Los ensayos contemplaron la reproducción musical,
la detección del retiro del disco, la finalización
de las pistas, el ajuste de volumen y la conservación
de las asociaciones almacenadas en la memoria EEPROM.

En la @tab:validacion-final se presentan las
comprobaciones funcionales del prototipo.


// Completar la última columna con los resultados
// efectivamente observados sobre el prototipo final.
// Indicar si hubo fallas, limitaciones o casos particulares.

#figure(
  table(
    columns: (1.4fr, 3fr, 1.3fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: left + horizon,

    table.header([*Ensayo*], [*Comportamiento esperado*], [*Resultado*]),

    [Identificación del disco],
    [Reconocimiento del UID y reproducción de
      la pista asociada.],
    [Pendiente],

    [Disco desconocido], [Aviso en pantalla sin iniciar la reproducción.], [Pendiente],

    [Retiro del disco], [Detención del audio, del motor y de la iluminación.], [Pendiente],

    [Fin de pista], [Detención de los efectos e indicación en pantalla.], [Pendiente],

    [Control de volumen],
    [Variación del volumen mediante el potenciómetro
      deslizante.],
    [Pendiente],

    [Pausa y reanudación], [Interrupción y continuación de la pista musical.], [Pendiente],

    [Motor], [Giro regular durante la reproducción.], [Pendiente],

    [Efectos luminosos], [Ejecución de los cinco efectos implementados.], [Pendiente],

    [Modo configuración],
    [Asignación de una pista, un color y un efecto
      a un disco no registrado.],
    [Pendiente],

    [Persistencia],
    [Conservación de los parámetros configurados
      después de apagar y encender el equipo.],
    [Pendiente],
  ),
  kind: table,
  placement: none,
  caption: [
    Ensayos funcionales realizados sobre el prototipo
    integrado.
  ],
) <tab:validacion-final>

Las interfaces gráficas utilizadas durante el
funcionamiento se presentan en la @fig:pantallas-mef
y la @fig:pantallas-configuracion.


// Incorporar aquí las mediciones eléctricas realizadas
// sobre el PCB final, si están disponibles.
// Por ejemplo:
// - Tensión de alimentación con el sistema bajo carga.
// - Consumo de corriente.
// - Niveles lógicos de las señales de comunicación.
// - Temporización de la señal de los NeoPixel.
// - Frecuencia de actualización del motor.
// - Tiempos de comunicación con la pantalla OLED.
//
// Agregar valores medidos, condiciones del ensayo,
// instrumento utilizado y capturas de osciloscopio.
// No repetir mediciones preliminares de la sección 4
// como si fueran resultados posteriores al PCB.


== Resultado final

En la @fig:prototipo-final se presenta el resultado
del desarrollo, con los componentes electrónicos,
mecánicos y la interfaz con el usuario integrados
en el gabinete del tocadiscos.

#figure(
  image("../images/prototipo_final_fig24.jpeg", width: 90%),
  placement: none,
  caption: [
    Prototipo final del tocadiscos digital.
  ],
) <fig:prototipo-final>

En el @ap:videos-demostrativos se incluyen videos
del funcionamiento integral del sistema y de los
efectos luminosos implementados.

#pagebreak()
