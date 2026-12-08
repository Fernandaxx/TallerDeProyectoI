#include "drivers/neopixel.h"

/* Tiempos WS2812B en ciclos del contador DWT (se calculan en neopixel_init).
 * Nominales: T0H = 0.40 us, T1H = 0.80 us, periodo de bit = 1.25 us. */
static uint32_t cyc_t0h, cyc_t1h, cyc_bit, cyc_latch;

static volatile uint8_t *neo_reg; // Registro del GPIO

#define NEO_LINEA_ALTA()  (*neo_reg = 0)   // GPIO en 0 -> Q1 cortado -> R10 sube la linea a 5 V
#define NEO_LINEA_BAJA()  (*neo_reg = 1)   // GPIO en 1 -> Q1 conduce -> linea a 0 V

static inline void wait_until(uint32_t t0, uint32_t cycles) {
    while ((DWT->CYCCNT - t0) < cycles) { }
}

void neopixelInit(void) {
    uint32_t mhz;

    gpioConfig(NEO_PIN, GPIO_OUTPUT);

    neo_reg = &LPC_GPIO_PORT->B[NEO_GPIO_PORT][NEO_GPIO_BIT];
    NEO_LINEA_BAJA();

    // Contador de ciclos del Cortex-M4
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;

    mhz       = SystemCoreClock / 1000000UL; // 204 MHz
    cyc_t0h   = (mhz * 400UL)  / 1000UL;
    cyc_t1h   = (mhz * 800UL)  / 1000UL;
    cyc_bit   = (mhz * 1250UL) / 1000UL;
    cyc_latch = mhz * 60UL; // 60 us
    
    neopixelMostrar(0,0,0);
}

static inline void send_bit(uint8_t one) {
    uint32_t t0 = DWT->CYCCNT;

    NEO_LINEA_ALTA();
    wait_until(t0, one ? cyc_t1h : cyc_t0h);
    NEO_LINEA_BAJA();
    wait_until(t0, cyc_bit);
}

static void send_byte(uint8_t byte) {
    int8_t i;
    for (i = 7; i >= 0; i--) {
        send_bit((byte >> i) & 0x01);
    }
}

static void send_color(uint8_t r, uint8_t g, uint8_t b) {
    send_byte(g);
    send_byte(r);
    send_byte(b);
}

void neopixelMostrar(uint8_t r, uint8_t g, uint8_t b) {
    uint32_t t0;
    uint16_t i;

    __disable_irq();
    for (i = 0; i < CANT_NEOPIXEL; i++) {
        send_color(r, g, b);
    }
    NEO_LINEA_BAJA();
    __enable_irq();

    t0 = DWT->CYCCNT;
    wait_until(t0, cyc_latch); // latch > 50 us
}

void neopixelMostrarArreglo(const neoColor_t *px) {
    uint32_t t0;
    uint16_t i;

    __disable_irq();
    for (i = 0; i < CANT_NEOPIXEL; i++) {
        send_color(px[i].r, px[i].g, px[i].b);
    }
    NEO_LINEA_BAJA();
    __enable_irq();

    t0 = DWT->CYCCNT;
    wait_until(t0, cyc_latch);
}