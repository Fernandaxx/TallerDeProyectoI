// Bloques de código
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": codly-languages
// Diagramas de estados o bloques
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
// Listas o cuestionarios
#import "@preview/lilaq:0.5.0" as lq
// Notación matemática
#import "@preview/physica:0.9.6": *
#import "@preview/zero:0.5.0"


// ==========================================
// CONFIGURACIÓN
// ==========================================
// Configuración del texto y títulos
#set text(lang: "es", size: 12pt)
#set par(
  justify: true,
  first-line-indent: 0pt, // sangría de primera línea
)
#set heading(numbering: "1.1.1.1.")
#show heading: set text(size: 14pt)

// Leyenda arriba para tablas
#show figure.where(kind: image): set figure(supplement: [Fig.])
#show figure.where(kind: table): set figure(supplement: [Tabla])
#show figure.where(kind: table): set figure.caption(position: top)

// Enlaces de colores y referencias
#show cite: set text(blue)
#show link: set text(blue)
#show ref: set text(blue)

// Configuración de codly y zero
#show: codly-init.with()
#codly(languages: codly-languages, display-name: false, display-icon: false)
#import zero: num, zi
#zero.set-num(decimal-separator: ",")
#zero.set-group(size: 3, separator: ".", threshold: (integer: 5, fractional: calc.inf))
#zero.set-unit(fraction: "inline")

// Ordenar bibliografía
#for clave in (
  <ciaa_esquematico>, // [1]
  <pernia_pinout>, // [2]
  <nxp_lpc43xx>, // [3]
  <nxp_mfrc522>, // [4]
  <dfrobot_dfplayer>, // [5]
  <allvision_oled>, // [6]
  <diodes_pam8403>, // [7]
  <microchip_24lc256>, // [8]
  <kiatronics_28byj48>, // [9]
  <st_uln2003>, // [10]
  <worldsemi_ws2812b>, // [11]
  <microchip_2n7000>, // [12]
  <adafruit_neopixel>, // [13]
  <pernia_sapi>, // [14]
  <pernia_firmware_v3>, // [15]
  <balboa_rfid>, // [16]
  <proyecto_ciaa>, // [17]
  <sinowealth_sh1106>, // [18]
  <kicad>, // [19]
) {
  cite(clave, form: none)
}

// ==========================================
// PORTADA
// ==========================================
#set page(
  paper: "a4",
  margin: (x: 2.5cm, y: 2.5cm),
  header: none,
  footer: none,
)

#align(top + center)[
  #image("images/logo_FI-UNLP.png", width: 13cm)
]
#v(1fr)

// Título
#align(center)[
  #text(size: 16pt, fill: luma(80))[E0306 - Taller de Proyecto I] \
  #v(0.8cm)
  #text(size: 24pt, weight: "bold")[Tocadiscos RFID/NFC] \
  #v(0.8cm)

  #text(size: 16pt, style: "italic")["Reproductor musical interactivo con selección mediante RFID/NFC"] \
  #v(0.8cm)

  #text(size: 18pt, style: "italic")[Informe Final]
]
#v(1fr)

// Autores
#align(center)[
  #text(size: 14pt)[
    #v(0.1cm)
    Acuña, Lucia - 03213/1 \ #link("mailto:acunalucia064@gmail.com") \
    #v(0.1cm)
    Avila Montoya, Eygleen Fernanda - 02931/2 \ #link("mailto:eygleen.avila@alu.ing.unlp.edu.ar") \
    #v(0.1cm)
    Bejarano, Abril - 03339/5 \ #link("mailto:abril.bejarano@alu.ing.unlp.edu.ar") \
    #v(0.1cm)
    Seijo, Gerónimo - 01859/7 \ #link("mailto:seijo.geronimo@alu.ing.unlp.edu.ar") \
  ]
]
#v(1cm)

#align(center)[
  #text(size: 11pt)[
    Universidad Nacional de La Plata \
    11 de diciembre de 2026
  ]
]

// ==========================================
// PÁGINAS NORMALES
// ==========================================

#set page(
  margin: (top: 3.5cm, bottom: 3cm, x: 2.5cm),
  header: context {
    set text(size: 9pt, fill: luma(80))
    grid(
      columns: (1fr, auto),
      align: (left, right),
      [
        *E0306 Taller de Proyecto I* \
        Tocadiscos RFID/NFC
      ],
      [Año 2026],
    )
    v(-0.3em)
    line(length: 100%, stroke: 0.5pt + luma(150))
  },
  footer: context {
    set text(size: 10pt)
    line(length: 100%, stroke: 0.5pt + luma(150))
    v(0.2em)
    align(center)[
      #counter(page).display("1 / 1", both: true)
    ]
  },
)

#pagebreak()
#counter(page).update(1)

// ==========================================
// DOCUMENTO
// ==========================================

// ÍNDICE
#outline(title: "Índice", indent: auto)

// CONTENIDO
#pagebreak()
#include "typst/1-introduccion.typ"
#include "typst/2-objetivos.typ"
#include "typst/3-requerimientos.typ"
#include "typst/4-diseno-hw.typ"
#include "typst/5-diseno-sw.typ"
#include "typst/6-ensayos-y-mediciones.typ"
#pagebreak()
#include "typst/7-conclusion.typ"

// BIBLIOGRAFÍA
#pagebreak()
= Bibliografía
#bibliography("bibliografia.bib", style: "ieee", title: none)

// APÉNDICES
#pagebreak()m,
#set heading(numbering: "A.1.1.", supplement: [Apéndice])
#counter(heading).update(0)
#include "typst/9-apendices.typ"
