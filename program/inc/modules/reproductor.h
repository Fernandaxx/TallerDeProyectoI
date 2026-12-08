#ifndef REPRODUCTOR_H
#define REPRODUCTOR_H

#include "drivers/dfplayer.h"

#define BUSY_PIN        GPIO1

void reproductorInit(void);
uint8_t reproductorCantidadPistas(void);
void reproductorPista(uint8_t pista);
void reproductorVolumen(uint8_t volumen);
//void reproductorSiguiente(void);
//void reproductorAnterior(void);
void reproductorPausaContinuar(void);
void   reproductorDetener(void);
bool_t reproductorFinPista(void);   // TRUE una sola vez al terminar la pista

#endif
