#import "data.typ": data as d
#import "format.typ": halaman

#let judul() = align(center, {
  set par(justify: false)
  set text(weight: "bold")
  [SKRIPSI]
  v(26pt)
  text(size: 14pt, upper(d.judul))
  v(6fr)
  if d.logo == none {
    circle(radius: 2.75cm, stroke: 0.6pt + gray, inset: 0pt)[#align(center+horizon)[Logo UNAIR]]
  } else { image(d.logo, width: 5.5cm, height: 5.5cm, fit: "contain") }
  v(7fr)
  [#upper(d.nama) \ NIM. #d.nim]
  v(6fr)
  [PROGRAM SARJANA \
  #upper(d.prodi) \
  DEPARTEMEN #upper(d.departemen) \
  FAKULTAS TEKNOLOGI MAJU DAN MULTIDISIPLIN \
  UNIVERSITAS AIRLANGGA \
  #d.tahun]
})

#let tanda(i, peran) = align(center)[
  #peran
  #v(2cm)
  #underline(strong(d.dosen.at(i).first())) \
  NIP. #d.dosen.at(i).last()
]

#let awal() = {
  if d.sampul {
    set page(numbering: none, fill: rgb("#741b47"))
    set text(fill: white)
    judul()
  }
  {
    set par(justify: false)
    set page(footer: [], background: if d.watermark != none { image(d.watermark, width: 14cm) })
    counter(page).update(1)
    show heading.where(body: [HALAMAN JUDUL]): it => none
    heading(numbering: none)[HALAMAN JUDUL]
    judul()
    halaman[LEMBAR PENGESAHAN]
    align(center)[
      *#upper(d.judul)*
      #v(18pt)
      *SKRIPSI* \
      sebagai Salah Satu Syarat untuk Memperoleh \
      Gelar #d.gelar \
      Fakultas Teknologi Maju dan Multidisiplin \
      Universitas Airlangga
    ]
    v(20pt)
    grid(columns: (auto, 1fr), gutter: 6pt,
      [Nama], [: #d.nama], [NIM], [: #d.nim], [Tanggal Sidang Skripsi], [: #d.sidang])
    v(20pt)
    align(center)[Disetujui oleh:]
    v(10pt)
    grid(columns: (1fr, 1fr), gutter: 6pt, tanda(0,[Pembimbing I]), tanda(1,[Pembimbing II]))
    v(24pt)
    tanda(2,[Mengetahui, \ Koordinator Program Studi \ S1 #d.prodi])
  }
}

#let abstrak(isi, kata, en: false) = {
  halaman(if en { [ABSTRACT] } else { [ABSTRAK] })
  align(center)[
    #set par(justify: false)
    *#upper(if en { d.title } else { d.judul })*
    #v(14pt)
    #if en [By] else [Oleh] \
    #d.nama \
    #if en [Student ID Number:] else [NIM:] #d.nim \
    #if en [Undergraduate Program in #d.program] else [Program Sarjana #d.prodi]
  ]
  v(16pt)
  isi
  v(12pt)
  strong(if en [Keywords: ] else [Kata kunci: ])
  kata
}
