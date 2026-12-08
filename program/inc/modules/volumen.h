#ifndef VOLUMEN_H_
#define VOLUMEN_H_

#include "main.h"

#define VOLUMEN_ADC_CH      CH1     // Pin P1-13 (ADC_VOL)
#define VOLUMEN_MAX         30      // Escala 0..30 del DFPlayer Mini

void    volumenInit(void);
void    tareaVolumen(void);
uint8_t volumenObtener(void);
uint16_t volumenCrudo(void);
uint16_t volumenEscalar(uint16_t cant);
bool_t  volumenCambio(void);        // Devuelve TRUE una vez cuando cambia el nivel

#endif /* VOLUMEN_H_ */