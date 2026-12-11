= Análisis de requerimientos

== Requerimientos funcionales de hardware

=== Primarios

+ El sistema debe utilizar la placa EDU-CIAA-NXP como unidad central de control.
+ Debe incorporar un lector MFRC522 para identificar etiquetas RFID/NFC mediante comunicación SPI.
+ Debe incorporar un módulo DFPlayer Mini para reproducir archivos de audio almacenados en una tarjeta microSD y comunicarse con la EDU-CIAA mediante UART.
+ Debe incorporar un amplificador PAM8403 y dos parlantes compatibles para la reproducción del audio.
+ Debe incorporar una pantalla OLED comunicada mediante I²C para mostrar información del sistema.
+ Debe incorporar un potenciómetro deslizante, leído por el conversor analógico-digital de la EDU-CIAA-NXP, para el control de volumen.
+ El sistema debe contar con una alimentación de 5 V y disponer de los niveles de tensión necesarios para los módulos que trabajen a 3,3 V, manteniendo una masa común.
+ Los módulos externos deben integrarse mediante una placa tipo poncho (PCB) compatible con los conectores de expansión de la EDU-CIAA-NXP.
+ Debe incorporar un motor paso a paso 28BYJ-48 con controlador ULN2003 para hacer girar el disco durante la reproducción.

=== Secundarios
#[
#set enum(numbering: "10.")
+ Podrá incorporarse una tira o arreglo de LEDs RGB direccionables tipo NeoPixel (WS2812B), controlados por la EDU-CIAA-NXP, para mostrar efectos preprogramados según la canción en reproducción.
+ Podrá incorporarse una memoria EEPROM externa comunicada mediante I²C para almacenar las asociaciones entre etiquetas y canciones.
+ La placa de conexión deberá prever las conexiones necesarias para incorporar los módulos secundarios sin requerir un rediseño completo.
]

== Requerimientos funcionales de software

=== Primarios
+ El sistema debe detectar una etiqueta RFID/NFC y obtener su identificador único.
+ Cada identificador registrado debe estar asociado a una canción almacenada en la tarjeta microSD.
+ Al detectar una etiqueta registrada, el sistema debe iniciar la reproducción del contenido asociado.
+ El sistema debe mostrar en la pantalla OLED el estado del sistema y la información de la pista en reproducción.
+ Ante una etiqueta no registrada, el sistema no debe iniciar ninguna reproducción y debe informar dicha condición al usuario.
+ El sistema debe gestionar de forma no bloqueante la lectura del RFID y la actualización de la pantalla.
+ El sistema debe leer la posición del control de volumen y ajustar en consecuencia el volumen del reproductor.
+ El sistema debe controlar el giro del motor de manera coordinada con la reproducción de audio.

=== Secundarios
#[
#set enum(numbering: "10.")
+ El sistema podrá controlar secuencias luminosas preprogramadas en los LEDs NeoPixel en función de la canción en reproducción.
+ Podrá incorporarse un modo de configuración que permita asociar una etiqueta RFID/NFC a una canción sin modificar el código del programa.
+ Las asociaciones realizadas podrán almacenarse en una memoria EEPROM para conservarse después de apagar o reiniciar el sistema.
+ Podrán incorporarse controles físicos para funciones básicas como pausa, cambio de pista o ajuste de volumen.
]

== Requerimientos no funcionales
+ El desarrollo deberá realizarse utilizando la plataforma EDU-CIAA-NXP.
+ El hardware debe diseñarse de forma modular, permitiendo probar los distintos módulos de manera individual antes de realizar la integración completa.
+ La placa tipo poncho no deberá superar las dimensiones generales de la EDU-CIAA-NXP.
+ La alimentación deberá respetar las tensiones de funcionamiento de cada módulo y mantener una masa común entre todos los componentes.
+ Las funciones principales del sistema deberán ser ensayadas y validadas tanto de manera individual como durante la integración final.
+ Los diseños de hardware y software, las modificaciones realizadas y los resultados de los ensayos deberán quedar documentados en los informes del proyecto.
+ El desarrollo deberá ajustarse a las fechas establecidas en el cronograma de la cátedra.
