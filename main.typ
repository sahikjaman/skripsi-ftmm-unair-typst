#import "format.typ": *
#import "awal.typ": awal, abstrak
#import "data.typ": data as d
#show: format
#awal()
#include "pendahulu.typ"

#daftar([DAFTAR ISI], heading)
#daftar([DAFTAR TABEL], figure.where(kind: table))
#daftar([DAFTAR GAMBAR], figure.where(kind: image))
#daftar([DAFTAR LAMPIRAN], figure.where(kind: "lampiran"))

#isi[
  #include "bab/01.typ"
  #include "bab/02.typ"
  #include "bab/03.typ"
  #include "bab/04.typ"
  #include "bab/05.typ"
  #pagebreak()
  #set par(first-line-indent: 0pt, leading: tunggal, spacing: 8pt)
  #halaman[DAFTAR PUSTAKA]
  #bibliography("pustaka.bib", style: "apa", title: none)
  #halaman[LAMPIRAN]
  #show figure.where(kind: "lampiran"): set figure.caption(position: top)
  #show figure.where(kind: "lampiran"): set figure(numbering: "1")
  #include "lampiran.typ"
]
