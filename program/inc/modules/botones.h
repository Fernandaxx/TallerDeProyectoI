#ifndef BOTONES_H
#define BOTONES_H

#include "sapi.h"

typedef enum {
    BOTON_PAUSA,   // GPIO4
    BOTON_CONFIG,  // GPIO6
} boton_t;

void   botonesInit(void);
void   botonesActualizar(void);              // llamar cada 20 ms
bool_t botonSePulso(boton_t b);              // true UNA vez por pulsación
//bool_t botonEstaPresionado(boton_t b);       // estado estable actual

#endif