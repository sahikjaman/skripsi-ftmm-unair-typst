#import "format.typ": halaman
#import "awal.typ": abstrak
#import "data.typ": data as d

#halaman[PERNYATAAN ORISINALITAS SKRIPSI]
#{
  set par(leading: 1.1em, spacing: 1.1em)
  [Saya, #d.nama, #d.nim, penulis Skripsi yang berjudul *#d.judul*, menyatakan bahwa:]
  set enum(numbering: "1.")
  [
  + Skripsi ini adalah asli dan benar-benar hasil karya saya sendiri, bukan hasil karya pihak lain dengan mengatasnamakan saya, bukan merupakan hasil tiruan atau jiplakan (_plagiarism_) dari karya pihak lain, dan/atau bukan tulisan yang dibuat dengan bantuan kecerdasan buatan.
  + Skripsi ini belum pernah diajukan untuk mendapatkan gelar akademik, baik di Universitas Airlangga, maupun di perguruan tinggi lainnya.
  + Dalam Skripsi ini tidak terdapat karya atau pendapat yang telah ditulis atau dipublikasikan orang lain, kecuali secara tertulis dengan jelas dicantumkan sebagai acuan dengan disebutkan nama pengarang dan dicantumkan dalam daftar kepustakaan.

  Pernyataan ini saya buat dengan sebenar-benarnya, dan apabila dikemudian hari terdapat penyimpangan dan ketidakbenaran dalam pernyataan ini, maka saya bersedia menerima sanksi akademik berupa pencabutan gelar yang telah diperoleh karena karya tulis Skripsi ini, serta sanksi-sanksi lainnya sesuai dengan norma dan peraturan yang berlaku di Universitas Airlangga.]
}
#align(right, block(width: 6cm)[
  Surabaya, #d.tanggal
  #v(1cm)
  Tanda tangan di atas \
  meterai 10000
  #v(1cm)
  #d.nama \ NIM. #d.nim
])

#halaman[KETENTUAN PENGGUNAAN SKRIPSI]
#{
  set par(leading: 1.1em, spacing: 1.1em)
  [Ketentuan hak cipta bagi skripsi yang tidak dipublikasikan, terdaftar, tersedia, serta terbuka untuk umum di Perpustakaan Universitas Airlangga, dimiliki penulis dengan mengikuti aturan HKI yang berlaku di Universitas Airlangga. Referensi kepustakaan diperkenankan dicatat, tetapi pengutipan atau peringkasan hanya dapat dilakukan dengan seizin penulis dan harus disitasi sesuai dengan kaidah ilmiah. Memperbanyak atau menerbitkan sebagian atau seluruh skripsi haruslah seizin Penulis.

  Sitasi Skripsi ini dapat ditulis sebagai berikut:

  #d.sitasi (#d.tahun). #d.judul. Skripsi. Surabaya: Universitas Airlangga.

  #d.sitasi (#d.tahun). #emph(d.title). Undergraduate Thesis. Universitas Airlangga.]
}

#halaman[KATA PENGANTAR]
Jelaskan alasan penulisan skripsi dan fokus penelitian. Sampaikan terima kasih kepada pihak yang berkontribusi secara spesifik dan formal dalam satu halaman.
#v(24pt)
#align(right)[Surabaya, #d.tanggal #v(36pt) Penulis]

#abstrak[
  Tulis abstrak 150–250 kata tanpa kutipan. Jelaskan latar belakang, tujuan, metode, hasil utama, dan kesimpulan. Gunakan paling banyak lima kata kunci.
][antrean, waktu tunggu, laboratorium]

#abstrak(en: true)[
  Write a 150–250 word abstract without citations. Describe the background, objective, methods, main findings, and conclusion. Use up to five keywords.
][queue, waiting time, laboratory]
