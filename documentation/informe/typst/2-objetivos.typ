= Objetivos <sec:objetivos>

El objetivo general del proyecto es desarrollar un prototipo funcional de reproductor de música que, al leer etiquetas RFID/NFC, reproduzca pistas almacenadas localmente y haga girar el disco a modo de tocadiscos, todo controlado por la placa EDU-CIAA-NXP. Como funciones secundarias, incorpora un modo de asignación de canciones con almacenamiento persistente y secuencias de luces con LEDs NeoPixel.

== Objetivos primarios
#list(
  [Identificar cada disco mediante una etiqueta RFID/NFC.],
  [Asociar cada disco con una canción.],
  [Reproducir archivos de audio almacenados localmente.],
  [Ajustar el volumen con un control físico.],
  [Mostrar en una pantalla el estado del sistema y de la reproducción.],
  [Hacer girar el disco durante la reproducción, simulando un tocadiscos.],
  [Integrar los módulos y periféricos bajo el control de la EDU-CIAA-NXP.],
  [Diseñar una placa de conexión para los componentes del sistema.],
)

== Objetivos secundarios
#list(
  [Incorporar LEDs NeoPixel con secuencias preprogramadas según la canción.],
  [Incorporar un modo de configuración que asocie una etiqueta a una canción sin modificar el código, guardando la asociación en una EEPROM externa para que persista tras un reinicio.],
  [Incorporar un pulsador para pausar y reanudar la reproducción.],
)

== Descripción técnico-conceptual

El sistema se organiza en torno a la placa EDU-CIAA-NXP @ciaa_esquematico, @pernia_pinout, que coordina todos los módulos. El lector RFID/NFC MFRC522 @nxp_mfrc522 se comunica por SPI, la pantalla OLED @allvision_oled, @sinowealth_sh1106 por I2C y el reproductor DFPlayer Mini @dfrobot_dfplayer por UART. El DFPlayer Mini procesa el audio; la EDU-CIAA se ocupa del resto. La @fig-bloques muestra el diagrama en bloques del sistema.

Cuando el usuario apoya un disco, el lector obtiene el identificador de su etiqueta y la EDU-CIAA busca la canción asociada. Luego le ordena al DFPlayer Mini que reproduzca el archivo guardado en la tarjeta microSD. El audio pasa por el amplificador PAM8403 @diodes_pam8403 y llega a los parlantes. Mientras tanto, la pantalla muestra el estado de la reproducción y el motor paso a paso 28BYJ-48 @kiatronics_28byj48, con su controlador ULN2003 @st_uln2003, hace girar el disco. El volumen se regula con un potenciómetro deslizante leído por el conversor analógico-digital de la EDU-CIAA.

Para los objetivos secundarios se agrega una EEPROM externa 24LC256 @microchip_24lc256, que comparte el bus I2C con la pantalla. También se suma una tira de LEDs NeoPixel (WS2812B) @worldsemi_ws2812b, conectada a un pin GPIO, para generar las secuencias de luces.

#figure(
  image("../images/DiagramaBloquesAct.png", width: 95%),
  caption: [Diagrama en bloques del sistema.],
  kind: image,
) <fig-bloques>

=== Alimentación del sistema

Todo el sistema se alimenta desde una única fuente de 5 V, que alimenta el reproductor, el amplificador, el motor, la tira de LEDs y la propia EDU-CIAA-NXP. Los módulos de 3,3 V (lector RFID, pantalla y EEPROM) toman la tensión del regulador de la placa a través de sus conectores de expansión @ciaa_esquematico, @pernia_pinout. Los módulos de mayor consumo no se conectan a los pines de la EDU-CIAA, porque sus fusibles limitan la corriente a 300 mA. Todos los módulos comparten la misma masa (GND).

La @fig-bloques2 muestra el esquema general de alimentación, cuyo diseño se detalla en la @sec:alimentacion.

#figure(
  image("../images/EsquemaAlimentacion.png", width: 95%),
  caption: [Esquema general de alimentación del sistema.],
  kind: image,
) <fig-bloques2>