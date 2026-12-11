#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node

= Diseño de software

El firmware del sistema se desarrolló en lenguaje C sobre la plataforma EDU-CIAA-NXP, utilizando la biblioteca sAPI del entorno firmware_v3 @pernia_sapi @pernia_firmware_v3,  que proporciona una interfaz de acceso a los periféricos del microcontrolador LPC4337, entre ellos GPIO, SPI, I²C, UART, ADC y la base de tiempo del sistema.

El diseño se realizó mediante una arquitectura modular y jerárquica, separando el acceso a los periféricos, los servicios de alto nivel y la lógica de funcionamiento general. Esta organización permitió desarrollar y ensayar individualmente los distintos módulos antes de realizar su integración en el firmware definitivo.

La lógica de control se implementó mediante una máquina
de estados finitos (MEF), encargada de coordinar la
identificación de discos, la reproducción de audio,
la actualización de la interfaz gráfica, el control
del motor y los efectos luminosos. Además, se incorporó
una submáquina de estados para configurar nuevas
asociaciones entre etiquetas RFID/NFC, pistas musicales,
colores y efectos luminosos, almacenándolas de forma
persistente en la memoria EEPROM.

Para la ejecución de las tareas se adoptó un esquema de planificación cooperativa, complementado con una interrupción periódica de SysTick para aquellas operaciones que requieren mayor regularidad temporal, como el accionamiento del motor paso a paso.

== Arquitectura y modularización del firmware

El firmware se organiza en cuatro capas (@fig:arquitectura). La aplicación coordina los servicios y estos utilizan los drivers para acceder a los periféricos. El control de volumen y los botones acceden directamente al ADC y a los GPIO de la sAPI, respectivamente; el servicio de reproducción también consulta por GPIO la señal BUSY. Esta separación concentra los protocolos de comunicación en los drivers y la lógica de funcionamiento en los servicios y la MEF.

#figure(
  image("../images/arquitectura_firmaware.svg", width: 50%),
  caption: [Arquitectura del firmware.],
) <fig:arquitectura>

- *sAPI:* proporciona las funciones necesarias para configurar y utilizar los periféricos de la EDU-CIAA-NXP, incluyendo las interfaces de comunicación, las entradas y salidas digitales, el conversor analógico-digital y la base de tiempo.
- *Drivers:* un módulo por periférico (`oled`, `eeprom`, `rc522`, `neopixel`, `motor` y `dfplayer`), que encapsula su protocolo y sus particularidades.
- *Servicios:* implementan las funcionalidades de alto
  nivel del sistema utilizando los drivers y, cuando
  corresponde, accediendo directamente a los periféricos
  mediante la sAPI. Esta capa está constituida por los
  módulos `display`, `biblioteca`, `rfid`, `efectos`,
  `reproductor`, `volumen`, `botones` y `configuracion`.
- *Aplicación:* `main.c`, que inicializa el sistema y ejecuta el bucle principal, y `mef.c`, la máquina de estados que coordina los servicios.


=== Planificación y temporización

La planificación de las tareas se implementó mediante un
esquema cooperativo sin sistema operativo, utilizando como
base de tiempo la interrupción periódica de SysTick,
configurada con un período de 1 ms.

En cada interrupción se ejecuta la función `tickHook()`,
encargada de invocar la tarea de control del motor e
incrementar un contador temporal. Al alcanzar los 20 ms,
se activa una bandera (`flagMEF`) que habilita la ejecución
de las tareas del lazo principal.

El programa principal permanece a la espera de esta
bandera. Cuando se encuentra activa, la limpia y ejecuta
secuencialmente las tareas correspondientes. Para aquellas
operaciones que requieren períodos mayores se utilizan
contadores independientes, expresados como múltiplos del
período base de 20 ms.

En la @fig:esquema-ejecucion se presenta el esquema de
ejecución del firmware, donde se distingue el procesamiento
realizado en la interrupción de SysTick de las tareas
ejecutadas en el lazo principal, así como el mecanismo
de sincronización entre ambos.

#figure(
  image("../images/esquema_ejecucion.svg", width: 70%),
  kind: image,
  caption: [
    Esquema de ejecución del firmware y sincronización
    entre la interrupción de SysTick y el lazo principal.
  ],
) <fig:esquema-ejecucion>

La lectura del RFID se realiza cada diez ciclos del lazo
principal, equivalentes a un período nominal de 200 ms,
mientras que la lectura del control de volumen se realiza
cada tres ciclos, equivalentes a 60 ms. La actualización
de los botones, la máquina de estados, los efectos
luminosos y la pantalla se realiza en cada ciclo del
lazo principal.

El control del motor constituye una excepción al esquema
cooperativo, ya que su tarea se ejecuta desde la
interrupción periódica. Esta decisión permite reducir
la influencia de las operaciones de mayor duración del
lazo principal sobre la regularidad del movimiento.

En la @tab:tareas-firmware se resumen las tareas del
sistema, sus períodos nominales de ejecución, el contexto
en el que se ejecutan y la función que desempeña cada una.

#figure(
  table(
    columns: (1fr, 0.65fr, 0.85fr, 2.5fr),
    align: (left, center, center, left),
    inset: 6pt,

    table.header([*Tarea*], [*Período nominal*], [*Contexto de ejecución*], [*Función*]),

    [Base de tiempo],
    [1 ms],
    [Interrupción],
    [Genera la referencia temporal del sistema y
      habilita periódicamente el lazo principal.],

    [Motor],
    [2 ms],
    [Interrupción],
    [Avanza un paso de la secuencia de excitación
      mientras el giro se encuentra habilitado.],

    [RFID],
    [200 ms],
    [Lazo principal],
    [Detecta la presencia o el retiro de un disco
      y obtiene el UID de la etiqueta.],

    [Volumen],
    [60 ms],
    [Lazo principal],
    [Lee y filtra las muestras del ADC y traduce
      la posición del fader a un nivel de volumen.],

    [Botones],
    [20 ms],
    [Lazo principal],
    [Detecta las pulsaciones de los controles físicos
      y aplica el mecanismo de antirrebote.],

    [MEF],
    [20 ms],
    [Lazo principal],
    [Evalúa los eventos del sistema y ejecuta las
      acciones y transiciones correspondientes.],

    [Efectos luminosos],
    [20 ms],
    [Lazo principal],
    [Evalúa la actualización del efecto luminoso
      seleccionado según su temporización.],

    [Pantalla],
    [20 ms],
    [Lazo principal],
    [Gestiona la actualización del contenido de
      la pantalla mediante la transmisión por páginas.],

    [Reproductor],
    [Por evento],
    [Lazo principal],
    [Envía los comandos de control al DFPlayer
      según las acciones requeridas por el sistema.],
  ),
  caption: [
    Tareas del firmware, períodos nominales y
    contexto de ejecución.
  ],
) <tab:tareas-firmware>

Los períodos indicados corresponden a los valores
nominales establecidos en el firmware. La duración
efectiva de cada ciclo depende del tiempo de ejecución
de las operaciones realizadas, incluyendo las
transacciones de comunicación con los periféricos.
Por lo tanto, el esquema no garantiza el cumplimiento
estricto de todos los períodos ante operaciones que
superen los 20 ms del período base.

*Consideraciones temporales de los periféricos*
- *Pantalla:* enviar los 1024 bytes de la pantalla completa por I2C a 100 kHz demora unos 100 ms (1024 bytes × 9 bits / 100 kHz), tiempo durante el cual las demás tareas quedarían detenidas. Por eso se utiliza el modo de una página de U8g2: el buffer en RAM ocupa 128 bytes y en cada pasada del lazo se dibuja y transmite la página correspondiente. Se estimaba que la transmisión de una página demore unos 12 ms aproximadamente, pero en la práctica se midieron retardos de 15 ms. Este reparto reduce la duración de cada actualización parcial, aunque no garantiza que el conjunto de tareas termine dentro de los 20 ms del período base.
- *Tira de LEDs:* la señal de datos del WS2812B requiere
  una temporización precisa @worldsemi_ws2812b, por lo
  que se genera por software con las interrupciones
  temporalmente deshabilitadas. Para 22 LEDs, el tiempo
  nominal de transmisión es de
  22 × 24 bits × 1,25 µs = 660 µs, seguido de un
  intervalo de reset de 60 µs con las interrupciones
  nuevamente habilitadas. La transmisión se realiza
  al cambiar el contenido de la tira, según el efecto
  luminoso seleccionado. Durante este intervalo puede
  retrasarse la atención de la interrupción de SysTick
  y, por lo tanto, la actualización del motor.

- *Reproductor de audio:* el envío de comandos al
  DFPlayer incorpora un retardo de 100 ms. Estas
  operaciones se realizan ante eventos del sistema,
  aunque pueden prolongar la duración de una iteración
  del lazo principal.

- *Memoria EEPROM:* las operaciones de escritura
  incluyen una espera de 6 ms por cada tramo escrito,
  además del tiempo de comunicación por I2C. Estas
  operaciones se realizan durante la carga inicial
  de la biblioteca y al confirmar una nueva asociación.

  Como la sincronización utiliza una bandera booleana,
las activaciones que ocurren mientras esta permanece
activa no se acumulan. Por ello, ante operaciones
bloqueantes, los períodos efectivos de las tareas
pueden superar los valores nominales establecidos.

=== Drivers

La capa de drivers contiene un módulo por periférico. Los drivers utilizan principalmente la sAPI del proyecto CIAA @pernia_firmware_v3; el de NeoPixel accede además al contador DWT y al registro GPIO para generar la señal con precisión temporal. Cada módulo oculta a las capas superiores el protocolo y las particularidades del componente, de modo que cambiar un periférico solo obliga a modificar su driver. Los periféricos de comunicación se configuran una sola vez en el arranque, desde `main.c`: UART a 9600 baudios para el reproductor, I2C a 100 kHz compartido entre la pantalla y la memoria, y SPI para el lector RFID. Luego cada driver se inicializa por separado. Las transferencias son síncronas y algunas incluyen retardos explícitos; sus tiempos deben considerarse en la planificación cooperativa descripta en la sección anterior.

==== oled

Maneja la pantalla OLED de 128 × 64 píxeles con controlador SH1106 mediante la biblioteca U8g2 @olikraus_u8g2, de código abierto, que se adaptó para comunicarse por el I2C de la sAPI. La biblioteca ya contempla este controlador y el desplazamiento de 2 columnas de su memoria interna (132 columnas frente a 128 visibles) @sinowealth_sh1106, y aporta el dibujo de texto con tipografías de mapa de bits y de imágenes almacenadas en memoria de programa, como las animaciones de inicio y advertencia. El disco giratorio se dibuja mediante primitivas gráficas. La configuración de U8g2 utiliza un buffer de una página de 128 bytes; `tareaPantalla` dibuja y transmite una página por ejecución mediante `u8g2_FirstPage` y `u8g2_NextPage`. A 100 kHz, la transmisión de cada página demora unos 15 ms, algo más que el valor teórico de 11,5 ms (128 bytes × 9 bits / 100 kHz) por la sobrecarga de la biblioteca y de la sAPI. De esta forma el servicio `display` divide la actualización de la pantalla completa en varias pasadas del lazo, limitando la duración de cada transferencia síncrona.

==== eeprom

Maneja la memoria EEPROM 24LC256 por I2C, en el mismo bus que la pantalla, con dirección de dispositivo `0x50`. Es un driver de acceso a bytes, no conoce el formato de los datos que se guardan ya que de eso se ocupa el servicio de biblioteca de discos. Expone dos operaciones, `eepromLeer` y `eepromEscribir`, que reciben una dirección de 16 bits, un buffer y una cantidad de bytes, y devuelven si la transacción fue exitosa. Esto permite cambiar la estructura de la información sin cambiar el driver de la memoria.

La lectura envía la dirección de 2 bytes y luego lee
de forma secuencial la cantidad solicitada, de modo
que un registro completo puede obtenerse mediante
una única operación de lectura.

La escritura está limitada por las páginas internas
de 64 bytes del dispositivo. Para evitar atravesar
sus límites, el driver calcula la cantidad de bytes
disponibles en la página actual y divide la escritura
en los tramos correspondientes. Después de cada tramo
espera 6 ms, considerando el tiempo máximo de escritura
interna de 5 ms indicado por el fabricante.

Las operaciones I2C son síncronas. Las escrituras se
realizan durante la inicialización de la biblioteca
de discos y al confirmar nuevas asociaciones mediante
el modo configuración.

==== rc522


// biblioteca: usamos una adaptacion a edu ciaa de la libreria mfrc522 de balboa
// está en la bibliografia como @balboa_rfid

Maneja el lector RFID RC522, basado en el MFRC522 de NXP @nxp_mfrc522, por SPI. Es una adaptación a la EDU-CIAA de la biblioteca de Balboa @balboa_rfid, reducida a lo necesario: detectar una etiqueta ISO 14443A y leer su UID, sin autenticación ni acceso a bloques. Expone `rc522_init`, `rc522_version` y `rc522_read_uid`.

Todas las operaciones se reducen a leer y escribir registros del chip: cada transferencia SPI comienza con un byte de dirección (con el bit 7 en alto para lecturas), y el chip select y el reset se manejan por GPIO. `rc522_init` hace el reset, configura el temporizador de espera (unos 10 ms), la modulación y la ganancia, y enciende la antena. `rc522_version` permite verificar que el lector responde por SPI.

`rc522_read_uid` sigue la secuencia de ISO 14443A: despierta la etiqueta (WUPA), realiza la anticolisión, la selecciona y, si el UID no está completo, repite el proceso en un segundo nivel de cascada. Así se leen UID de 4 y de 7 bytes, como los de las etiquetas NTAG usadas. Al final deja la etiqueta detenida (HLTA) para que la lectura siguiente vuelva a empezar con WUPA. El resultado de cada intento se informa como `RC522_OK`, `RC522_NOTAG`, `RC522_COLLISION` o `RC522_ERROR`; el driver no decide si hay un disco apoyado, de eso se ocupa el servicio `rfid`.


==== neopixel

Controla la tira de 22 LEDs WS2812B mediante una
única línea GPIO conectada al transistor MOSFET Q1.

Para generar la señal se utiliza el contador de
ciclos `DWT->CYCCNT` del Cortex-M4. Con una frecuencia
de reloj de 204 MHz, su resolución temporal es
de aproximadamente 4,9 ns.

La elección del DWT permite establecer los tiempos
de cada pulso mediante la lectura directa del contador
de ciclos, sin configurar un temporizador periférico
ni utilizar interrupciones para cada transición.

En la @tab:temporizacion-neopixel se presentan los
tiempos nominales utilizados y su equivalencia en
ciclos del procesador.

#figure(
  table(
    columns: (1.5fr, 1fr, 1fr),
    align: (left, center, center),
    stroke: 0.5pt,
    inset: 5pt,

    table.header([*Parámetro*], [*Tiempo*], [*Ciclos*]),

    [Pulso alto para bit 0], [0,40 µs], [81],
    [Pulso alto para bit 1], [0,80 µs], [163],
    [Período de bit], [1,25 µs], [255],
    [Intervalo de reset], [60 µs], [12240],
  ),
  kind: table,
  placement: none,
  caption: [Temporización nominal del driver NeoPixel.],
) <tab:temporizacion-neopixel>

Los datos de cada LED se transmiten en orden GRB,
comenzando por el bit más significativo de cada
componente. Durante la transmisión se deshabilitan
las interrupciones para reducir las alteraciones
en la duración de los pulsos.

La señal GPIO se genera con lógica invertida debido
a la etapa de adaptación de nivel implementada
mediante Q1.

El driver proporciona las funciones `neopixelMostrar`,
para asignar un mismo color a todos los LEDs, y
`neopixelMostrarArreglo`, para transmitir un color
independiente a cada uno de ellos. Esta última se
utiliza para implementar los efectos luminosos.

==== motor

Gestiona la secuencia de excitación de las bobinas
del motor paso a paso 28BYJ-48. Configura cuatro
salidas GPIO y utiliza el modo de paso completo
(_full-step_), manteniendo dos bobinas energizadas
en cada posición de la secuencia.

La función `motorPaso` avanza una posición de la
secuencia en el sentido de giro establecido.
El servicio `efectos` controla su ejecución periódica
desde la interrupción de SysTick.



*Temporización y velocidad del motor* (A CHEQUEAR, y donde poner?)

El motor paso a paso se controla desde la interrupción de
SysTick para mantener una frecuencia de actualización
independiente de las tareas del lazo principal. Se estableció
un período de 2 ms entre pasos, obteniéndose una frecuencia
nominal de:

$ f_p = 1 / T_p = 1 / (2 dot 10^(-3)) = 500 "pasos/s" $

Considerando que el motor 28BYJ-48 opera en modo de paso
completo (_full-step_) y requiere nominalmente 2048 pasos
por revolución del eje de salida, la velocidad angular
resulta:

$
  n = (60 dot f_p) / N_p
  = (60 dot 500) / 2048
  approx 14.65 "rpm"
$

La velocidad de giro se mantiene nominalmente constante
durante la reproducción, dado que el período entre pasos
permanece fijo. Este valor es teórico y supone una relación
de reducción de 1/64 y ausencia de pérdida de pasos.
Su verificación experimental se presenta en la sección
de ensayos y mediciones.

==== dfplayer

Controla el reproductor MP3 (MP3-TF-16P) mediante UART
a 9600 baudios @dfrobot_dfplayer. La decodificación
de los archivos almacenados en la tarjeta microSD
se realiza internamente en el módulo.

El driver expone las funciones `mp3Init`,
`mp3Reproducir`, `mp3Detener`, `mp3Pausar`,
`mp3Continuar`, `mp3Volumen` y `mp3CantidadPistas`.

El envío de comandos se realiza mediante la función
`mp3EnviarComando`, que construye una trama de 10 bytes
según la estructura presentada en la @tab:trama-dfplayer.

#figure(
  table(
    columns: (0.7fr, 1.8fr, 1fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: (center, left, center),

    [*Byte*], [*Campo*], [*Valor*],

    [0], [Inicio], [`0x7E`],
    [1], [Versión], [`0xFF`],
    [2], [Longitud], [`0x06`],
    [3], [Comando], [Variable],
    [4], [Solicitud de confirmación], [`0x00`],
    [5], [Parámetro, byte alto], [Variable],
    [6], [Parámetro, byte bajo], [Variable],
    [7], [Checksum, byte alto], [Calculado],
    [8], [Checksum, byte bajo], [Calculado],
    [9], [Fin], [`0xEF`],
  ),
  caption: [
    Estructura de la trama de comandos del DFPlayer.
  ],
) <tab:trama-dfplayer>

El checksum se obtiene mediante el complemento a dos
de la suma de los bytes comprendidos entre la versión
y el parámetro de la trama, utilizando una representación
de 16 bits:

$ C = (- sum_(i=1)^6 b_i) mod 2^16 $

Las pistas se reproducen mediante el comando de carpeta
y número (`0x0F`), utilizando la carpeta `02` de la
microSD. El parámetro contiene el número de carpeta
en el byte alto y el número de pista en el byte bajo.

Durante la inicialización, `mp3Init()` espera 1,5 s
para permitir el montaje de la microSD, establece
el volumen inicial en 20 y desactiva las repeticiones.
Cada comando enviado es seguido por un retardo de
100 ms.

La función `mp3CantidadPistas()` consulta la cantidad
de archivos de la carpeta mediante el comando `0x4E`.
Para ello descarta los datos anteriores presentes
en la recepción UART, envía la consulta y analiza
la trama de respuesta. Si identifica una respuesta
válida para dicho comando, obtiene la cantidad de
pistas a partir de su parámetro.

Esta información se utiliza en el modo configuración
para establecer el rango de pistas que el usuario
puede seleccionar. La detección del fin de pista se
realiza mediante la salida BUSY, gestionada por el
servicio `reproductor`.

Los comandos utilizados por el driver y sus respectivos
parámetros se detallan en el @ap:protocolo-dfplayer.

=== Servicios



La capa de servicios se ubica entre la máquina de estados
y los drivers. Cada servicio implementa la lógica propia
de una función del reproductor (identificar un disco,
mostrar información, controlar los efectos) y utiliza
los drivers para acceder al hardware, de modo que la
máquina de estados trabaja con operaciones de alto nivel
sin conocer protocolos ni direcciones.

Los servicios se ejecutan mediante tareas periódicas
o a partir de eventos del sistema. Algunos acceden
directamente a los periféricos mediante la sAPI, como
los servicios de volumen y botones, mientras que otros
utilizan las funciones de los drivers o de los demás
servicios.

==== Biblioteca de discos


Administra la tabla que asocia cada disco con sus datos.
Cada registro contiene el UID de la etiqueta RFID/NFC,
el número de pista en la microSD, las componentes RGB
del color, el efecto luminoso seleccionado y el nombre
del artista y de la canción. Los registros tienen un
tamaño fijo de 64 bytes y se almacenan de forma
consecutiva en la EEPROM.

Un registro vacío se reconoce porque su primer byte
vale `0xFF`. Esta marca permite realizar las siguientes
operaciones sin reservar espacio para una cabecera:

- *Carga inicial:* al arrancar, `bibliotecaInit` lee
  el primer byte de la tabla. Si es distinto de `0xFF`,
  la tabla ya fue cargada y no se modifica; en caso
  contrario, escribe los discos iniciales, definidos
  como una constante en memoria de programa. Una opción
  de compilación permite forzar el borrado y la recarga
  de la tabla.

- *Búsqueda:* `bibliotecaBuscar` recibe el UID leído
  por el lector RFID y recorre los registros en orden,
  leyendo únicamente el UID de cada uno hasta encontrar
  una coincidencia o alcanzar un registro vacío.
  Si encuentra el disco, lee el registro completo,
  asegura la terminación de las cadenas de texto y
  devuelve su índice; en caso contrario, devuelve -1.

- *Almacenamiento:* `bibliotecaGuardar` recorre la tabla
  hasta encontrar un registro con el mismo UID o una
  posición vacía. En el primer caso actualiza los datos
  existentes y, en el segundo, incorpora un nuevo disco.
  Si la tabla está completa o se produce un error de
  comunicación, informa que la operación no fue exitosa.

Los UID de 4 bytes se completan con ceros hasta alcanzar
los 7 bytes del campo reservado para el identificador.
La búsqueda lineal resulta adecuada para la cantidad
de discos prevista y permite mantener una estructura
de almacenamiento simple.

La máquina de estados utiliza este servicio tanto para
identificar los discos durante el funcionamiento normal
como para almacenar las asociaciones realizadas en el
modo configuración.

==== Volumen (a chequear)



Este servicio lee la posición del potenciómetro deslizante
mediante el ADC de la EDU-CIAA-NXP y la traduce a un nivel
de volumen entre 0 y 30, correspondiente al rango admitido
por el DFPlayer.

La tarea `tareaVolumen` se ejecuta con un período nominal
de 60 ms. Para reducir las fluctuaciones de la señal,
se implementó un filtro de promedio móvil de cuatro
muestras, equivalente a una ventana nominal de 240 ms:

$ overline(x)[k] = 1/4 sum_(i=0)^3 x[k-i] $

Las muestras se almacenan en un buffer circular, de modo
que en cada ejecución se reemplaza únicamente la muestra
más antigua.

A partir de la calibración del potenciómetro se
establecieron los límites de 15 y 1000 cuentas del ADC,
permitiendo alcanzar los niveles extremos de volumen
a pesar de las diferencias respecto del rango teórico
de 0 a 1023.

Dentro del intervalo calibrado, la conversión se realiza
mediante:

$ V = floor((overline(x) - 15) / (1000 - 15) dot 30) $

Para valores inferiores o iguales a 15 se asigna el
nivel 0, mientras que para valores superiores o iguales
a 1000 se asigna el nivel 30.

Además, se establece una histéresis de 16 cuentas del
ADC respecto de la última posición aplicada. Solo cuando
se supera este umbral y cambia el nivel de volumen se
genera un evento que la máquina de estados utiliza para
actualizar el reproductor.

El servicio también proporciona la posición filtrada
del potenciómetro y una función de escalado a un rango
arbitrario, utilizadas en el modo configuración para
seleccionar pistas, componentes RGB y efectos luminosos.



==== Botones

Este servicio gestiona la lectura de los dos pulsadores
conectados a GPIO4 y GPIO6, configurados como entradas
con resistencias de pull-up internas. Debido a esta
configuración, una pulsación corresponde a un nivel
lógico bajo.

La función `botonesActualizar` se ejecuta con un período
nominal de 20 ms e implementa un algoritmo de antirrebote
mediante la comparación de lecturas consecutivas.

Para cada pulsador se almacena su estado filtrado y
un contador de lecturas diferentes respecto de dicho
estado. Si la lectura coincide con el estado almacenado,
el contador se reinicia. Si difiere durante dos lecturas
consecutivas, se acepta el nuevo estado.

Este criterio corresponde a una ventana nominal de
antirrebote de 40 ms y permite reducir la generación
de eventos producidos por las transiciones mecánicas
del pulsador.

Cuando se confirma una transición al estado presionado,
se activa una bandera de pulsación. La función
`botonSePulso` devuelve dicha bandera y la limpia,
permitiendo que cada pulsación confirmada se procese
una sola vez, independientemente del tiempo durante
el cual se mantiene presionado el botón.

==== Efectos

Este servicio coordina el movimiento del disco y la
iluminación mediante los drivers `motor` y `neopixel`.
Cada disco tiene asociado un color RGB y uno de los
cinco efectos luminosos disponibles.

Para implementar los efectos se utiliza un buffer que
contiene el color de cada uno de los 22 LEDs. Cada
algoritmo genera un cuadro de la animación a partir de
una variable de fase, que determina su posición dentro
del ciclo del efecto.

Los efectos se organizan mediante una tabla de estructuras
que contiene un puntero a la función encargada de generar
el cuadro, la cantidad de ticks entre actualizaciones y
la cantidad de fases que componen un ciclo.

La función `tareaEfectos` se ejecuta desde el lazo
principal con un período nominal de 20 ms. Cuando se
alcanza el intervalo correspondiente al efecto
seleccionado, se genera un nuevo cuadro, se transmite
el contenido del buffer a la tira de LEDs y se actualiza
la fase.

En la @tab:efectos-luminosos se describen los efectos
implementados y sus intervalos nominales de actualización.

#figure(
  table(
    columns: (1fr, 3fr, 1.2fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: (left, left, center),

    table.header([*Efecto*], [*Descripción*], [*Intervalo de actualización*]),

    [Static],
    [Mantiene todos los LEDs encendidos con el color
      seleccionado y una intensidad constante.],
    [Por evento],

    [Blink], [Alterna el encendido y apagado de toda la tira.], [500 ms],

    [Breath],
    [Varía progresivamente la intensidad luminosa,
      generando un efecto de respiración.],
    [40 ms],

    [Chase],
    [Desplaza un patrón repetitivo de LEDs encendidos
      a lo largo de la tira.],
    [200 ms],

    [Comet],
    [Desplaza un punto luminoso seguido por una cola
      de intensidad decreciente.],
    [60 ms],
  ),
  caption: [
    Efectos luminosos implementados y sus intervalos
    nominales de actualización.
  ],
) <tab:efectos-luminosos>

Los efectos _Static_ y _Blink_ asignan el mismo nivel
de intensidad a todos los LEDs. El efecto _Breath_
utiliza una señal triangular elevada al cuadrado,
obteniendo una variación progresiva de la luminosidad
que aproxima la respuesta perceptual del ojo humano.

En el efecto _Chase_ se enciende uno de cada tres LEDs,
desplazando el patrón mediante la variable de fase.
Por su parte, _Comet_ genera una cabeza luminosa seguida
por tres LEDs con intensidades decrecientes, utilizando
aritmética modular para recorrer la tira de forma circular.

Para todos los efectos se aplica un factor global de
atenuación, definido por la constante `EFECTOS_BRILLO`.
El valor de cada componente de color se calcula mediante:

$ c_"salida" = floor((c_"base" dot L dot B_"max") / 2^16) $

donde $c_"base"$ es la componente RGB seleccionada,
$L$ es el nivel de intensidad determinado por el efecto
y $B_"max"$ es el factor global de brillo.

La función `efectosEncender` activa la iluminación y
el motor, mientras que `efectosApagar` desactiva ambas
salidas. Durante la configuración se utiliza
`efectosPrevisualizar`, que permite observar el color
y el efecto seleccionado sin activar el giro del disco.

Los efectos se encuentran asociados a cada pista mediante
la biblioteca de discos. Su evolución temporal es
independiente de la señal de audio, ya que no se realiza
un análisis espectral ni una detección del ritmo musical.


En el @ap:videos-demostrativos se incluye un video
demostrativo de los cinco efectos luminosos implementados,
donde se puede observar su comportamiento dinámico
sobre el prototipo.






==== Reproductor

Es el servicio que utiliza la máquina de estados para
controlar el audio. Se apoya en el driver `dfplayer`
y mantiene el estado de la reproducción, de modo que
la MEF puede iniciar, detener, pausar y reanudar una
pista sin conocer los comandos ni el protocolo de
comunicación del módulo.

La función `reproductorPausaContinuar` alterna entre
los estados de reproducción y pausa a partir de la
pulsación del botón correspondiente, permitiendo
reanudar la canción desde la posición en la que
fue interrumpida.

El fin de pista se detecta mediante la salida BUSY
del módulo, activa en bajo durante la reproducción.
La función `reproductorFinPista` informa una única
vez la finalización de la pista, evitando que la
MEF procese repetidamente el mismo evento. Esta
detección debe distinguir la finalización de una
pista de una pausa solicitada por el usuario.

Para permitir que BUSY alcance el nivel bajo después
de ordenar la reproducción, la MEF permanece durante
25 ciclos, equivalentes nominalmente a 500 ms, en
el estado _Identificando_ antes de pasar a
_Reproduciendo_.

Además, la función `reproductorCantidadPistas`
permite consultar la cantidad de archivos disponibles
en la carpeta utilizada de la microSD. Esta información
se utiliza en el modo configuración para determinar
el rango de pistas que el usuario puede seleccionar.


==== RFID
Convierte las lecturas del driver `rc522` en información para la máquina de estados: si hay un disco apoyado, si es nuevo y cuál es su UID. La tarea `tareaRFID` se ejecuta cada 200 ms (ver @tab:tareas-firmware) e intenta leer un UID en cada pasada.

Si la lectura es exitosa, el servicio guarda el UID y marca un disco nuevo cuando antes no había ninguno o el UID cambió. Si falla estando un disco presente, recién después de tres fallos seguidos (unos 0,6 s) lo considera retirado, para no reaccionar a una lectura perdida.

La MEF consulta el servicio con tres funciones: `rfidHayDisco`, que indica si hay un disco apoyado; `rfidCambioDisco`, que devuelve verdadero una sola vez por cada disco nuevo; y `rfidObtenerUID`, que entrega el UID para buscar su pista en la biblioteca.



==== Display

Este servicio determina el contenido que se muestra
en la pantalla OLED y gestiona su actualización mediante
la biblioteca U8g2 y el driver `oled`.

La máquina de estados selecciona la pantalla correspondiente
mediante `uiMostrar`, mientras que `uiActualizarTextos`
permite establecer el título y el artista de la canción.
Durante el modo configuración, `uiConfigDatos` recibe
los parámetros seleccionados por el usuario.

Se implementaron nueve pantallas correspondientes al
inicio, espera, reproducción, fin de pista, disco no
registrado, error y las tres interfaces gráficas
utilizadas durante la configuración.

El servicio distingue entre pantallas estáticas y
animadas. Las primeras se actualizan cuando cambia
su contenido, mientras que las segundas se generan
de forma sucesiva para producir una animación.

Para las pantallas de inicio, disco desconocido y error
se utilizan secuencias de imágenes monocromáticas de
32 × 32 píxeles, almacenadas como arreglos constantes
en memoria de programa. Cada secuencia está compuesta
por 14 cuadros de 128 bytes.

En la pantalla de reproducción, la animación del disco
se genera mediante primitivas gráficas de U8g2.
Los círculos representan el disco y su zona central,
mientras que los reflejos se dibujan mediante segmentos
que aproximan arcos de circunferencia.

La posición de cada punto del arco se calcula a partir de:

$ x = x_c + r cos(theta) $

$ y = y_c + r sin(theta) $

donde $(x_c, y_c)$ es el centro del disco, $r$ el radio
del arco y $theta$ su posición angular. La modificación
del ángulo entre cuadros genera la sensación de giro.

La actualización física se realiza mediante
`tareaPantalla`, que transmite una página por cada
ejecución del lazo principal. Una vez completadas todas
las páginas, se inicia un nuevo cuadro si la pantalla
es animada o si su contenido requiere una actualización.

Las pantallas correspondientes a los distintos estados
del sistema se presentan junto con la descripción de
la máquina de estados principal y del modo configuración.

==== Configuración

Este servicio gestiona la selección de los parámetros
asociados a una etiqueta RFID/NFC no registrada,
permitiendo incorporar nuevos discos a la biblioteca
sin modificar ni recompilar el firmware.

La configuración se realiza mediante una estructura
de datos que contiene el número de pista, las tres
componentes RGB y el efecto luminoso seleccionado.
El servicio administra la edición de estos parámetros
mediante el potenciómetro deslizante y los dos pulsadores.

Para establecer el rango de valores disponibles utiliza
el servicio `reproductor`, mientras que el servicio
`volumen` proporciona la lectura filtrada y el escalado
del potenciómetro. Los servicios `botones`, `display`
y `efectos` permiten, respectivamente, navegar entre
las etapas, mostrar los parámetros seleccionados y
previsualizar la iluminación.

Al finalizar, el servicio informa a la máquina de
estados si la configuración fue confirmada o cancelada.
En caso de confirmación, la aplicación obtiene los
parámetros seleccionados y utiliza el servicio
`biblioteca` para almacenar la asociación en la EEPROM.

La secuencia de configuración y sus transiciones
se describen en la @sec:mef-configuracion.



=== Máquina de estados principal (arreglar Diagrama) <sec:mef-principal>

El comportamiento general del sistema se implementó
mediante una máquina de estados finitos (MEF),
representada en la @fig:mef. Su función es coordinar
los servicios del firmware a partir de los eventos
generados por el lector RFID, el reproductor de audio,
los pulsadores y el control de volumen.

La función `cambiarEstado` establece el nuevo estado,
reinicia su contador temporal y ejecuta las acciones
correspondientes al ingreso. Por su parte,
`mefActualizar` evalúa periódicamente las condiciones
de transición.

#figure(
  image("../images/diagrama_mef.svg", width: 90%),
  caption: [
    Máquina de estados principal del reproductor.
  ],
) <fig:mef>

Los estados implementados son:

+ *Inicio:* se inicializa la interfaz gráfica y se
  muestra la pantalla de bienvenida, manteniendo
  desactivados el audio, el motor y la iluminación.
  Transcurridos 100 ciclos de la MEF, equivalentes
  nominalmente a 2 s, se pasa al estado _Espera_.

+ *Espera:* la pantalla invita al usuario a apoyar
  un disco. Al detectar una nueva etiqueta RFID/NFC,
  se consulta su UID en la biblioteca de discos.
  Si se encuentra registrado, se pasa a
  _Identificando_; en caso contrario, a
  _Disco no registrado_.

+ *Identificando:* se envía al DFPlayer el comando
  de reproducción de la pista asociada al disco.
  El sistema permanece en este estado durante
  25 ciclos de la MEF (500 ms nominales), permitiendo
  que el módulo inicie la reproducción y establezca
  el nivel bajo de la señal BUSY.

+ *Reproduciendo:* se muestran el título y el artista
  de la canción, se activa el motor y se ejecuta
  el efecto luminoso asociado. Durante este estado
  se atienden los cambios de volumen y las solicitudes
  de pausa y reanudación mediante el pulsador
  correspondiente. Si el disco se retira, se vuelve
  a _Espera_; si finaliza la reproducción, se pasa
  a _Fin de pista_.

+ *Fin de pista:* se detienen la reproducción,
  el motor y la iluminación, y se informa en pantalla
  que la canción ha finalizado. El retiro del disco
  produce el retorno a _Espera_, mientras que la
  detección de un disco diferente inicia una nueva
  consulta a la biblioteca.

+ *Disco no registrado:* se informa al usuario que
  la etiqueta detectada no posee una asociación
  almacenada. Desde este estado puede retirarse
  el disco, reemplazarse por otro o ingresar al
  modo _Configuración_ mediante el pulsador
  correspondiente.

+ *Configuración:* permite seleccionar la pista,
  el color RGB y el efecto luminoso asociados
  al disco. Si el usuario confirma la configuración,
  se almacenan los datos en la EEPROM y se inicia
  la reproducción cuando corresponde. Si cancela
  la operación, se retorna a _Espera_. Su
  funcionamiento se detalla en la
  @sec:mef-configuracion.

+ *Error:* se informa que ocurrió un error durante
  el almacenamiento de la configuración y se
  desactivan el audio, el motor y la iluminación.
  Luego de 250 ciclos de la MEF, equivalentes
  nominalmente a 5 s, se retorna a _Inicio_.

En la @fig:pantallas-mef se presentan las interfaces
gráficas correspondientes a los principales estados
de funcionamiento del sistema.

#figure(
  {
    set par(justify: false, leading: 0.35em)
    let pantalla(archivo, leyenda) = align(center)[
      #image(archivo, width: 100%, height: 4.6cm, fit: "contain")
      #v(4pt)
      #text(size: 10pt)[#leyenda]
    ]
    grid(
      columns: (1fr,) * 6,
      column-gutter: 8pt,
      row-gutter: 14pt,
      grid.cell(x: 0, y: 0, colspan: 2, pantalla("../images/oled_inicio.png", [(a) Inicio.])),
      grid.cell(x: 2, y: 0, colspan: 2, pantalla("../images/oled_espera.png", [(b) Espera.])),
      grid.cell(x: 4, y: 0, colspan: 2, pantalla("../images/oled_reproduciendo.png", [(c) Reproduciendo.])),
      grid.cell(x: 1, y: 1, colspan: 2, pantalla("../images/oled_fin_pista.png", [(d) Fin de pista.])),
      grid.cell(x: 3, y: 1, colspan: 2, pantalla("../images/oled_no_registrado.png", [(e) Disco no registrado.])),
    )
  },
  kind: image,
  caption: [Interfaces gráficas correspondientes a los principales estados de funcionamiento del sistema.],
) <fig:pantallas-mef>


=== Submáquina de configuración <sec:mef-configuracion>

El modo configuración se implementó mediante una
submáquina de estados que permite asociar una etiqueta
RFID/NFC no registrada con una pista musical, un color
RGB y un efecto luminoso.

Se accede a este modo mediante el pulsador de configuración
cuando la MEF principal se encuentra en el estado
_Disco no registrado_. Al ingresar, se inicializan
los parámetros con la pista 1, las tres componentes
RGB en 255 (color blanco) y el efecto _Static_.

La configuración se divide en cinco etapas consecutivas.
El pulsador de configuración permite avanzar a la etapa
siguiente, mientras que el pulsador de pausa permite
retroceder a la anterior. El potenciómetro deslizante
se utiliza para modificar el parámetro correspondiente
a la etapa activa.

La secuencia de etapas y las condiciones de transición
se presentan en la @fig:mef-configuracion.

#figure(
  image("../images/mef_configuracion.svg", width: 70%),
  placement: none,
  caption: [
    Submáquina de estados del modo configuración.
  ],
) <fig:mef-configuracion>

*Etapas de configuración*

En la @tab:etapas-configuracion se presentan los
parámetros correspondientes a cada etapa y sus
rangos de selección.

#figure(
  table(
    columns: (0.7fr, 1.5fr, 1.5fr, 2.5fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: (center, left, center, left),

    table.header([*Etapa*], [*Parámetro*], [*Rango*], [*Previsualización*]),

    [1/5], [Pista musical], [1 a $N$], [Número de pista en pantalla.],

    [2/5], [Componente R], [0 a 255], [Color RGB en la tira de LEDs.],

    [3/5], [Componente G], [0 a 255], [Color RGB en la tira de LEDs.],

    [4/5], [Componente B], [0 a 255], [Color RGB en la tira de LEDs.],

    [5/5], [Efecto luminoso], [5 efectos], [Ejecución del efecto seleccionado.],
  ),
  kind: table,
  placement: none,
  caption: [
    Etapas y parámetros del modo configuración.
  ],
) <tab:etapas-configuracion>

La cantidad de pistas disponibles ($N$) se obtiene
mediante una consulta al DFPlayer al ingresar al modo
configuración. Si la consulta no devuelve una cantidad
válida, se utiliza un valor predeterminado de cinco
pistas.

Las etapas 2, 3 y 4 corresponden al ajuste individual
de las componentes roja (R), verde (G) y azul (B),
respectivamente. Las tres utilizan la misma interfaz
gráfica, diferenciándose únicamente en el canal
seleccionado.

Durante el ajuste de color se utiliza el efecto
_Static_ para previsualizar la combinación RGB.
En la última etapa se ejecuta el efecto seleccionado.
El motor permanece desactivado durante todo el
proceso de configuración.

*Algoritmo de ajuste mediante el fader*

Dado que el mismo potenciómetro se utiliza para modificar
todos los parámetros, su posición física al ingresar
a una etapa puede no coincidir con el valor previamente
seleccionado.

Para evitar modificaciones involuntarias, al ingresar
a cada etapa se almacena la lectura actual del ADC
como referencia ($x_"ref"$) y se conserva el valor
del parámetro.

La función `leerFader` habilita la modificación del
parámetro únicamente cuando el desplazamiento del
potenciómetro cumple la condición:

$ abs(x - x_"ref") >= 24 $

donde $x$ corresponde a la lectura actual del ADC.

Una vez superado este umbral, el parámetro comienza
a seguir la posición del potenciómetro, utilizando
la función `volumenEscalar` para adaptar la lectura
al rango de valores correspondiente.

Este mecanismo se reinicia cada vez que se avanza
o retrocede entre etapas, evitando cambios involuntarios
en los parámetros durante la navegación.

*Confirmación y almacenamiento*

Al retroceder desde la primera etapa, el servicio
devuelve `CONFIG_CANCELADA` y la MEF principal retorna
al estado _Espera_ sin almacenar los parámetros.

Al avanzar desde la última etapa, el servicio devuelve
`CONFIG_CONFIRMADA`. La MEF principal obtiene los
parámetros mediante `configObtener` y construye un
registro que contiene el UID de la etiqueta, la pista
musical, las componentes RGB y el efecto seleccionado.

Debido a que la interfaz no contempla el ingreso de
texto, los discos registrados mediante este procedimiento
utilizan un nombre de canción genérico, correspondiente
al número de pista, y el nombre de artista
"Desconocido".

El registro se almacena mediante `bibliotecaGuardar`,
permitiendo conservar la asociación después de apagar
el equipo.

Si el almacenamiento es exitoso y el disco permanece
presente y puede ser identificado, se inicia la
reproducción de la pista configurada. En caso contrario,
se retorna al estado _Espera_. Si ocurre un error
durante el almacenamiento, se pasa al estado _Error_.

*Interfaces gráficas del modo configuración*

En la @fig:pantallas-configuracion se presentan las
tres interfaces gráficas utilizadas durante las cinco
etapas de configuración, junto con la interfaz de
reproducción correspondiente a un disco registrado
mediante este procedimiento.

#figure(
  grid(
    columns: (1fr, 1fr),
    column-gutter: 12pt,
    row-gutter: 12pt,

    [
      #image(
        "../images/oled_config_pista.png",
        width: 50%,
        height: 3.3cm,
        fit: "contain",
      )
      #align(center)[(a) Selección de pista.]
    ],

    [
      #image(
        "../images/oled_config_color.png",
        width: 50%,
        height: 3.3cm,
        fit: "contain",
      )
      #align(center)[(b) Ajuste de color RGB.]
    ],

    [
      #image(
        "../images/oled_config_efecto.png",
        width: 50%,
        height: 3.3cm,
        fit: "contain",
      )
      #align(center)[(c) Selección del efecto luminoso.]
    ],

    [
      #image(
        "../images/oled_reproduciendo_generico.png",
        width: 50%,
        height: 3.3cm,
        fit: "contain",
      )
      #align(center)[(d) Reproducción del disco configurado.]
    ],
  ),
  kind: image,
  placement: none,
  caption: [
    Representaciones ilustrativas de las interfaces
    gráficas del modo configuración y de la reproducción
    de un disco registrado mediante este procedimiento.
  ],
) <fig:pantallas-configuracion>


== Software adicional

El sistema funciona de forma autónoma y no requiere
software adicional en una computadora, teléfono móvil
ni servicios web para su funcionamiento.

La única tarea externa necesaria es la preparación
de la tarjeta microSD del DFPlayer, que se realiza
desde una computadora mediante el explorador de archivos.

La tarjeta se formatea en FAT32 y los archivos de audio
se organizan en la carpeta `02`, con nombres que
comienzan con un número de tres cifras (`001.mp3`,
`002.mp3`, etc.), según el mecanismo de direccionamiento
del reproductor @dfrobot_dfplayer.

El modo configuración permite asociar los archivos
almacenados con nuevas etiquetas RFID/NFC directamente
desde el prototipo, sin necesidad de utilizar software
externo ni recompilar el firmware.


== Interfaz con el usuario <sec:interfaz-usuario>

La interacción con el sistema busca reproducir la
experiencia de uso de un tocadiscos convencional.
La acción principal consiste en colocar un disco sobre
el plato, iniciando automáticamente la reproducción
de la canción asociada.

La interfaz está constituida por los siguientes elementos:

- *Entradas:* discos con etiquetas RFID/NFC, potenciómetro
  deslizante, potenciómetro del amplificador y dos
  pulsadores.

- *Salidas:* pantalla OLED, parlantes, plato giratorio
  y tira de LEDs direccionables.

En la @fig:controles-prototipo se presenta la interfaz
física del tocadiscos.

#figure(
  image("../images/tocadiscos-superior.jpg", width: 85%),
  placement: none,
  caption: [
    Vista exterior del prototipo e interfaz física
    con el usuario.
  ],
) <fig:controles-prototipo>

Los pulsadores y el potenciómetro deslizante cumplen
diferentes funciones según el estado del sistema.
En la @tab:controles-usuario se presentan las funciones
asignadas a cada elemento de control.

#figure(
  table(
    columns: (1.3fr, 2fr, 2fr),
    inset: 5pt,
    stroke: 0.5pt,
    align: left + horizon,

    table.header([*Control*], [*Funcionamiento normal*], [*Modo configuración*]),

    [Disco RFID/NFC], [Identificación e inicio de la reproducción.], [Identificación del disco a registrar.],

    [Potenciómetro deslizante], [Ajuste del volumen digital.], [Selección del valor del parámetro activo.],

    [Pulsador de pausa], [Pausa y reanudación de la reproducción.], [Retroceso de etapa o cancelación.],

    [Pulsador de configuración],
    [Ingreso al modo configuración ante un disco
      no registrado.],
    [Avance de etapa o confirmación.],

    [Potenciómetro del amplificador], [Ajuste del volumen de salida.], [Ajuste del volumen de salida.],
  ),
  kind: table,
  placement: none,
  caption: [
    Funciones de los controles físicos según el
    modo de funcionamiento del sistema.
  ],
) <tab:controles-usuario>

La pantalla OLED proporciona información sobre el
estado del sistema, la canción en reproducción y los
parámetros seleccionados durante la configuración.
Las interfaces gráficas implementadas se presentan
en la @fig:pantallas-mef y la @fig:pantallas-configuracion.

El funcionamiento del equipo no requiere conocimientos
sobre programación ni sobre los protocolos de
comunicación utilizados internamente.


Las instrucciones de utilización y preparación del
equipo se detallan en el @ap:manual-usuario. Asimismo,
en el @ap:videos-demostrativos se incluye una
demostración de su funcionamiento.

#pagebreak()
