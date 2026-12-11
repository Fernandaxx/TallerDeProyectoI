#include "mef.h"
#include "modules/display.h"
#include "modules/reproductor.h"
#include "modules/efectos.h"
#include "modules/biblioteca.h"
#include "modules/rfid.h"
#include "modules/botones.h"
#include "modules/volumen.h"

#define MS_A_TICKS(ms) ((ms) / MEF_TICK_MS)

state_t state;
static uint16_t ticksEnEstado;

static tag_t tagActual;

static bool_t identificarDisco(void)
{
    rfidUid_t uid;
    rfidObtenerUID(&uid);
    return bibliotecaBuscar(uid.bytes, uid.size, &tagActual) >= 0;
}

static bool_t guardarConfiguracion(void)
{
    const config_t *c = configObtener();
    rfidUid_t uid;
    tag_t nuevo;

    rfidObtenerUID(&uid);
    if (uid.size > UID_LEN)
        return FALSE;

    memset(&nuevo, 0, sizeof(nuevo));
    memcpy(nuevo.uid, uid.bytes, uid.size); // UID de 4 bytes queda relleno con ceros
    nuevo.pista = c->pista;
    nuevo.r = c->r;
    nuevo.g = c->g;
    nuevo.b = c->b;
    nuevo.efecto = c->efecto;
    snprintf(nuevo.cancion, CANCION_LEN, "Pista %d", c->pista);
    strncpy(nuevo.artista, "Desconocido", ARTISTA_LEN - 1);

    return bibliotecaGuardar(&nuevo);
}

int mefEstado(void)
{
    return (int)state;
}

void mefInit(void)
{
    cambiarEstado(MEF_INICIO);
}

void cambiarEstado(state_t estado)
{
    state = estado;
    ticksEnEstado = 0;

    switch (estado)
    {

    case MEF_INICIO:
        displayInit();
        uiMostrar(UI_INICIO);

        reproductorDetener();
        efectosApagar();
        break;

    case MEF_ESPERA:
        uiMostrar(UI_ESPERA);
        reproductorDetener();
        efectosApagar();
        break;

    case MEF_IDENTIFICANDO:
        botonSePulso(BOTON_PAUSA);          // descarta pulsaciones viejas
        reproductorPista(tagActual.pista);
        efectosApagar();
        break;

    case MEF_PAUSA:
        reproductorPausaContinuar();        // pausa
        efectosApagar();                    // frena motor y luces
        uiMostrar(UI_PAUSA);
        break;

    case MEF_REPRODUCIENDO:
        uiActualizarTextos(tagActual.artista, tagActual.cancion);
        uiMostrar(UI_REPRODUCIENDO);
        efectosEncender((efecto_t)tagActual.efecto, tagActual.r, tagActual.g, tagActual.b);
        break;

    case MEF_FIN_PISTA:
        uiMostrar(UI_FIN_PISTA);
        reproductorDetener();
        efectosApagar();
        break;

    case MEF_NO_REGISTRADO:
        uiMostrar(UI_NO_REGISTRADO);
        reproductorDetener();
        efectosApagar();
        break;

    case MEF_CONFIGURACION:
        reproductorDetener();
        efectosApagar();
        {
            static const config_t porDefecto = {.pista = 1, .r = 255, .g = 255, .b = 255, .efecto = EFECTO_STATIC};
            configIniciar(&porDefecto);
        }
        break;

    case MEF_ERROR:
        uiMostrar(UI_ERROR);
        reproductorDetener();
        efectosApagar();
        break;
    }
}

void mefActualizar(void)
{
    if (ticksEnEstado < 0xFFFF)
    {
        ticksEnEstado++;
    }

    switch (state)
    {
    case MEF_INICIO:
        if (ticksEnEstado >= 100)
            cambiarEstado(MEF_ESPERA);
        break;

    case MEF_ESPERA:
        if (rfidCambioDisco())
            cambiarEstado(identificarDisco() ? MEF_IDENTIFICANDO : MEF_NO_REGISTRADO);
        break;

    case MEF_IDENTIFICANDO:
        if (ticksEnEstado >= 25)    // da 50ms para que el reproductor ponga BUSY en bajo
            cambiarEstado(MEF_REPRODUCIENDO); 
        break;

    case MEF_REPRODUCIENDO:
        if (volumenCambio())
            reproductorVolumen(volumenObtener());
        if (!rfidHayDisco())
            cambiarEstado(MEF_ESPERA);
        else if (rfidCambioDisco())
            cambiarEstado(identificarDisco() ? MEF_IDENTIFICANDO : MEF_NO_REGISTRADO);
        else if (botonSePulso(BOTON_PAUSA))
            cambiarEstado(MEF_PAUSA);
        else if (ticksEnEstado >= 25 && reproductorFinPista())   // gracia tras reanudar
            cambiarEstado(MEF_FIN_PISTA);
        break;

    case MEF_PAUSA:
        if (volumenCambio())
            reproductorVolumen(volumenObtener());
        if (!rfidHayDisco())
            cambiarEstado(MEF_ESPERA);
        else if (rfidCambioDisco())
            cambiarEstado(identificarDisco() ? MEF_IDENTIFICANDO : MEF_NO_REGISTRADO);
        else if (botonSePulso(BOTON_PAUSA)) {
            reproductorPausaContinuar();    // reanuda
            cambiarEstado(MEF_REPRODUCIENDO);
        }
        break;

    case MEF_FIN_PISTA:
        if (!rfidHayDisco())
            cambiarEstado(MEF_ESPERA);
        else if (rfidCambioDisco())
            cambiarEstado(identificarDisco() ? MEF_IDENTIFICANDO : MEF_NO_REGISTRADO);
        break;

    case MEF_NO_REGISTRADO:
        if (!rfidHayDisco())
            cambiarEstado(MEF_ESPERA);
        else if (rfidCambioDisco())
            cambiarEstado(identificarDisco() ? MEF_IDENTIFICANDO : MEF_NO_REGISTRADO);
        else if (botonSePulso(BOTON_CONFIG))
            cambiarEstado(MEF_CONFIGURACION);
        break;

    case MEF_CONFIGURACION:
        switch (configActualizar())
        {
        case CONFIG_CANCELADA:
            cambiarEstado(MEF_NO_REGISTRADO);
            break;
        case CONFIG_CONFIRMADA:
            if (!guardarConfiguracion()) cambiarEstado(MEF_ERROR);
            else cambiarEstado((rfidHayDisco() && identificarDisco()) ? MEF_IDENTIFICANDO : MEF_ESPERA);
            break;
        }
        break;

    case MEF_ERROR:
        if (ticksEnEstado >= 250)
            cambiarEstado(MEF_INICIO);
        break;
    }
}