#include "modules/efectos.h"

static volatile uint8_t  motorOn = 0;      // lo comparten motor (ISR) y luces
static uint8_t           lucesOn = 0; 
static volatile uint16_t periodoMotor = 2;
static volatile uint16_t contadorMotor = 0;

static neoColor_t px[CANT_NEOPIXEL];            // buffer de pixeles

static uint8_t  R, G, B;            // color elegido (sin atenuar)
static uint16_t fase = 0;           // avanza una vez por paso de efecto
static uint8_t  cuentaTick = 0;     // ticks de 20 ms desde el ultimo paso
static uint8_t  efectoActual = EFECTO_STATIC;

/* --------------------------- Auxiliares --------------------------- */

// Color base atenuado: nivel 0-255 (forma del efecto) x EFECTOS_BRILLO (tope global)
static neoColor_t colorNivel(uint8_t nivel)
{
    neoColor_t c;
    c.r = (uint8_t)(((uint32_t)R * nivel * EFECTOS_BRILLO) >> 16);
    c.g = (uint8_t)(((uint32_t)G * nivel * EFECTOS_BRILLO) >> 16);
    c.b = (uint8_t)(((uint32_t)B * nivel * EFECTOS_BRILLO) >> 16);
    return c;
}

static void llenar(neoColor_t c)
{
    for (uint16_t i = 0; i < CANT_NEOPIXEL; i++) px[i] = c;
}

/* --------------------------- Efectos --------------------------- */
/* Cada funcion arma un cuadro en px[] segun "fase". No muestra ni espera nada. */

static void fxStatic(void)
{
    llenar(colorNivel(255));
}

static void fxBlink(void)
{
    llenar(colorNivel((fase & 1U) ? 0 : 255));
}

static void fxBreath(void)
{
    // Triangular 0..31..0, elevada al cuadrado para aproximar la respuesta del ojo
    uint16_t t = (fase < BREATH_PASOS / 2) ? fase : (BREATH_PASOS - 1U - fase);
    uint8_t nivel = (uint8_t)((t * t * 255U) / ((BREATH_PASOS / 2 - 1U) * (BREATH_PASOS / 2 - 1U)));
    llenar(colorNivel(nivel));
}

static void fxChase(void)
{
    neoColor_t on  = colorNivel(255);
    neoColor_t off = colorNivel(0);

    for (uint16_t i = 0; i < CANT_NEOPIXEL; i++) {
        px[i] = ((i % 3U) == fase) ? on : off;
    }
}

static void fxComet(void)
{
    static const uint8_t niveles[COMET_COLA] = { 255, 110, 45, 12 };   // cabeza -> cola

    llenar(colorNivel(0));
    for (uint8_t k = 0; k < COMET_COLA; k++) {
        uint16_t idx = (fase + CANT_NEOPIXEL - k) % CANT_NEOPIXEL;
        px[idx] = colorNivel(niveles[k]);
    }
}

/* --------------------------- Tabla de efectos --------------------------- */

typedef struct {
    void     (*cuadro)(void);
    uint8_t  ticksPorPaso;      // en ticks de 20 ms; 0 = se dibuja una sola vez
    uint16_t pasosCiclo;        // cuantos valores toma "fase" antes de volver a 0
} efectoDef_t;

static const efectoDef_t tabla[EFECTOS_CANT] = {
    [EFECTO_STATIC] = { fxStatic,  0,  1            },
    [EFECTO_BLINK]  = { fxBlink,  25,  2            },   // 500 ms
    [EFECTO_BREATH] = { fxBreath,  2,  BREATH_PASOS },   // 40 ms
    [EFECTO_CHASE]  = { fxChase,  10,  3            },   // 200 ms
    [EFECTO_COMET]  = { fxComet,   3,  CANT_NEOPIXEL},   // 60 ms
};

/* -------------------------- Funciones públicas -------------------------- */
void efectosInit(void)
{
    motorInit();
    neopixelInit();
}

static void encenderLuces(efecto_t efecto, uint8_t r, uint8_t g, uint8_t b)
{
    if (efecto >= EFECTOS_CANT) efecto = EFECTO_STATIC;

    efectoActual = efecto;
    R = r;
    G = g;
    B = b;
    fase = 0;
    cuentaTick = 0;

    tabla[efectoActual].cuadro();           // primer cuadro inmediato
    neopixelMostrarArreglo(px);
    fase = 1U % tabla[efectoActual].pasosCiclo;

    lucesOn = 1;
}

void efectosEncender(efecto_t efecto, uint8_t r, uint8_t g, uint8_t b)
{
    encenderLuces(efecto, r, g, b);
    motorEncender(MOTOR_CW);
    motorOn = 1;
}

void efectosPrevisualizar(efecto_t efecto, uint8_t r, uint8_t g, uint8_t b)
{
    encenderLuces(efecto, r, g, b);
}

void efectosApagar(void)
{
    motorOn = 0;
    lucesOn = 0;
    motorApagar();
    neopixelMostrar(0, 0, 0);
}

void tareaMotor(void)
{
    if (!motorOn) return;
    if (++contadorMotor >= periodoMotor) {
        contadorMotor = 0;
        motorPaso();
    }
}

void tareaEfectos(void)
{
    const efectoDef_t *e = &tabla[efectoActual];

    if (!lucesOn || e->ticksPorPaso == 0) return;
    if (++cuentaTick < e->ticksPorPaso) return;
    cuentaTick = 0;

    e->cuadro();
    neopixelMostrarArreglo(px);
    fase = (fase + 1U) % e->pasosCiclo;
}