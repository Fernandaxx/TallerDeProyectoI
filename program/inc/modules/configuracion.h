#ifndef CONFIGURACION_H
#define CONFIGURACION_H

#include "main.h"
#include "modules/display.h"
#include "modules/efectos.h"
#include "modules/reproductor.h"
#include "modules/botones.h"
#include "modules/volumen.h"

/* Lo que se elige en el modo configuracion */
typedef struct {
    uint8_t pista;      // 1..cantidad de pistas del DFPlayer
    uint8_t r, g, b;
    uint8_t efecto;     // valor de efecto_t
} config_t;

typedef enum {
    CONFIG_EN_CURSO,
    CONFIG_CANCELADA,   // "atras" en la primera etapa: no se guarda nada
    CONFIG_CONFIRMADA   // "adelante" en la ultima etapa: hay que guardar
} configResultado_t;

void configIniciar(const config_t *inicial);
configResultado_t configActualizar(void);       // llamar cada 20 ms desde la MEF
const config_t *configObtener(void);

#endif