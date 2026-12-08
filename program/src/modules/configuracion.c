#include "modules/configuracion.h"

#define PISTAS_POR_DEFECTO  5U     // si el DFPlayer no contesta la consulta
#define UMBRAL_FADER        24U    // cuentas de ADC que hay que mover el fader para "tomar" el valor

typedef enum {
    ETAPA_PISTA = 0,
    ETAPA_R,
    ETAPA_G,
    ETAPA_B,
    ETAPA_EFECTO
} etapa_t;

// Mismo orden que efecto_t
static const char *const nombresEfecto[EFECTOS_CANT] = { "Static", "Blink", "Breath", "Chase", "Comet" };

static config_t  cfg;
static etapa_t   etapa;
static uint8_t   totalPistas;
static uint16_t  adcRef;       // posicion del fader al entrar a la etapa
static bool_t    armado;       // TRUE cuando el fader ya se movio y manda sobre el valor

/* ------------------------------- Auxiliares ------------------------------- */

static void refrescarUI(void)
{
    uiCfg_t d;

    d.etapa        = (uint8_t)etapa + 1U;
    d.pista        = cfg.pista;
    d.totalPistas  = totalPistas;
    d.r            = cfg.r;
    d.g            = cfg.g;
    d.b            = cfg.b;
    d.campo        = (etapa == ETAPA_R) ? 0 : (etapa == ETAPA_G) ? 1 : 2;
    d.nombreEfecto = nombresEfecto[cfg.efecto];
    uiConfigDatos(&d);
}

// Preview en los neopixel (sin motor)
static void refrescarLuces(void)
{
    switch (etapa) {
    case ETAPA_R:
    case ETAPA_G:
    case ETAPA_B:
        efectosPrevisualizar(EFECTO_STATIC, cfg.r, cfg.g, cfg.b);
        break;
    case ETAPA_EFECTO:
        efectosPrevisualizar((efecto_t)cfg.efecto, cfg.r, cfg.g, cfg.b);
        break;
    default:
        efectosApagar();
        break;
    }
}

static void entrarEtapa(etapa_t e)
{
    etapa  = e;
    adcRef = volumenCrudo();
    armado = FALSE;

    switch (etapa) {
    case ETAPA_PISTA:  uiMostrar(UI_CONFIG_PISTA);  break;
    case ETAPA_EFECTO: uiMostrar(UI_CONFIG_EFECTO); break;
    default:           uiMostrar(UI_CONFIG_COLOR);  break;
    }
    refrescarUI();
    refrescarLuces();
}

/* Lee el fader como un valor 0..cant-1. Devuelve TRUE si *valor cambio.
 * Al entrar a una etapa el valor conserva lo que tenia: recien cuando se mueve
 * el fader UMBRAL_FADER cuentas pasa a seguirlo (evita saltos al cambiar de etapa). */
static bool_t leerFader(uint8_t *valor, uint16_t cant)
{
    uint16_t adc = volumenCrudo();
    uint16_t nuevo;

    if (!armado) {
        uint16_t dif = (adc > adcRef) ? (adc - adcRef) : (adcRef - adc);
        if (dif < UMBRAL_FADER) return FALSE;
        armado = TRUE;
    }

    nuevo = volumenEscalar(cant);
    if (nuevo == *valor) return FALSE;

    *valor = (uint8_t)nuevo;
    return TRUE;
}

/* ------------------------------- API ------------------------------- */

void configIniciar(const config_t *inicial)
{
    cfg = *inicial;

    totalPistas = reproductorCantidadPistas();
    if (totalPistas == 0) totalPistas = PISTAS_POR_DEFECTO;

    if (cfg.pista < 1 || cfg.pista > totalPistas) cfg.pista = 1;
    if (cfg.efecto >= EFECTOS_CANT) cfg.efecto = EFECTO_STATIC;

    // Descarta pulsaciones viejas para que no cancelen/avancen al entrar
    botonSePulso(BOTON_PAUSA);
    botonSePulso(BOTON_CONFIG);

    entrarEtapa(ETAPA_PISTA);
}

configResultado_t configActualizar(void)
{
    if (botonSePulso(BOTON_PAUSA)) {                 // atras
        if (etapa == ETAPA_PISTA) return CONFIG_CANCELADA;
        entrarEtapa((etapa_t)(etapa - 1));
        return CONFIG_EN_CURSO;
    }

    if (botonSePulso(BOTON_CONFIG)) {                // adelante
        if (etapa == ETAPA_EFECTO) return CONFIG_CONFIRMADA;
        entrarEtapa((etapa_t)(etapa + 1));
        return CONFIG_EN_CURSO;
    }

    switch (etapa) {
    case ETAPA_PISTA: {
        uint8_t v = cfg.pista - 1U;
        if (leerFader(&v, totalPistas)) {
            cfg.pista = v + 1U;
            refrescarUI();
        }
        break;
    }
    case ETAPA_R:
    case ETAPA_G:
    case ETAPA_B: {
        uint8_t *canal = (etapa == ETAPA_R) ? &cfg.r : (etapa == ETAPA_G) ? &cfg.g : &cfg.b;
        if (leerFader(canal, 256U)) {
            refrescarUI();
            refrescarLuces();
        }
        break;
    }
    case ETAPA_EFECTO:
        if (leerFader(&cfg.efecto, EFECTOS_CANT)) {
            refrescarUI();
            refrescarLuces();
        }
        break;
    }

    return CONFIG_EN_CURSO;
}

const config_t *configObtener(void)
{
    return &cfg;
}