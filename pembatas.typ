// Cetak terpisah pada kertas lavender. Tidak memengaruhi nomor halaman naskah.
#import "data.typ": data
#set page(paper: "a4", margin: (left: 4cm, top: 4cm, bottom: 3cm, right: 3cm),
  background: if data.watermark != none { image(data.watermark, width: 14cm) })
#set text(font: data.font, size: 16pt, weight: "bold")
#set par(leading: 1.1em)
#for nama in (
  [BAB I \ PENDAHULUAN],
  [BAB II \ TINJAUAN PUSTAKA],
  [BAB III \ METODE PENELITIAN],
  [BAB IV \ HASIL DAN PEMBAHASAN],
  [BAB V \ KESIMPULAN DAN SARAN],
  [DAFTAR PUSTAKA],
  [LAMPIRAN],
) {
  pagebreak(weak: true)
  align(right + horizon, nama)
}
