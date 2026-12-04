#ifndef BIBLIOTECA_H
#define BIBLIOTECA_H

#include "main.h"
#include "drivers/eeprom.h"

void    bibliotecaInit(void);                                   // carga inicial si la EEPROM está vacía
int16_t bibliotecaBuscar(const uint8_t *uid, uint8_t size, tag_t *disco);

#endif