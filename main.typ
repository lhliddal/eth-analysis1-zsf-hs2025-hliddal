#import "@local/zsf:0.1.0": *

#let index-position = sys.inputs.at("index-position", default: "off")
#assert(index-position in ("front", "back", "off"), message: "index-position: front, back oder off wählen")

#show: zsf.with(
  title: "Analysis I",
  author: "Loris Hliddal rework Max Schaldach",
  subject: "Zusammenfassung",
  release: sys.inputs.at("release", default: "DEV"),
  build: sys.inputs.at("build", default: ""),
  columns: 4,
  size: 7.1pt,
  leading: 0.96,
  density: 0.82,
  check-overflow: true,
)

#if index-position == "front" {
  front("Stichwortverzeichnis", short: "Reg")
  make-index()
}

#include "chapters/01_sequences.typ"
#include "chapters/02_complex.typ"
#include "chapters/03_functions.typ"
#include "chapters/04_derivatives.typ"
#include "chapters/05_integrals.typ"
#include "chapters/06_antiderivatives.typ"
#include "chapters/90_appendix.typ"

#if index-position == "back" {
  front("Stichwortverzeichnis", short: "Reg")
  make-index()
}
