#import "data.typ": data

#let tunggal = 0.5em
#let halaman(nama) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, bookmarked: true)[#nama]
  v(12pt)
}

#let nomor(..args) = {
  let n = args.pos()
  if n.len() == 1 { [BAB #numbering("I", ..n)] }
  else if n.len() == 5 { numbering("a", n.last()) }
  else if n.len() == 6 { numbering("i", n.last()) }
  else if n.len() < 5 { numbering("1.1", ..n) }
}

#let format(body) = {
  set document(title: data.judul, author: data.nama)
  set page(paper: "a4", margin: (top: 4cm, left: 4cm, right: 3cm, bottom: 3cm),
    numbering: "i", number-align: center, footer-descent: 1.5cm)
  set text(font: data.font, size: 12pt, lang: "id", top-edge: "cap-height", bottom-edge: "baseline")
  set par(justify: true, leading: tunggal, spacing: tunggal)
  show heading: set par(justify: false)
  set enum(numbering: "a.")
  show heading: set text(size: 12pt, weight: "bold")
  show heading: set block(above: 14pt, below: 14pt)
  show heading.where(level: 1): it => {
    if it.numbering != none {
      pagebreak(weak: true)
      for k in (image, table) { counter(figure.where(kind: k)).update(0) }
      counter(math.equation).update(0)
    }
    align(center, {
      if it.numbering != none { context counter(heading).display(nomor); linebreak() }
      upper(it.body)
    })
  }
  show heading.where(level: 2): set align(center)
  show heading.where(level: 2): set par(leading: tunggal)
  show heading.where(level: 3): set text(weight: "regular")
  show heading.where(level: 4): set text(weight: "regular")
  show heading.where(level: 5): set text(weight: "regular")
  show heading.where(level: 6): set text(weight: "regular")
  show footnote.entry: set par(leading: tunggal)
  show figure: set text(size: 10pt)
  show figure: set par(leading: tunggal, first-line-indent: 0pt)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set align(left)
  set figure.caption(separator: [#h(0.35em)])
  show table.cell.where(y: 0): set text(weight: "bold")
  set table(align: center + horizon, inset: 5pt)
  set figure(gap: 10pt)
  show figure.where(kind: image): set figure(supplement: [Gambar])
  show figure.where(kind: table): set figure(supplement: [Tabel])
  show bibliography: set par(leading: tunggal, hanging-indent: 1cm, spacing: 8pt, first-line-indent: 0pt)
  body
}

#let isi(body) = {
  set page(numbering: "1")
  counter(page).update(1)
  set heading(numbering: nomor)
  set par(first-line-indent: (amount: 0.38in, all: true), leading: 1.1em, spacing: 1.1em)
  let bab(n, pola) = numbering(pola, counter(heading).get().first(), n)
  set figure(numbering: n => bab(n, "1.1"))
  set math.equation(numbering: n => bab(n, "(1.1)"), supplement: [Persamaan])
  body
}

#let daftar(nama, target) = {
  halaman(nama)
  outline(title: none, target: target, depth: 3, indent: 1em)
}

#let lampiran(judul, body) = {
  context if counter(figure.where(kind: "lampiran")).get().first() > 0 { pagebreak() }
  figure(body, kind: "lampiran", supplement: [Lampiran], caption: judul, placement: none)
}
