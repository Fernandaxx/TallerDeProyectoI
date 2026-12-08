#ifndef EFECTOS_H
#define EFECTOS_H

#include "main.h"
#include "drivers/motor.h"
#include "drivers/neopixel.h"

#define EFECTOS_BRILLO      16U //brillo maximo de los efectos (0-255) = 16/256 = 6,25%
#define EFECTOS_CANT        5   // cantidad de efectos

#define BREATH_PASOS        64U     // 64 pasos x 2 ticks x 20 ms = 2,56 s por ciclo
#define COMET_COLA          4U

typedef enum {
    EFECTO_STATIC = 0,   // fijo
    EFECTO_BLINK,        // titila
    EFECTO_BREATH,       // sube y baja el brillo de a poco
    EFECTO_CHASE,        // 1 de cada 3 LEDs prendidos, girando
    EFECTO_COMET,        // cabeza + cola de 4 LEDs, girando
} efecto_t;

void efectosInit(void);
void efectosEncender(efecto_t efecto, uint8_t r, uint8_t g, uint8_t b);
void efectosPrevisualizar(efecto_t efecto, uint8_t r, uint8_t g, uint8_t b);   // solo luces, sin motor
void efectosApagar(void);

void tareaMotor(void);  // cada 2 ms
void tareaEfectos(void);// cada 20 ms

#endif