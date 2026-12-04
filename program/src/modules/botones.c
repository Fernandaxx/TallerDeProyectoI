#include "modules/botones.h"

#define LECTURAS_ESTABLES  2   // 2 x 20 ms = 40 ms de antirrebote

static const gpioMap_t pines[2] = { GPIO4, GPIO6 };

static bool_t  valorActual[2];  // estado filtrado (TRUE = presionado)
static uint8_t cuenta[2];       // lecturas seguidas distintas al estado valorActual
static bool_t  flag[2];         // pulsación pendiente de consumir

void botonesInit(void)
{
    for (uint8_t i = 0; i < 2; i++) {
        gpioConfig(pines[i], GPIO_INPUT_PULLUP);
        valorActual[i] = FALSE;
        cuenta[i]  = 0;
        flag[i]  = FALSE;
    }
}

void botonesActualizar(void)
{
    for (uint8_t i = 0; i < 2; i++) {
        bool_t lectura = !gpioRead(pines[i]);   // pull-up: apretado = 0

        if (lectura == valorActual[i]) {
            cuenta[i] = 0;
        } else if (++cuenta[i] >= LECTURAS_ESTABLES) {
            valorActual[i] = lectura;
            cuenta[i]  = 0;
            if (valorActual[i]) {
                flag[i] = TRUE;               // flanco de bajada confirmado
            }
        }
    }
}

bool_t botonSePulso(boton_t b)
{
    bool_t r = flag[b];
    flag[b] = FALSE;                          // se consume al leerlo
    return r;
}

/*
bool_t botonEstaPresionado(boton_t b)
{
    return valorActual[b];
}*/