#ifndef BIBLIOTECA_H
#define BIBLIOTECA_H

#include "main.h"
#include "drivers/eeprom.h"
#include "modules/efectos.h"

void    bibliotecaInit(void);                                   // carga inicial si la EEPROM está vacía
int16_t bibliotecaBuscar(const uint8_t *uid, uint8_t size, tag_t *disco);
bool_t bibliotecaGuardar(const tag_t *disco);

#endif