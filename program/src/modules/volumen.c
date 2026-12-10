#include "modules/volumen.h"

/* Límites reales medidos en el fader (con margen) para asegurar 0 y 30 clavados */
#define ADC_MIN_REAL        15U
#define ADC_MAX_REAL        1000U

/* Cantidad de muestras para promediar (4 x 60 ms = 240 ms de ventana) */
#define N_MUESTRAS          4U

/* Banda muerta en cuentas de ADC (~1 paso de 31 niveles es ~32 cuentas) */
#define HISTERESIS_ADC      16U
#define ADC_FONDO_ESCALA    1023U   // 10 bits

static uint16_t muestras[N_MUESTRAS];
static uint8_t  idxMuestra = 0;
static uint8_t  volumenActual = 20;     // Coincide con mp3Init()
static uint16_t ultimoAdcAplicado = 0;
static bool_t   cambioPendiente = FALSE;
static uint16_t promedioActual = 0;     // ultima posicion filtrada del fader (0-1023)

// Lee el fader invertido: alto <-> bajo
static uint16_t leerFader(void)
{
    uint16_t raw = adcRead(VOLUMEN_ADC_CH);
    if (raw > ADC_FONDO_ESCALA) raw = ADC_FONDO_ESCALA;   // por las dudas
    return ADC_FONDO_ESCALA - raw;
}

static uint8_t adcAVolumen(uint16_t adc)
{
    if (adc <= ADC_MIN_REAL) {
        return 0;
    }
    if (adc >= ADC_MAX_REAL) {
        return VOLUMEN_MAX;
    }
    return (uint8_t)(((uint32_t)(adc - ADC_MIN_REAL) * VOLUMEN_MAX) / (ADC_MAX_REAL - ADC_MIN_REAL));
}

void volumenInit(void)
{
    uint16_t inicial = leerFader();
    promedioActual = inicial;
    uint8_t i;

    for (i = 0; i < N_MUESTRAS; i++) {
        muestras[i] = inicial;
    }

    ultimoAdcAplicado = inicial;
    volumenActual = adcAVolumen(inicial);
    cambioPendiente = TRUE;     // Fuerza sincronizar el volumen inicial con el fader
}

void tareaVolumen(void)
{
    uint32_t suma = 0;
    uint16_t promedio;
    uint16_t diff;
    uint8_t nuevoVol;
    uint8_t i;

    muestras[idxMuestra] = leerFader();
    idxMuestra = (idxMuestra + 1U) % N_MUESTRAS;

    for (i = 0; i < N_MUESTRAS; i++) {
        suma += muestras[i];
    }
    promedio = (uint16_t)(suma / N_MUESTRAS);
    promedioActual = promedio;

    diff = (promedio > ultimoAdcAplicado)
         ? (promedio - ultimoAdcAplicado)
         : (ultimoAdcAplicado - promedio);

    if (diff >= HISTERESIS_ADC) {
        nuevoVol = adcAVolumen(promedio);
        if (nuevoVol != volumenActual) {
            volumenActual = nuevoVol;
            ultimoAdcAplicado = promedio;
            cambioPendiente = TRUE;
        }
    }
}

uint8_t volumenObtener(void)
{
    return volumenActual;
}

uint16_t volumenCrudo(void)
{
    return promedioActual;
}

// Mapea la posicion del fader a 0..cant-1 (mismos limites que adcAVolumen)
uint16_t volumenEscalar(uint16_t cant)
{
    uint32_t adc = promedioActual;

    if (cant < 2U || adc <= ADC_MIN_REAL) return 0;
    if (adc >= ADC_MAX_REAL) return cant - 1U;
    return (uint16_t)(((adc - ADC_MIN_REAL) * cant) / (ADC_MAX_REAL - ADC_MIN_REAL + 1U));
}

bool_t volumenCambio(void)
{
    if (cambioPendiente) {
        cambioPendiente = FALSE;
        return TRUE;
    }
    return FALSE;
}