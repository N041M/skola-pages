// Společná grafická úprava taháků APSTA v této složce. Vzor je apsta/testy-hypotez/tahak-testy-hypotez-kompaktni.pdf.
// Tahák začíná řádky #import "tahak-styl.typ": * a #show: tahak.
#let tahak(body) = {
  set page(paper: "a4", margin: 6mm)
  set text(font: ("Helvetica Neue", "Arial"), size: 8pt, lang: "cs")
  set par(leading: 0.5em, spacing: 0.5em, justify: false)
  show math.equation: set text(size: 8.2pt)
  show math.equation.where(block: true): set block(above: 2.5pt, below: 2.5pt)
  set list(spacing: 0.5em, indent: 0pt, body-indent: 3pt)
  set enum(spacing: 0.5em, indent: 0pt, body-indent: 3pt)
  set table(stroke: 0.35pt + luma(120), inset: (x: 2.2pt, y: 1.8pt), align: left + horizon)
  body
}

// Barvy. Každý tahák přiřadí čtyřem odstínům vlastní význam a legenda v hlavičce ho pojmenuje.
#let navy = rgb("#1f3f6f")
#let tailc = rgb("#2d6fc0")
#let red = rgb("#b3202c")
#let zebra = rgb("#eef2f8")
#let todo = (paint: navy, thickness: 0.7pt, dash: "dashed")
#let barvy = (
  modra: (rgb("#e2ecf8"), rgb("#7fa3d4")),
  zelena: (rgb("#e3f1e6"), rgb("#7fbb92")),
  zluta: (rgb("#fff1c9"), rgb("#d9b652")),
  fialova: (rgb("#ece4f6"), rgb("#a98ad0")),
)

#let sec(title) = block(width: 100%, fill: navy, inset: (x: 3pt, y: 2pt), above: 5pt, below: 3pt, sticky: true,
  text(fill: white, weight: "bold", size: 8.4pt, title))
#let sh(title) = block(above: 4.5pt, below: 2.2pt, sticky: true, text(weight: "bold", size: 8pt, title))
#let tbox(c, title, body) = {
  let (fill, border) = c
  block(width: 100%, fill: fill, stroke: 0.5pt + border, inset: (x: 3.5pt, y: 3pt), breakable: false, above: 3.5pt, below: 3.5pt,
    { if title != [] { block(width: 100%, above: 0pt, below: 0.5em, text(weight: "bold", size: 8pt, title)) }; body })
}
#let f(body) = block(width: 100%, fill: white, stroke: 0.35pt + luma(200), inset: (x: 2pt, y: 1.6pt), above: 2pt, below: 2pt, breakable: false, align(center, body))
#let sw(c) = box(width: 6.5pt, height: 6.5pt, fill: c.at(0), stroke: 0.5pt + c.at(1), baseline: 1pt)
#let warn(title, body) = block(width: 100%, fill: rgb("#fdecec"), stroke: 0.7pt + red, inset: (x: 3.5pt, y: 3pt), above: 3.5pt, below: 3.5pt, breakable: false,
  { text(fill: red, weight: "bold", title); linebreak(); body })
#let q(body) = text(fill: tailc, weight: "bold", body)

// Zkratky součtů čtverců a průměrných čtverců z tabulky ANOVA.
#let SSM = $"SSM"$
#let SSE = $"SSE"$
#let SST = $"SST"$
#let MSM = $"MSM"$
#let MSE = $"MSE"$

// Miniatury tabulek SPSS. Čárkovaný rámeček = dopočítat, plný červený rámeček = číst.
#let mini(..args) = {
  set text(size: 0.82em)
  set table(stroke: 0.3pt + luma(140), inset: (x: 1.4pt, y: 1pt))
  block(above: 2pt, below: 2pt, table(fill: (x, y) => if y == 0 { luma(225) }, ..args))
}
#let hc(body) = table.cell(stroke: todo, text(weight: "bold", body))
#let rc(body) = table.cell(stroke: 0.9pt + red, text(weight: "bold", body))

#let verdict(icon, body) = block(width: 100%, fill: white, stroke: 0.5pt + luma(150), inset: (x: 3pt, y: 2pt), above: 2.5pt, below: 1.5pt, breakable: false,
  grid(columns: (auto, 1fr), gutter: 5pt, align: horizon, icon, body))
#let ico(pic, label) = align(center, { pic; linebreak(); text(size: 6.8pt, label) })

// Řádek rozcestníku na první straně. První buňka má odstín podle významu úlohy.
#let row(c, task, ..cells) = (table.cell(fill: c.at(0), task), ..cells.pos())

// Hlavička s legendou. Položky dopočítat a číst mají všechny taháky.
#let dopocitat = [#box(width: 6.5pt, height: 6.5pt, stroke: (paint: white, thickness: 0.7pt, dash: "dashed"), baseline: 1pt) dopočítat]
#let cist = [#box(width: 6.5pt, height: 6.5pt, fill: white, stroke: 0.9pt + red, baseline: 1pt) číst]
#let legend(..cells) = text(size: 7.2pt, fill: white, grid(columns: 4, column-gutter: 7pt, row-gutter: 3pt, align: left + horizon, ..cells))
#let head(title, subtitle, legend) = block(width: 100%, fill: navy, inset: (x: 5pt, y: 3.5pt), below: 2pt,
  grid(columns: (1fr, auto), align: horizon, gutter: 10pt,
    [#text(fill: white, weight: "bold", size: 11pt, title) #h(6pt) #text(fill: white, size: 7.6pt, subtitle)], align(right, legend)))
