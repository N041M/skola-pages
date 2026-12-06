// Tahák: korelace, jednoduchá a vícerozměrná lineární regrese (APSTA, test 2). Kompilace: typst compile tahak-korelace-a-regrese.typ
// Strana 1: pojmy a vzorce k tématům 6 až 9. Strana 2: výstup SPSS a vyřešený test 2 z roku 2023/24.
#set page(paper: "a4", margin: 5mm)
#set text(font: ("Helvetica Neue", "Arial"), size: 7.8pt, lang: "cs")
#set par(leading: 0.48em, spacing: 0.48em, justify: false)
#show math.equation: set text(size: 8pt)
#set list(spacing: 0.48em, indent: 0pt, body-indent: 3pt)
#set enum(spacing: 0.48em, indent: 0pt, body-indent: 3pt)

// Barvy. Odstín rámečku říká, ke kterému tématu rámeček patří.
#let navy = rgb("#1f3f6f")
#let green = rgb("#1f6b47")
#let purple = rgb("#5a3d8f")
#let slate = rgb("#4d4d4d")
#let zebra = rgb("#eef2f8")
#let mark = rgb("#ffe58a")
#let tints = (
  kor: (rgb("#e2ecf8"), rgb("#7fa3d4")),
  reg: (rgb("#e3f1e6"), rgb("#7fbb92")),
  vic: (rgb("#ece6f6"), rgb("#a48fcc")),
)
#set table(stroke: 0.35pt + luma(120), inset: (x: 1.6pt, y: 1.1pt), align: horizon)

#let sec(title, color) = block(width: 100%, fill: color, inset: (x: 3pt, y: 1.8pt), above: 4.5pt, below: 2.5pt, sticky: true,
  text(fill: white, weight: "bold", size: 8.4pt, title))
#let sh(title) = block(above: 4.5pt, below: 2.2pt, sticky: true, text(weight: "bold", size: 8pt, title))
#let tbox(kind, title, body) = {
  let (fill, border) = tints.at(kind)
  block(width: 100%, fill: fill, stroke: 0.5pt + border, inset: (x: 3pt, y: 2.5pt), breakable: false, above: 3pt, below: 3pt,
    { text(weight: "bold", size: 8pt, title); linebreak(); body })
}
#let f(body) = block(width: 100%, fill: white, stroke: 0.35pt + luma(200), inset: (x: 2pt, y: 1.6pt), above: 2pt, below: 2pt, align(center, body))
#let sw(c) = box(width: 6pt, height: 6pt, fill: c.at(0), stroke: 0.5pt + c.at(1), baseline: 1pt)
#let hl(body) = table.cell(fill: mark, body)

// Zkratky řádků tabulky ANOVA, pojmenované podle výstupu SPSS.
#let SSreg = $"SS"_"Reg"$
#let SSres = $"SS"_"Res"$
#let SStot = $"SS"_"Tot"$
#let MSreg = $"MS"_"Reg"$
#let MSres = $"MS"_"Res"$

// Ikony bodových grafů. Body se losují pevným generátorem, aby každá kompilace dala stejný obrázek.
#let rnd(s) = calc.rem(s * 1103515245 + 12345, 2147483648)
#let cloud(kind, w: 27pt, h: 21pt, n: 26, zero: false) = {
  let s = 2024
  let pts = ()
  for i in range(n) {
    s = rnd(s)
    let v = s / 2147483648 - 0.5
    s = rnd(s)
    let x = if kind == "par" or kind == "arc" { (i + 0.5) / n } else { 0.04 + 0.92 * s / 2147483648 }
    let y = if kind == "p9" { 0.1 + 0.8 * x + 0.36 * v }
      else if kind == "m9" { 0.9 - 0.8 * x + 0.36 * v }
      else if kind == "p5" { 0.3 + 0.4 * x + 0.62 * v }
      else if kind == "m5" { 0.7 - 0.4 * x + 0.62 * v }
      else if kind == "par" { 0.08 + 3.4 * (x - 0.5) * (x - 0.5) }
      else if kind == "band" { 0.5 + 0.5 * v }
      else if kind == "funnel" { 0.5 + (0.08 + 0.9 * x) * v }
      else if kind == "arc" { 0.78 - 2.3 * (x - 0.5) * (x - 0.5) + 0.2 * v }
      else { 0.5 + 0.92 * v }
    pts.push((x, calc.clamp(y, 0.04, 0.96)))
  }
  box(width: w, height: h, fill: white, stroke: 0.35pt + luma(120), {
    if zero { place(dy: h / 2, line(length: w, stroke: 0.3pt + luma(150))) }
    for (x, y) in pts { place(dx: x * w - 0.65pt, dy: (1 - y) * h - 0.65pt, circle(radius: 0.65pt, fill: black)) }
  })
}
#let pp(bad, w: 21pt, h: 21pt) = box(width: w, height: h, fill: white, stroke: 0.35pt + luma(120), {
  place(line(start: (0pt, h), end: (w, 0pt), stroke: 0.35pt + luma(110)))
  for i in range(18) {
    let x = (i + 0.5) / 18
    let y = if bad { x - 0.17 * calc.sin(calc.pi * x) } else { x + 0.015 * calc.sin(9 * x) }
    place(dx: x * w - 0.6pt, dy: (1 - y) * h - 0.6pt, circle(radius: 0.6pt, fill: black))
  }
})
#let ico(pic, label) = align(center, { pic; linebreak(); text(size: 6.8pt, label) })

// Hlavička přes celou šířku.
#block(width: 100%, fill: navy, inset: (x: 5pt, y: 3pt), below: 4pt,
  grid(columns: (auto, 1fr, auto), align: horizon, gutter: 8pt,
    text(fill: white, weight: "bold", size: 10pt)[Korelace a regrese],
    text(fill: white, size: 7.2pt)[APSTA, test 2, témata 6 až 9. Druhá strana: výstup SPSS s dopočtem vynechaných hodnot, vyřešený test 2 z roku 2023/24 a číselné úlohy ze selftestů.],
    block(fill: white, inset: (x: 4pt, y: 2pt), text(size: 7.2pt)[#sw(tints.kor) korelace #h(5pt) #sw(tints.reg) jednoduchá regrese #h(5pt) #sw(tints.vic) vícerozměrná regrese])
  ))

#columns(3, gutter: 8pt)[

#sec([Značení], navy)
#table(columns: (auto, auto, 1fr), fill: (x, y) => if y == 0 { luma(225) },
  [*Populace*], [*Výběr*], [*Název*],
  [$rho$], [$r$], [korelační koeficient],
  [$sigma_(x y)$], [$s_(x y)$], [kovariance],
  [$beta_0$], [$b_0$], [absolutní člen (Constant)],
  [$beta_1, dots, beta_p$], [$b_1, dots, b_p$], [regresní koeficienty],
  [$epsilon$], [$e$], [náhodná složka, reziduum],
  [$sigma_epsilon$], [$s_e$], [reziduální směrodatná odchylka],
)
$Y$ závisle proměnná (vysvětlovaná), $X$ nezávisle proměnná (vysvětlující), $hat(y)$ hodnota vypočtená modelem, $n$ počet pozorování, $p$ počet vysvětlujících proměnných. Hypotézy se píší o řeckém parametru ($rho$, $beta$), nikdy o $r$ nebo $b$.

#sec([Kovariance a korelační koeficient (téma 6)], navy)
#f[$ s_(x y) = 1/(n-1) sum (x_i - overline(x))(y_i - overline(y)), quad r = s_(x y) / (s_x s_y) $]
#table(columns: (1fr, auto, auto), align: (x, y) => if x == 0 { left } else { center }, fill: (x, y) => if y == 0 { luma(225) },
  [*Tvrzení*], [*Kovariance*], [*Korelační koef.*],
  [je mírou lineárního vztahu dvou veličin], [ano], [ano],
  [ze znaménka plyne směr vztahu], [ano], [ano],
  [z hodnoty plyne síla lineárního vztahu], [ne], [ano],
  [závisí na měrných jednotkách], [ano], [ne],
  [rozsah hodnot], [$(-oo, oo)$], [$chevron.l -1, 1 chevron.r$],
)
- $r > 0$: přímý vztah, růst jedné veličiny je spojen s růstem druhé. $r < 0$: nepřímý vztah, růst jedné je spojen s poklesem druhé.
- Síla podle $abs(r)$: u 1 silný vztah, u 0 slabý. Orientačně do 0,3 slabý, 0,3 až 0,7 střední, nad 0,7 silný. Příklad $r$ = −0,9: silný nepřímý lineární vztah.
- Korelace neznamená vztah příčiny a následku.
- $r$ měří jen lineární vztah. Body na parabole mají $r$ = 0, i když vztah existuje.
#grid(columns: (1fr,) * 6, column-gutter: 2pt, row-gutter: 0pt,
  ico(cloud("p9"), [$r$ = 0,9]), ico(cloud("m9"), [$r$ = −0,9]), ico(cloud("p5"), [$r$ = 0,5]),
  ico(cloud("m5"), [$r$ = −0,5]), ico(cloud("zero"), [$r$ = 0]), ico(cloud("par"), [$r$ = 0]),
)
#sh([$rho$ = 0 a nezávislost])
- $rho_(X Y) = 0$ znamená: $X$ a $Y$ jsou nekorelované, tedy lineárně nezávislé.
- $X$ a $Y$ nezávislé → $rho_(X Y) = 0$. Platí vždy.
- $rho_(X Y) = 0$ → $X$ a $Y$ nezávislé. Platí jen při dvourozměrném normálním rozdělení, obecně ne.

#tbox("kor", [Test nulovosti korelačního koeficientu])[
  $H_0: rho = 0$ (veličiny jsou nekorelované), $H_1: rho != 0$
  #f[$ T = (r sqrt(n-2)) / sqrt(1 - r^2) tilde.op t(n-2) $]
  $W$: $abs(T) > t_(1-alpha\/2; n-2)$, nebo Sig. $<= alpha$. \
  *Zamítnutí:* korelační koeficient je významně nenulový, mezi veličinami je lineární vztah. \
  *Nezamítnutí:* nelze zamítnout, že veličiny jsou nekorelované. Výběrové $r$ se od nuly liší jen náhodně. \
  *Příklad* ($r$ = 0,654, $n$ = 100, $alpha$ = 0,05): $sqrt(98)$ = 9,8995; $sqrt(1 - "0,654"^2)$ = $sqrt("0,5723")$ = 0,7565; $T$ = 0,654 · 9,8995 ÷ 0,7565 = 8,558 $> t_("0,975"; 98)$ = 1,984 → $H_0$ zamítáme. \
  SPSS Correlations: Sig. (2-tailed) = $p$. Hvězdička \* značí Sig. $<$ 0,05, dvě hvězdičky \*\* Sig. $<$ 0,01. V jednoduché regresi vyjde stejné $T$ jako u t-testu koeficientu $beta_1$.
]

#sec([Jednoduchá lineární regrese (témata 7 a 8)], green)
#f[$ Y = beta_0 + beta_1 X + epsilon $ $ y_i = b_0 + b_1 x_i + e_i, quad hat(y)_i = b_0 + b_1 x_i $]
- Model popisuje lineární závislost $Y$ (závisle proměnná) na $X$ (nezávisle proměnná). Opačně to neplatí.
- $b_0$: průsečík přímky se svislou osou, hodnota $hat(y)$ pro $x$ = 0.
- $b_1$: směrnice přímky. Očekávaný počet jednotek, o kolik se změní $Y$, když se $X$ zvětší o 1 jednotku. Má vždy stejné znaménko jako $r$.
- Reziduum $e_i = y_i - hat(y)_i$ (pozorovaná minus vypočtená hodnota). Odchylka $hat(y)_i - overline(y)$ reziduum není.
#sh([Metoda nejmenších čtverců (MNČ)])
Minimalizuje součet čtverců odchylek pozorovaných hodnot $Y$ od hodnot vypočtených modelem, $sum (y_i - hat(y)_i)^2 = sum e_i^2$. Celkový součet čtverců se neminimalizuje, ten je dán daty.
#f[$ b_1 = s_(x y) / s_x^2 = r s_y / s_x, quad b_0 = overline(y) - b_1 overline(x) $]
Přímka vždy prochází bodem $(overline(x), overline(y))$. Součet reziduí je 0. \
*Rovnice z grafu:* $b_0$ se odečte na svislé ose v $x$ = 0, $b_1 = Delta y \/ Delta x$ ze dvou bodů přímky. Přímka z bodu (0; 10) do bodu (8; 50): $b_1$ = 40 ÷ 8 = 5, rovnice $y_i = 10 + 5 x_i + e_i$. Klesající přímka má $b_1 < 0$.

#sh([Rozklad součtu čtverců a tabulka ANOVA])
#f[$ underbrace(sum (y_i - overline(y))^2, "Total") = underbrace(sum (hat(y)_i - overline(y))^2, "Regression") + underbrace(sum (y_i - hat(y)_i)^2, "Residual") $]
#table(columns: (1fr, auto, auto, auto, auto), fill: (x, y) => if y == 0 { luma(225) },
  [*Řádek SPSS*], [*SS*], [*df*], [*MS*], [*F*],
  [Regression], [$SSreg$], [$p$], [$MSreg$], [$MSreg \/ MSres$],
  [Residual], [$SSres$], [$n - p - 1$], [$MSres$], [],
  [Total], [$SStot$], [$n - 1$], [], [],
)
- Regression = model, Residual = rezidua, Total = celkem. MS = SS ÷ df v každém řádku.
- $SStot = SSreg + SSres$, df se sčítají stejně. Chybějící řádek se dopočte odečtením.
- $n$ = df Total + 1. $p$ = df Regression. Jednoduchá regrese: $p$ = 1, df = 1 a $n - 2$.
- $F tilde.op F(p, n - p - 1)$. $W$: $F > F_(1-alpha; p; n-p-1)$, nebo Sig. $<= alpha$.
- Reziduální směrodatná odchylka $s_e = sqrt(MSres)$. SPSS Model Summary: Std. Error of the Estimate.
#tbox("reg", [ANOVA v jednoduché regresi])[
  $H_0: beta_1 = 0$, $H_1: beta_1 != 0$. Je to stejná hypotéza jako u t-testu koeficientu $beta_1$ a platí $F = T^2$. \
  *Zamítnutí:* lineární regresní model je vhodný. *Nezamítnutí:* lineární regresní model není vhodný.
]
#sh([Koeficient (index) determinace])
#f[$ R^2 = SSreg / SStot = 1 - SSres / SStot, quad 0 <= R^2 <= 1 $]
$R^2$ · 100 = procento rozptylu (variability) závisle proměnné vysvětlené různými hodnotami nezávisle proměnné a modelem. Nejde o procento hodnot a nejde o rozptyl nezávisle proměnné. V jednoduché regresi $R^2 = r^2$ ($r$ = 0,8 → $R^2$ = 0,64) a $R = abs(r)$.

#sh([t-test regresního koeficientu a interval spolehlivosti])
$H_0: beta_j = 0$, $H_1: beta_j != 0$, pro každý řádek tabulky Coefficients včetně Constant ($beta_0$).
#f[$ T = b_j / s(b_j) tilde.op t(n - p - 1) $]
Interval spolehlivosti koeficientu:
#f[$ b_j plus.minus t_(1-alpha\/2; n-p-1) dot.c s(b_j) $]
$s(b_j)$ = sloupec Std. Error. Koeficient je významně nenulový, když platí kterékoli z pravidel:
- Sig. $<= alpha$,
- $abs(T) > t_(1-alpha\/2; n-p-1)$,
- interval spolehlivosti neobsahuje 0 (obě meze mají stejné znaménko).
Všechna tři dávají stejný závěr. Dopočty v řádku: $T$ = B ÷ Std. Error, Std. Error = B ÷ $T$, B = střed intervalu.

#sh([Intervaly kolem regresní přímky])
Interval spolehlivosti střední hodnoty $Y$ pro $x_0$:
#f[$ hat(y)_0 plus.minus t dot.c s_e sqrt(1/n + (x_0 - overline(x))^2 / (sum (x_i - overline(x))^2)) $]
Predikční interval individuální hodnoty $Y$ pro $x_0$:
#f[$ hat(y)_0 plus.minus t dot.c s_e sqrt(1 + 1/n + (x_0 - overline(x))^2 / (sum (x_i - overline(x))^2)) $]
- Predikční interval individuální hodnoty je vždy širší než interval spolehlivosti střední hodnoty.
- Oba jsou nejužší pro $x_0 = overline(x)$. Predikce jsou spolehlivější pro hodnoty $X$ blízké průměru.

#sec([Vícerozměrná lineární regrese (téma 9)], purple)
#f[$ Y = beta_0 + beta_1 X_1 + beta_2 X_2 + dots + beta_p X_p + epsilon $]
- Jedna závisle proměnná a několik nezávisle proměnných. Se dvěma vysvětlujícími proměnnými je to rovnice roviny.
- $b_j$: o kolik se v průměru změní $Y$, když $X_j$ vzroste o 1 jednotku a ostatní proměnné se nemění.
- Standardized Coefficients Beta nezávisí na jednotkách. Proměnná s největším $abs("Beta")$ má v modelu nejsilnější vliv.
- Odhad: dosadit hodnoty do rovnice. Reziduum = skutečná hodnota − odhadnutá hodnota.

#sh([Předpoklady MNČ])
+ Rezidua mají normální rozdělení s nulovou střední hodnotou a konstantním rozptylem, $epsilon tilde.op N(0, sigma_epsilon^2)$. Konstantní rozptyl se nazývá homoskedasticita.
+ Rezidua jsou navzájem nezávislá (nekorelovaná).
+ Vysvětlující proměnné jsou navzájem nezávislé. Platí pro vícerozměrný model.
Multikolinearita (závislost mezi vysvětlujícími proměnnými) a heteroskedasticita (nekonstantní rozptyl reziduí) jsou porušení předpokladů. Nezávislost $X$ na $Y$ předpokladem není.

#sh([Výběr proměnných z korelační matice])
- Řádek $Y$: silná korelace $X$ s $Y$ → vhodná vysvětlující proměnná. Slabá korelace s $Y$ → nevhodná.
- Ostatní pole: dvě $X$ silně korelované mezi sebou (v selftestu 0,898) → nezahrnovat obě společně.
- Kladné $r(X, Y)$: růst $X$ je spojen s růstem $Y$.

#tbox("vic", [ANOVA ve vícerozměrné regresi])[
  $H_0: beta_1 = beta_2 = dots = beta_p = 0$. Koeficient $beta_0$ v hypotéze není. \
  $H_1$: alespoň jeden z koeficientů $beta_1, dots, beta_p$ je nenulový.
  #f[$ F = MSreg / MSres = (R^2 \/ p) / ((1 - R^2) \/ (n - p - 1)) $]
  $F tilde.op F(p, n - p - 1)$, $W$: $F > F_(1-alpha; p; n-p-1)$, nebo Sig. $<= alpha$. \
  Po zamítnutí $H_0$ platí všechna tato tvrzení: alespoň jeden koeficient u nezávisle proměnných je významně nenulový, model vysvětlí významnou část rozptylu závisle proměnné, index determinace je významně nenulový. Které proměnné jsou významné, ukáží t-testy.
]
#sh([Index determinace a korigovaný index])
#f[$ R^2_"adj" = 1 - (1 - R^2) (n - 1) / (n - p - 1) $]
- $R = sqrt(R^2)$ je korelace mezi $y$ a $hat(y)$. $R^2$ není druhá mocnina korelace mezi vysvětlujícími proměnnými.
- Přidání proměnné $R^2$ nikdy nesníží, ani když je nevýznamná.
- $R^2_"adj" <= R^2$ vždy. Přidání nevýznamné proměnné může $R^2_"adj"$ snížit.
- Model s nejvíce proměnnými nemá $R^2_"adj"$ nejvyšší automaticky. Modely se porovnávají podle $R^2_"adj"$ a při podobné hodnotě se volí ten s méně proměnnými.

#sec([Časté chyby], slate)
- Hypotézy o $r$ nebo $b$ místo o $rho$ a $beta$. Koeficient $beta_0$ v $H_0$ ANOVY.
- Reziduum s opačným znaménkem ($hat(y) - y$).
- df Regression = $p$, ne $p + 1$. $n$ = df Total + 1, ne df Total.
- $F$ z podílu SS místo z podílu MS.
- $s_e = sqrt(MSres)$, ne $MSres$ a ne $sqrt(SSres)$.
- Interval spolehlivosti s kvantilem 1,96 místo $t_(1-alpha\/2; n-p-1)$.
- Sig. „,000“ znamená $p <$ 0,001, ne nulu.
- $R^2$ vyložené jako procento hodnot nebo vztažené k nezávisle proměnné.
- Z nezamítnutí $H_0: rho = 0$ neplyne nezávislost, jen neprokázaný lineární vztah.

#sec([Kvantily $t_("0,975"; "df")$ (oboustranný test, $alpha$ = 0,05)], slate)
#table(columns: (auto,) + (1fr,) * 8, align: center, fill: (x, y) => if x == 0 { luma(225) },
  [df], [10], [20], [22], [30], [60], [100], [120], [∞],
  [$t$], [2,228], [2,086], [2,074], [2,042], [2,000], [1,984], [1,980], [1,960],
)

#sec([Šablony odpovědí], slate)
- *Korelace:* „Mezi veličinami je (slabý, středně silný, silný) (přímý, nepřímý) lineární vztah. S růstem … (roste, klesá) …“
- *Koeficient:* „Zvýší-li se … o 1 jednotku, změní se … v průměru o $b_j$ jednotek při neměnných ostatních proměnných.“
- *t-test:* „$H_0: beta_j = 0$ zamítáme na hladině 0,05, koeficient je významně nenulový, proměnná má v modelu význam.“
- *ANOVA:* „$H_0$ zamítáme, alespoň jeden koeficient je významně nenulový, model je vhodný.“
- *Determinace:* „Model vysvětluje … % rozptylu závisle proměnné.“
- *Volba modelu:* „Doporučit lze model s vyšším korigovaným indexem determinace.“

]

// ===================== STRANA 2 =====================
#pagebreak()

#block(width: 100%, fill: navy, inset: (x: 5pt, y: 3pt), below: 4pt,
  grid(columns: (auto, 1fr, auto), align: horizon, gutter: 8pt,
    text(fill: white, weight: "bold", size: 10pt)[Výstup SPSS a vyřešený test 2 (2023/24)],
    text(fill: white, size: 7.2pt)[Realitní kancelář odhaduje cenu za m² bytu ($Y$) podle stáří, vzdálenosti stanice hromadné dopravy a počtu obchodů v docházkové vzdálenosti. Hladina významnosti 5 %.],
    block(fill: white, inset: (x: 4pt, y: 2pt), text(size: 7.2pt)[#box(width: 6pt, height: 6pt, fill: mark, stroke: 0.5pt + luma(120), baseline: 1pt) hodnota vynechaná v zadání, dopočtená])
  ))

#let cap(body) = block(above: 3pt, below: 1.5pt, sticky: true, text(weight: "bold", size: 8pt, body))
#let note(body) = block(above: 1.5pt, below: 0pt, text(size: 7pt, body))
#set table(inset: (x: 2pt, y: 1.3pt))

#grid(columns: (1fr, 1.25fr), column-gutter: 8pt,
  [
    #cap([Correlations (Pearson Correlation)])
    #table(columns: (1fr, auto, auto, auto, auto), align: (x, y) => if x == 0 { left } else { right }, fill: (x, y) => if y == 0 or x == 0 { luma(225) },
      [], [cena], [stáří], [doprava], [obchody],
      [cena za m²], [1], [−,217\*\*], [−,697\*\*], [,636\*\*],
      [stáří], [−,217\*\*], [1], [,012], [,070],
      [vzdálenost dopravy], [−,697\*\*], [,012], [1], [−,599\*\*],
      [počet obchodů], [,636\*\*], [,070], [−,599\*\*], [1],
    )
    #note[Matice je souměrná a na diagonále má 1. Řádek závisle proměnné ukazuje vhodnost vysvětlujících proměnných. Pole mezi vysvětlujícími proměnnými ukazují riziko multikolinearity. \*\* Sig. $<$ 0,01.]
    #cap([Model Summary])
    #table(columns: (1fr, 1fr, 1fr, 1.4fr, 1fr), align: right, fill: (x, y) => if y == 0 { luma(225) },
      [R], [R Square], [Adjusted R Square], [Std. Error of the Estimate], [Durbin-Watson],
      [,785], hl[,616], [,613], hl[879,045], [2,024],
    )
    #note[R = $sqrt(R^2)$. R Square = $SSreg \/ SStot$. Adjusted R Square = $1 - (1 - R^2)(n - 1) \/ (n - p - 1)$. Std. Error of the Estimate = $s_e = sqrt(MSres)$. Durbin-Watson kolem 2: rezidua nejsou autokorelovaná.]
  ],
  [
    #cap([ANOVA])
    #table(columns: (auto, 1fr, auto, 1fr, auto, auto), align: (x, y) => if x == 0 { left } else { right }, fill: (x, y) => if y == 0 or x == 0 { luma(225) },
      [], [Sum of Squares], [df], [Mean Square], [F], [Sig.],
      [Regression], [399 609 294], hl[3], hl[133 203 098], hl[172,38], [$<$ ,001],
      [Residual], [248 815 969], hl[322], hl[772 720,4], [], [],
      [Total], hl[648 425 263], [325], [], [], [],
    )
    #note[Total = Regression + Residual, u SS i u df. df Regression = $p$ = 3 proměnné, df Residual = 325 − 3 = 322, $n$ = 325 + 1 = 326. Mean Square = SS ÷ df. F = 133 203 098 ÷ 772 720,4. Sig. je $p$ hodnota F-testu.]
    #cap([Coefficients])
    #table(columns: (auto, 1fr, 1fr, auto, 1fr, auto, 1fr, 1fr), align: (x, y) => if x == 0 { left } else { right }, fill: (x, y) => if y == 0 or x == 0 { luma(225) },
      [], [B], [Std. Error], [Beta], [t], [Sig.], [Lower 95%], [Upper 95%],
      [(Constant)], [4486,914], [148,492], [], [30,217], [$<$ ,001], [4194,777], [4779,051],
      [stáří], [−29,659], [4,325], [−,238], [−6,857], [$<$ ,001], [−38,168], [−21,149],
      [vzdálenost dopravy], [−,543], [,050], [−,472], [−10,921], [$<$ ,001], [−,641], [−,445],
      [počet obchodů], [180,003], [21,067], [,370], hl[8,544], [$<$ ,001], hl[138,564], hl[221,442],
    )
    #note[B = koeficienty rovnice. t = B ÷ Std. Error. Sig. je $p$ hodnota t-testu $H_0: beta_j = 0$. Meze = B $plus.minus t_("0,975"; 322)$ · Std. Error. Další sloupec výstupu je VIF (Collinearity Statistics).]
  ],
)

#columns(3, gutter: 8pt)[

#sec([Řešení testu 2 (2023/24)], purple)
#let task(letter, q, body) = block(width: 100%, breakable: false, above: 3pt, below: 3pt, {
  text(weight: "bold")[#letter) #q]
  linebreak()
  body
})
#task("a", [Korelace ceny a vzdálenosti dopravy])[
  $r$ = −0,697: středně silný až silný nepřímý lineární vztah. S rostoucí vzdáleností od dopravy cena za m² klesá. Dvě hvězdičky: korelační koeficient je významně nenulový na hladině 0,01. Je to nejsilnější korelace s cenou ze všech tří proměnných, proměnná je vhodná jako vysvětlující. S počtem obchodů má korelaci −0,599, proto se kontroluje VIF.
]
#task("b", [Rovnice modelu])[
  Sloupec B: $"cena"_i$ = 4486,914 − 29,659 · $"stáří"_i$ − 0,543 · $"vzdálenost"_i$ + 180,003 · $"obchody"_i$ + $e_i$. Výklad koeficientu: každý další rok stáří snižuje cenu v průměru o 29,659 při neměnných ostatních proměnných.
]
#task("c", [t-test a interval pro počet obchodů])[
  $H_0: beta_3 = 0$, $H_1: beta_3 != 0$. $T$ = 180,003 ÷ 21,067 = 8,544 $> t_("0,975"; 322)$ = 1,967 → $H_0$ zamítáme, koeficient je významně nenulový a proměnná má v modelu význam. Shoduje se se Sig. $<$ 0,001. \
  IS: 1,967 · 21,067 = 41,439; 180,003 $plus.minus$ 41,439 → (138,564; 221,442). Interval neobsahuje 0.
]
#task("d", [Reziduální směrodatná odchylka a F])[
  $MSres$ = 248 815 969 ÷ 322 = 772 720,4; $s_e$ = $sqrt("772 720,4")$ = 879,05. \
  $MSreg$ = 399 609 294 ÷ 3 = 133 203 098; $F$ = 133 203 098 ÷ 772 720,4 = 172,38.
]
#task("e", [Hypotézy analýzy rozptylu a rozhodnutí])[
  $H_0: beta_1 = beta_2 = beta_3 = 0$, $H_1$: alespoň jeden z koeficientů $beta_1, beta_2, beta_3$ je nenulový. Sig. $<$ 0,001 $<=$ 0,05 → $H_0$ zamítáme. Alespoň jeden koeficient je významně nenulový, model vysvětluje významnou část rozptylu ceny a má smysl.
]
#task("f", [Koeficient determinace])[
  $R^2$ = 399 609 294 ÷ 648 425 263 = 0,616. Model a různé hodnoty stáří, vzdálenosti a počtu obchodů vysvětlují 61,6 % rozptylu ceny za m².
]
#task("g", [Předpoklady MNČ])[
  Rezidua mají normální rozdělení s nulovou střední hodnotou a konstantním rozptylem. Rezidua jsou navzájem nezávislá. Vysvětlující proměnné jsou navzájem nezávislé.
]
#task("h", [Splnění předpokladů podle výstupu])[
  Každý předpoklad se posoudí zvlášť a u každého se uvede graf nebo číslo.
  - Nezávislost reziduí: Durbin-Watson = 2,024, tedy kolem 2 → splněno.
  - Normalita: Normal P-P Plot. Body na diagonále → splněno. Soustavný odklon od diagonály → rezidua nejsou normální.
  - Konstantní rozptyl a nulová střední hodnota: Scatterplot. Rovnoměrný vodorovný pás kolem 0 → splněno. Trychtýř nebo rezidua převážně na jedné straně nuly → porušeno.
  - Nezávislost vysvětlujících proměnných: VIF u 1 → splněno. V korelační matici je dvojice vzdálenost a obchody (−0,599).
]
#task("i", [Odhad ceny: stáří 20 let, 300 m, 4 obchody])[
  $hat(y)$ = 4486,914 − 29,659 · 20 − 0,543 · 300 + 180,003 · 4 = 4486,914 − 593,180 − 162,900 + 720,012 = 4450,846.
]
#task("j", [Model 2 se dvěma proměnnými navíc: $R^2$ = 0,619, $R^2_"adj"$ = 0,612])[
  $R^2$ vzrostl z 0,616 na 0,619, protože přidáním proměnných nikdy neklesne. $R^2_"adj"$ klesl z 0,613 na 0,612. Doporučit lze model 1: má vyšší korigovaný index determinace a méně proměnných.
]

#sec([Selftest 7_8: reklama (úlohy 13 až 22)], green)
#table(columns: (1fr, auto, auto, auto, auto), align: (x, y) => if x == 0 { left } else { right }, fill: (x, y) => if y == 0 or x == 0 { luma(225) },
  [], [B], [Std. Error], [t], [p],
  [(Constant)], [107,930], [30,506], hl[3,538], [0,002],
  [reklama], [10,010], [0,942], [10,630], [0,000],
)
Intervaly 95 %: Constant (44,664; 171,195), reklama (8,057; 11,963).
#table(columns: (1fr, auto, auto, auto, auto), align: (x, y) => if x == 0 { left } else { right }, fill: (x, y) => if y == 0 or x == 0 { luma(225) },
  [], [SS], [df], [MS], [F],
  [Regression], [310~603,175], [1], [310~603,175], hl[113,003],
  [Residual], [60~469,774], [22], [2748,626], [],
  [Total], [371~072,949], [23], [], [],
)
ANOVA p = 0,000.
- Rovnice: $y_i$ = 107,930 + 10,010 $x_i$ + $e_i$.
- TK pro $beta_0$: 107,930 ÷ 30,506 = 3,538.
- Oba koeficienty jsou nenulové: p = 0,002 a 0,000 $<=$ 0,05, žádný interval neobsahuje 0.
- Počet pozorování: df Total + 1 = 23 + 1 = 24.
- $s_e$ = $sqrt("2748,626")$ = 52,427.
- $R^2$ = 310 603,175 ÷ 371 072,949 = 0,837.
- $F$ = 310 603,175 ÷ 2748,626 = 113,003. Kontrola: $T^2$ = 10,630² = 113,0.
- p = 0,000 → testovaná hypotéza se zamítá, lineární regresní model je vhodný.
- Odhad pro $x$ = 15: 107,930 + 10,010 · 15 = 258,080.
- Reziduum: 267,171 − 258,080 = 9,091.

#sec([Selftest 9: ozon (úlohy 6 až 13)], purple)
$n$ = 110 + 1 = 111, $p$ = 3, $R^2$ = 0,761, $R^2_"adj"$ = 0,755, $s_e$ = 15,553 = $sqrt("241,889")$, Durbin-Watson = 2,009.
#table(columns: (1fr, auto, auto, auto, auto, auto), align: (x, y) => if x == 0 { left } else { right }, fill: (x, y) => if y == 0 or x == 0 { luma(225) },
  [], [B], [Std. Error], [t], [p], [VIF],
  [(Constant)], [−72,570], [20,609], [−3,521], [0,001], [],
  [slunce], [0,055], [0,021], [], [0,009], [1,095],
  [teplota], [1,711], [0,227], [7,548], [], [1,431],
  [vítr], [−2,951], [0,585], [], [], [1,329],
)
Interval 95 % je ve výstupu jen u Constant (−113,425; −31,715) a u větru (−4,110; −1,791).
- Rovnice: $"ozon"_i$ = −72,570 + 0,055 · $"slunce"_i$ + 1,711 · $"teplota"_i$ + (−2,951) · $"vítr"_i$ + $e_i$.
- Odhad (184; 77; 9): −72,570 + 0,055 · 184 + 1,711 · 77 − 2,951 · 9 = −72,570 + 10,120 + 131,747 − 26,559 = 42,738.
- Významné jsou všechny tři proměnné, každá podle jiného pravidla: slunce p = 0,009 $<=$ 0,05; teplota $T$ = 7,548 $> t_("0,975"; 107)$ ≈ 1,98; vítr má interval (−4,110; −1,791) bez nuly.
- ANOVA: $H_0: beta_1 = beta_2 = beta_3 = 0$. $F$ = 27 503,826 ÷ 241,889 = 113,704, p = 0,000 → zamítá se.
- Vysvětlený rozptyl: $R^2$ = 0,761 → 76 %.
- Multikolinearita: VIF 1,095 až 1,431, tedy u 1 → ne.
- Rezidua: histogram zvonovitý, body P-P plotu na diagonále, scatterplot bez tvaru → předpoklady lze považovat za splněné.

#colbreak()
#sec([Rozcestník: otázka → místo ve výstupu], navy)
#table(columns: (1fr, 1.25fr), fill: (x, y) => if y == 0 { luma(225) } else if calc.even(y) { zebra },
  [*Otázka*], [*Kde a jak*],
  [rovnice modelu], [Coefficients, sloupec B],
  [počet pozorování $n$], [ANOVA, df Total + 1],
  [počet vysvětlujících proměnných $p$], [ANOVA, df Regression],
  [TK testu koeficientu], [B ÷ Std. Error],
  [významnost proměnné], [Sig. $<= alpha$, nebo $abs(T) >$ KH, nebo IS bez nuly],
  [interval spolehlivosti koeficientu], [B $plus.minus t_(1-alpha\/2; n-p-1)$ · Std. Error],
  [reziduální směrodatná odchylka], [$sqrt("MS Residual")$ = Std. Error of the Estimate],
  [TK $F$], [MS Regression ÷ MS Residual],
  [vhodnost modelu jako celku], [ANOVA, Sig. $<= alpha$ → model je vhodný],
  [koeficient determinace], [SS Regression ÷ SS Total = R Square],
  [procento vysvětleného rozptylu], [R Square · 100],
  [odhad $hat(y)$], [dosadit hodnoty do rovnice],
  [reziduum], [skutečná hodnota − $hat(y)$],
  [nejsilnější vliv v modelu], [největší $abs("Beta")$],
  [síla a směr vztahu dvou veličin], [Correlations],
  [multikolinearita], [VIF, korelace mezi vysvětlujícími proměnnými],
  [nezávislost reziduí], [Durbin-Watson],
  [normalita reziduí], [Histogram, Normal P-P Plot],
  [konstantní rozptyl reziduí], [Scatterplot reziduí],
  [porovnání dvou modelů], [Adjusted R Square],
)

#sec([Ověření předpokladů z výstupu], navy)
#table(columns: (0.8fr, 1fr, 1.35fr), fill: (x, y) => if y == 0 { luma(225) },
  [*Kde*], [*Splněno*], [*Porušeno*],
  [Histogram reziduí], [zvonovitý, souměrný kolem 0], [šikmý nebo s více vrcholy → rezidua nejsou normální],
  [Normal P-P Plot], [body na diagonále], [soustavný odklon od diagonály → rezidua nejsou normální],
  [Scatterplot reziduí proti predikci nebo proti $x$], [náhodný mrak ve vodorovném pásu kolem 0], [trychtýř → nekonstantní rozptyl; oblouk → nenulová střední hodnota, vztah není lineární],
  [Durbin-Watson], [kolem 2 (orientačně 1,5 až 2,5)], [u 0 kladná, u 4 záporná autokorelace → rezidua jsou závislá],
  [VIF, korelační matice], [VIF u 1], [VIF nad 5 až 10, silná korelace dvou $X$ → multikolinearita],
)
#v(2pt)
#grid(columns: (1fr,) * 5, column-gutter: 2pt,
  ico(cloud("band", zero: true, w: 34pt, h: 26pt), [v pořádku]), ico(cloud("funnel", zero: true, w: 34pt, h: 26pt), [trychtýř]), ico(cloud("arc", zero: true, w: 34pt, h: 26pt), [oblouk]),
  ico(pp(false, w: 26pt, h: 26pt), [P-P v pořádku]), ico(pp(true, w: 26pt, h: 26pt), [P-P odklon]),
)


]
