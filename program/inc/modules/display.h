#ifndef _DISPLAY_H_
#define _DISPLAY_H_

#include "main.h"
#include "drivers/oled.h"
#include "u8g2.h"

#define DISPLAY_WIDTH 128
#define DISPLAY_HEIGHT 64

#ifndef DISC_CX
#define DISC_CX      100
#endif
#ifndef DISC_CY
#define DISC_CY      38
#endif
#ifndef DEG2RAD
#define DEG2RAD      0.01745329252f
#endif
 
#define UI_TEXTO_MAX   28
#define UI_CONFIG_ETAPAS  5
#define ANGLE_STEP     10
#define ANIMATION_FRAMES  14
 
typedef enum {
    UI_INICIO = 0,
    UI_ESPERA,
    UI_REPRODUCIENDO,
    UI_PAUSA,
    UI_FIN_PISTA,
    UI_NO_REGISTRADO,
    UI_CONFIG_PISTA,
    UI_CONFIG_COLOR,
    UI_CONFIG_EFECTO,
    UI_ERROR
} uiPantalla_t;

typedef struct {
    uint8_t     etapa;
    uint8_t     pista, totalPistas;
    uint8_t     r, g, b;
    uint8_t     campo; // 0 = R, 1 = G, 2 = B
    const char *nombreEfecto;
} uiCfg_t;
 
void displayInit(void);
void uiMostrar(uiPantalla_t p);
void uiActualizarTextos(const char *artista , const char *cancion);
void uiConfigDatos(const uiCfg_t *datos);
void tareaPantalla(void);
 
#endif
