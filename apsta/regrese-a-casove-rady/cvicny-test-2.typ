// Cvičný test 2 z APSTA (vícerozměrná regrese) s řešením. Kompilace: typst compile cvicny-test-2.typ
// Strany 1 a 2: zadání ve stejné podobě jako test 2 z roku 2025/26. Strana 3: řešení.
// Data jsou smyšlená. Výstup je spočítaný z dat (n = 148), body grafů reziduí jsou v cvicny-test-2-body.typ.
#import "tahak-styl.typ": *
#import "cvicny-test-2-body.typ": rozptyl, pp
#show: tahak

#let tints = (kor: barvy.modra, beta: barvy.zelena, model: barvy.zluta, rez: barvy.fialova)

// Tabulka ve vzhledu výstupu SPSS. Prázdná buňka je vynechaná hodnota.
#let vystup(..args) = block(above: 4pt, below: 6pt, {
  set text(size: 8.6pt)
  table(stroke: (x, y) => (top: if y <= 1 { 0.6pt } else { 0.3pt + luma(170) }, bottom: 0.6pt), inset: (x: 3pt, y: 2.2pt),
    align: (x, y) => if x == 0 { left + horizon } else { right + horizon }, ..args)
})

// Graf se souřadnicemi v rozsahu x0..x1 a y0..y1. Mřížka v hodnotách ticks.
#let graf(pts, x0, x1, y0, y1, xt, yt, title, xlabel, ylabel, diagonal: false, w: 78mm, h: 50mm) = {
  let X(x) = (x - x0) / (x1 - x0) * w
  let Y(y) = h - (y - y0) / (y1 - y0) * h
  set text(size: 6.6pt)
  align(center, {
    text(weight: "bold", title); linebreak()
    text("Dependent Variable: cena"); v(2pt)
    grid(columns: (8pt, auto), column-gutter: 3pt, align: horizon,
      rotate(-90deg, reflow: true, text(weight: "bold", ylabel)),
      box(width: w + 14pt, height: h + 16pt, {
        place(dx: 14pt, box(width: w, height: h, stroke: 0.4pt + luma(120), {
          for t in xt { place(line(start: (X(t), 0pt), end: (X(t), h), stroke: 0.3pt + luma(215))) }
          for t in yt { place(line(start: (0pt, Y(t)), end: (w, Y(t)), stroke: 0.3pt + luma(215))) }
          if diagonal { place(line(start: (X(x0), Y(y0)), end: (X(x1), Y(y1)), stroke: 0.6pt + black)) }
          for (x, y) in pts {
            let cx = calc.clamp(x, x0, x1)
            let cy = calc.clamp(y, y0, y1)
            place(dx: X(cx) - 1pt, dy: Y(cy) - 1pt, circle(radius: 1pt, fill: luma(90), stroke: 0.2pt + black))
          }
        }))
        for t in xt { place(dx: 14pt + X(t) - 8pt, dy: h + 2pt, box(width: 16pt, align(center, str(t).replace(".", ",")))) }
        for t in yt { place(dx: 0pt, dy: Y(t) - 3pt, box(width: 12pt, align(right, str(t).replace(".", ",")))) }
      }))
    text(weight: "bold", xlabel)
  })
}

// ===================== STRANA 1: ZADÁNÍ =====================
#set text(size: 9.5pt)
#show math.equation: set text(size: 9.7pt)
#grid(columns: (1fr, auto), align: bottom,
  [#text(weight: "bold", size: 11pt)[Aplikovaná statistika, cvičný test 2] \ #text(size: 8.5pt)[Data jsou smyšlená a výstup je z nich spočítaný.]],
  [Jméno a příjmení .................................... \ Datum ....................])
#line(length: 100%, stroke: 0.6pt)
Autobazar chce navrhnout model pro odhad ceny ojetých aut. Pro každé ze 148 prodaných aut zná jeho stáří [roky], nájezd [tis. km], výkon motoru [kW] a prodejní cenu [tis. Kč]. Ve všech úlohách se uvažuje hladina významnosti 5 %.

*Příklad 1* [10 × 5 bodů] Pro autobazar byl navržen vícerozměrný lineární regresní model, viz výstup ze statistického softwaru (některé hodnoty ve výstupu chybí).

#vystup(columns: (1.3fr, 1.1fr, 1fr, 1fr, 1fr, 1fr),
  [], [], [cena], [stáří], [nájezd], [výkon],
  [cena], [Pearson Correl.], [1], [−,629\*\*], [−,534\*\*], [,502\*\*],
  [stáří], [Pearson Correl.], [−,629\*\*], [1], [,836\*\*], [,050],
  [nájezd], [Pearson Correl.], [−,534\*\*], [,836\*\*], [1], [,062],
  [výkon], [Pearson Correl.], [,502\*\*], [,050], [,062], [1],
)
#text(size: 8pt)[\*\*. Correlation is significant at the 0.01 level (2-tailed).]

#vystup(columns: (0.7fr, 1fr, 1fr, 1.3fr, 1.4fr, 1.2fr),
  [Model], [R], [R Square], [Adjusted R Square], [Std. Error of the Estimate], [Durbin-Watson],
  [1], [,826], [], [,676], [], [2,156],
)
#text(size: 8pt)[Predictors: (Constant), stáří, nájezd, výkon. Dependent Variable: cena]

#vystup(columns: (1.1fr, 1.4fr, 0.7fr, 1.3fr, 1fr, 0.8fr),
  [], [Sum of Squares], [df], [Mean Square], [F], [Sig.],
  [Regression], [1267723,176], [], [], [], [<,001],
  [Residual], [588932,249], [], [], [], [],
  [Total], [], [147], [], [], [],
)

#vystup(columns: (1.15fr, 1fr, 0.9fr, 0.8fr, 0.85fr, 0.7fr, 1fr, 1fr, 0.7fr),
  [], [B], [Std. Error], [Beta], [t], [Sig.], [Lower Bound], [Upper Bound], [VIF],
  [(Constant)], [388,029], [22,255], [], [17,436], [<,001], [344,041], [432,016], [],
  [stáří], [−16,432], [2,318], [−,606], [−7,090], [<,001], [−21,013], [−11,851], [3,321],
  [nájezd], [−,125], [,179], [−,060], [], [,487], [], [], [3,325],
  [výkon], [2,228], [,195], [,536], [11,405], [<,001], [1,842], [2,614], [1,004],
)
#text(size: 8pt)[Sloupce B a Std. Error jsou Unstandardized Coefficients, Beta je Standardized Coefficients, Lower a Upper Bound jsou 95% Confidence Interval for B, VIF je Collinearity Statistics.]

#v(4pt)
#grid(columns: (1fr, 1fr), column-gutter: 8pt,
  graf(rozptyl, -3, 3, -3, 3, (-3, -2, -1, 0, 1, 2, 3), (-3, -2, -1, 0, 1, 2, 3), [Scatterplot], [Regression Standardized Predicted Value], [Regression Standardized Residual]),
  graf(pp, 0, 1, 0, 1, (0, 0.2, 0.4, 0.6, 0.8, 1), (0, 0.2, 0.4, 0.6, 0.8, 1), [Normal P-P Plot of Regression Standardized Residual], [Observed Cum Prob], [Expected Cum Prob], diagonal: true),
)

// ===================== STRANA 2: OTÁZKY =====================
#pagebreak()
#let otazka(pis, body, misto: 34pt) = block(breakable: false, above: 6pt, below: 0pt,
  grid(columns: (14pt, 1fr), [#pis)], [#body #v(misto)]))
#otazka("a")[Interpretujte koeficient korelace mezi cenou a nájezdem. Je nájezd vhodný jako vysvětlující proměnná v regresním modelu?]
#otazka("b")[Zapište rovnici navrženého regresního modelu.]
#otazka("c")[Dopočítejte testové kritérium t testu významnosti regresního koeficientu u proměnné nájezd. Má nájezd v modelu význam? Určete 95% interval spolehlivosti pro tento koeficient ($t_("0,975"; 144)$ = 1,977).]
#otazka("d")[Vypočítejte reziduální směrodatnou odchylku a testové kritérium F analýzy rozptylu.]
#otazka("e")[Zapište hypotézy analýzy rozptylu v regresi, rozhodněte o výsledku testu ($F_("0,95"; 3; 144)$ = 2,667) a výsledek interpretujte.]
#otazka("f")[Vypočítejte koeficient determinace a interpretujte jeho hodnotu.]
#otazka("g")[Uveďte předpoklady metody nejmenších čtverců pro odhad koeficientů regresního modelu.]
#otazka("h", misto: 48pt)[Posuďte podle výstupu splnění předpokladů metody nejmenších čtverců a vysvětlete proč.]
#otazka("i")[Odhadněte cenu auta, které je 6 let staré, má najeto 70 tis. km a výkon 110 kW.]
#otazka("j", misto: 4pt)[Autobazar sestavil ještě model 2, který navíc obsahuje výbavu (počet bodů) a počet předchozích majitelů. Který model lze doporučit? Rozhodnutí zdůvodněte.
#vystup(columns: (0.7fr, 1fr, 1fr, 1.3fr),
  [Model], [R], [R Square], [Adjusted R Square],
  [2], [,862], [,743], [,734],
)
#v(30pt)]

// ===================== STRANA 3: ŘEŠENÍ =====================
#pagebreak()
#set text(size: 8.6pt)
#show math.equation: set text(size: 8.8pt)
#head([Řešení cvičného testu 2], [$n$ = 148, $k$ = 3], legend(
  [#sw(tints.kor) $rho$ korelace], [#sw(tints.beta) $beta_j$ jeden koeficient], [#sw(tints.model) $beta_1, dots, beta_k$ celý model], [#sw(tints.rez) předpoklady MNČ],
  dopocitat, cist))
#grid(columns: (1fr, 1.25fr), column-gutter: 7pt,
  [
    #mini(columns: 6, [Model 1], [R], [R Square], [Adjusted R Square], [Std. Error of the Estimate], [Durbin-Watson],
      [], [,826], hc[,683], rc[,676], hc[63,952], rc[2,156])
    #mini(columns: 6, [ANOVA], [Sum of Squares], [df], [Mean Square], [F], [Sig.],
      [Regression], rc[1267723,176], hc[3], hc[422574,392], hc[103,324], rc[<,001],
      [Residual], rc[588932,249], hc[144], hc[4089,807], [], [],
      [Total], hc[1856655,425], rc[147], [], [], [])
  ],
  [
    #mini(columns: 8, [], [B], [Std. Error], [t], [Sig.], [Lower], [Upper], [VIF],
      [(Constant)], rc[388,029], [22,255], [17,436], [<,001], [344,041], [432,016], [],
      [stáří], rc[−16,432], [2,318], [−7,090], [<,001], [−21,013], [−11,851], rc[3,321],
      [nájezd], rc[−,125], rc[,179], hc[−,698], rc[,487], hc[−,479], hc[,229], rc[3,325],
      [výkon], rc[2,228], [,195], [11,405], [<,001], [1,842], [2,614], rc[1,004])
  ],
)
#q[Krok 0: $n$, $k$ a df.] $n$ = df Total + 1 = 147 + 1 = 148. Pod (Constant) jsou tři řádky, $k$ = 3 = df Regression. df Residual = 147 − 3 = 144, stejné df jako u kvantilu v zadání.

#columns(2, gutter: 7mm)[
#tbox(tints.kor, [a) Korelace ceny a nájezdu, vhodnost proměnné])[
  $r$ = −0,534: středně silný nepřímý lineární vztah. S rostoucím nájezdem cena klesá. Dvě hvězdičky znamenají, že korelační koeficient je významně nenulový na hladině 0,01. Korelace nájezdu se stářím je 0,836, tedy nad hranicí 0,8. Obě proměnné proto do modelu společně nepatří. Ponechá se stáří, protože s cenou koreluje silněji (−0,629). Nájezd jako další vysvětlující proměnná vedle stáří vhodný není.
]
#tbox(tints.beta, [b) Rovnice modelu])[
  $hat("cena")$ = 388,029 − 16,432 · stáří − 0,125 · nájezd + 2,228 · výkon. Každý další rok stáří sníží cenu v průměru o 16,432 tis. Kč při neměnných ostatních proměnných.
]
#tbox(tints.beta, [c) t-test a 95% interval pro nájezd])[
  $H_0: beta_2 = 0$, $H_1: beta_2 != 0$. $T$ = −0,125 ÷ 0,179 = −0,698. \
  Interval: 1,977 · 0,179 = 0,354; −0,125 $plus.minus$ 0,354 → (−0,479; 0,229). Interval obsahuje 0. \
  $abs(T)$ = 0,698 $<$ $t_("0,975"; 144)$ = 1,977 a Sig. = 0,487 $>$ 0,05 → $H_0$ nezamítáme. Koeficient není významně nenulový, nájezd nemá v modelu se stářím a výkonem význam.
]
#tbox(tints.model, [d) Reziduální směrodatná odchylka a F])[
  $MSE$ = 588 932,249 ÷ 144 = 4089,807; $s_e$ = $sqrt("4089,807")$ = 63,952 tis. Kč. \
  $MSM$ = 1 267 723,176 ÷ 3 = 422 574,392; $F$ = 422 574,392 ÷ 4089,807 = 103,324.
]
#tbox(tints.model, [e) Hypotézy analýzy rozptylu a rozhodnutí])[
  $H_0: beta_1 = beta_2 = beta_3 = 0$, $H_1$: aspoň jeden z koeficientů $beta_1, beta_2, beta_3$ je nenulový. \
  $F$ = 103,32 $>$ $F_("0,95"; 3; 144)$ = 2,667 a Sig. $<$ 0,001 → $H_0$ zamítáme. Aspoň jeden koeficient je významně nenulový a model vysvětluje významnou část rozptylu ceny. Významná ANOVA spolu s nevýznamným t-testem nájezdu ukazuje na multikolinearitu.
]
#tbox(tints.model, [f) Koeficient determinace])[
  $SST$ = 1 267 723,176 + 588 932,249 = 1 856 655,425. $R^2$ = 1 267 723,176 ÷ 1 856 655,425 = 0,683 (z R: 0,826² = 0,682). Model vysvětluje 68,3 % rozptylu ceny.
]

#colbreak()
#tbox(tints.rez, [g) Předpoklady MNČ])[
  + Rezidua mají normální rozdělení s nulovou střední hodnotou a konstantním rozptylem.
  + Rezidua jsou navzájem nezávislá.
  + Vysvětlující proměnné jsou navzájem nezávislé.
]
#tbox(tints.rez, [h) Splnění předpokladů podle výstupu])[
  - Normalita, Normal P-P Plot: body sledují diagonálu, mezi 0,25 a 0,5 leží mírně nad ní → normalita je přibližně splněna.
  - Konstantní rozptyl a nulová střední hodnota, Scatterplot: body tvoří vodorovný pás kolem 0 mezi −3 a 3 bez trychtýře a bez oblouku → splněno.
  - Nezávislost reziduí: Durbin-Watson = 2,156, kolem 2 → splněno.
  - Nezávislost vysvětlujících proměnných: VIF 3,321; 3,325 a 1,004 jsou pod 5, ale stáří a nájezd mají $r$ = 0,836, tedy nad 0,8 → předpoklad je porušen. Řešením je vyřadit nájezd, který s cenou koreluje slaběji.
]
#tbox(tints.beta, [i) Odhad ceny: 6 let, 70 tis. km, 110 kW])[
  $hat(y)$ = 388,029 − 16,432 · 6 − 0,125 · 70 + 2,228 · 110 = 388,029 − 98,592 − 8,750 + 245,080 = 525,77 tis. Kč.
]
#tbox(tints.model, [j) Model 2 s výbavou a počtem majitelů])[
  $R^2$ vzrostl z 0,683 na 0,743 a $R^2_"adj"$ vzrostl z 0,676 na 0,734. Doporučit lze model 2, protože má vyšší korigovaný index determinace. Přidané proměnné zlepšily model víc, než odpovídá ztrátě stupňů volnosti.
]
#sec[Čím se liší od testu 2025/26]
- V c) vychází opačné rozhodnutí: interval obsahuje 0 a $H_0$ se nezamítá.
- V a) a h) rozhoduje korelace dvou $X$ nad 0,8, i když VIF je pod 5.
- V j) vyhrává model s více proměnnými, protože má vyšší $R^2_"adj"$.
]
