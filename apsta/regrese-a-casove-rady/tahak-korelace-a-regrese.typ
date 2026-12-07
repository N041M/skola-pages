// Tahák: korelace, jednoduchá a vícerozměrná lineární regrese (APSTA, test 2). Kompilace: typst compile tahak-korelace-a-regrese.typ
// Strana 1: rozcestník úloh, rozhodnutí, dopočet výstupu SPSS a ověření předpokladů. Strana 2: vyřešený test 2 z roku 2025/26.
// Strany 3 a 4: vzorce k tématům 6 až 9, výsledky staršího testu 2, selftesty, ruční výpočty, kvantily a zpětné dopočty.
// Strana 5: varianty otázek a) až j) s jiným výsledkem nebo jiným zadáním.
#import "tahak-styl.typ": *
#show: tahak

// Odstín pole říká, o jakém parametru úloha je.
#let tints = (kor: barvy.modra, beta: barvy.zelena, model: barvy.zluta, rez: barvy.fialova)

// Zkratky součtů čtverců a průměrných čtverců z tabulky ANOVA.
#let SSM = $"SSM"$
#let SSE = $"SSE"$
#let SST = $"SST"$
#let MSM = $"MSM"$
#let MSE = $"MSE"$

// Ikony hustot. Modrá plocha je kritický obor, červená čára hodnota TK.
#let bell(mode, k: 1.96, tk: none, w: 30pt, h: 11pt) = {
  let n = 60
  let L = 3.5
  let xs = range(0, n + 1).map(i => -L + i * 2 * L / n)
  let X(x) = (x + L) / (2 * L) * w
  let P(x) = (X(x), h - 0.5pt - calc.exp(-x * x / 2) * (h - 2pt))
  let B(x) = (X(x), h - 0.5pt)
  box(width: w, height: h, baseline: 25%, {
    if mode == "two" or mode == "left" {
      place(polygon(fill: tailc, stroke: none, B(-L), ..xs.filter(x => x <= -k).map(P), P(-k), B(-k)))
    }
    if mode == "two" or mode == "right" {
      place(polygon(fill: tailc, stroke: none, B(k), P(k), ..xs.filter(x => x >= k).map(P), B(L)))
    }
    place(curve(stroke: 0.45pt + black, curve.move(P(xs.at(0))), ..xs.slice(1).map(x => curve.line(P(x)))))
    place(line(start: B(-L), end: B(L), stroke: 0.35pt + black))
    if tk != none {
      let t = calc.max(-L + 0.08, calc.min(L - 0.08, tk))
      place(line(start: (X(t), 0pt), end: (X(t), h), stroke: 1pt + red))
    }
  })
}
#let fcurve(k: 3.0, tk: none, w: 30pt, h: 11pt) = {
  // Kritická hodnota leží na 3,0 osy 0 až 5, TK se posune úměrně k ní.
  let n = 60
  let xs = range(0, n + 1).map(i => i * 5.0 / n)
  let g(x) = x * calc.exp(-x) / 0.3679
  let P(x) = (x / 5.0 * w, h - 0.5pt - g(x) * (h - 2pt))
  let B(x) = (x / 5.0 * w, h - 0.5pt)
  let kc = 3.0
  box(width: w, height: h, baseline: 25%, {
    place(polygon(fill: tailc, stroke: none, B(kc), P(kc), ..xs.filter(x => x >= kc).map(P), B(5.0)))
    place(curve(stroke: 0.45pt + black, curve.move(P(xs.at(0))), ..xs.slice(1).map(x => curve.line(P(x)))))
    place(line(start: B(0.0), end: B(5.0), stroke: 0.35pt + black))
    if tk != none {
      let t = calc.min(4.9, tk / k * kc)
      place(line(start: (t / 5.0 * w, 0pt), end: (t / 5.0 * w, h), stroke: 1pt + red))
    }
  })
}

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

#let leg = legend(
  [#sw(tints.kor) $rho$ korelace], [#sw(tints.beta) $beta_j$ jeden koeficient], [#sw(tints.model) $beta_1, dots, beta_k$ celý model], [#sw(tints.rez) předpoklady MNČ],
  dopocitat, cist,
  grid.cell(colspan: 2, [#box(fill: white, inset: (x: 1pt, y: 0.5pt), baseline: 25%, bell("two", w: 16pt, h: 8pt)) kritický obor $W$ (oblast zamítání)]))

// ===================== STRANA 1 =====================
#head([Korelace a regrese], [tahák APSTA, test 2, témata 6 až 9, časové řady jsou na samostatném taháku], leg)

#sec[1. Která úloha: podle otázky v zadání nebo podle tabulky SPSS]
#table(
  columns: (24mm, 44mm, 28mm, 52mm, 1fr),
  fill: (x, y) => if y == 0 { luma(225) },
  table.header([*Úloha*], [*Otázka v zadání, tabulka SPSS*], [*$H_0$ a $H_1$*], [*Vzorec, testové kritérium a rozdělení*], [*Rozhodnutí a odpověď*]),
  ..row(tints.kor, [*Korelační koeficient* \ test $rho = 0$],
    [„Interpretujte koeficient korelace“, „vhodnost proměnné v modelu“. Correlations: Pearson Correlation, Sig., hvězdičky.],
    [$H_0: rho = 0$ \ $H_1: rho != 0$],
    [$ r = Q(x, y) / sqrt(Q(x) Q(y)) $ $ T = (r sqrt(n - 2)) / sqrt(1 - r^2) tilde.op t(n - 2) $],
    [Znaménko = směr, $abs(r)$ = síla: do 0,3 slabý, 0,3 až 0,7 střední, nad 0,7 silný. \*\* = Sig. $<$ 0,01. Proměnná je vhodná, když silně koreluje s $Y$ a s ostatními $X$ má $abs(r)$ pod 0,8.]),
  ..row(tints.beta, [*Rovnice a odhad* \ koeficienty $b_j$],
    [„Zapište rovnici modelu“, „Odhadněte …“. Coefficients, sloupec B, (Constant) je $b_0$.],
    [],
    [$ hat(y) = b_0 + b_1 x_1 + dots + b_k x_k, quad e = y - hat(y) $],
    [$b_j$: o kolik se v průměru změní $Y$, když $X_j$ vzroste o 1 jednotku a ostatní proměnné se nemění. Odhad se píše s jednotkou $Y$ ze zadání.]),
  ..row(tints.beta, [*t-test koeficientu* \ a interval spolehlivosti],
    [„Dopočítejte t“, „Má proměnná v modelu význam?“, „95% interval“. Coefficients, řádek proměnné.],
    [$H_0: beta_j = 0$ \ $H_1: beta_j != 0$],
    [$ T = b_j / s(b_j) tilde.op t(n - k - 1) $ $ b_j plus.minus t_(1 - alpha\/2; n - k - 1) dot.c s(b_j) $],
    [Proměnná má význam, když $abs(T) >$ KH, Sig. $<= alpha$ nebo interval neobsahuje 0. Všechna tři pravidla dají stejný závěr.]),
  ..row(tints.model, [*F-test, analýza rozptylu* \ model jako celek],
    [„Zapište hypotézy analýzy rozptylu“, „Vypočítejte F“. Tabulka ANOVA.],
    [$H_0$: \ $beta_1 = dots = beta_k = 0$ \ $H_1$: aspoň jeden $beta_j != 0$],
    [$ F = MSM / MSE tilde.op F(k; n - k - 1) $ Dopočty v oddílu 3.],
    [Sig. $<= alpha$ → $H_0$ zamítáme, model vysvětluje významnou část rozptylu $Y$. $beta_0$ v hypotéze není. Pro $k$ = 1 je $H_0: beta_1 = 0$ a $F = T^2$.]),
  ..row(tints.model, [*Determinace, $s_e$, volba modelu*],
    [„Vypočítejte koeficient determinace“, „reziduální směrodatnou odchylku“, „Který model doporučit?“ Model Summary.],
    [],
    [$ R^2 = SSM / SST = 1 - SSE / SST, quad s_e = sqrt(MSE) $ $ R^2_"adj" = 1 - (1 - R^2) (n - 1) / (n - k - 1) $],
    [$R^2$ · 100 = procento rozptylu $Y$ vysvětlené modelem. Doporučí se model s vyšším $R^2_"adj"$, při shodě model s méně proměnnými.]),
  ..row(tints.rez, [*Předpoklady MNČ*],
    [„Uveďte předpoklady MNČ“, „Posuďte jejich splnění“. Normal P-P Plot, Histogram, Scatterplot, Durbin-Watson, VIF.],
    [],
    [1. $epsilon tilde.op N(0, sigma_epsilon^2)$: normalita, nulová střední hodnota, konstantní rozptyl. 2. Rezidua jsou navzájem nezávislá. 3. $X$ jsou navzájem nezávislé.],
    [Každý předpoklad zvlášť: graf nebo číslo a verdikt, viz oddíl 4.]),
  ..row(tints.rez, [*Durbin-Watsonův test* \ autokorelace reziduí],
    [Model Summary, sloupec Durbin-Watson. Meze $d_L$, $d_U$ v zadání.],
    [$H_0$: rezidua jsou nekorelovaná \ $H_1$: kladná autokorelace],
    [$ d = (sum_(t=2)^n (e_t - e_(t-1))^2) / (sum_(t=1)^n e_t^2), quad 0 <= d <= 4 $],
    [$d < d_L$ → $H_0$ zamítáme. $d_U <= d <= 4 - d_U$ → nezamítáme. Bez mezí: $d$ kolem 2 je v pořádku.]),
  ..row(tints.rez, [*Multikolinearita*],
    [Coefficients: Tolerance, VIF. Correlations mezi $X$. Vlastní čísla v zadání.],
    [],
    [$ "TOL"_j = 1 - R^2_(X_j), quad "VIF"_j = 1 / "TOL"_j $ podmíněnost $sqrt(lambda_max \/ lambda_min)$],
    [Problém: VIF $>$ 5, TOL $<$ 0,2, $abs(r)$ dvou $X$ $>$ 0,8 nebo podmíněnost $>$ 30. Silně korelované $X$ se do modelu nezahrnují společně.]),
)

#grid(columns: (1fr, 1fr, 1fr), column-gutter: 7pt,
  [
#sec[2. Rozhodnutí o $H_0$]
Zamítnutí $H_0$ říká, že korelace, koeficient nebo model jsou statisticky významné. Tři pravidla dávají stejný závěr:
- $abs(T) >$ KH, kde KH je kvantil z tabulky nebo ze zadání,
- Sig. $<= alpha$ (Sig. je hodnota $p$),
- interval spolehlivosti neobsahuje 0 (obě meze mají stejné znaménko).
#table(columns: (auto, auto, 1fr), fill: (x, y) => if y == 0 { luma(225) }, inset: (x: 1.8pt, y: 1.5pt),
  [*Test*], [*$W$*], [*KH*],
  table.cell(fill: tints.kor.at(0))[korelace $rho = 0$], [#bell("two", w: 24pt, h: 9pt)], [$t_(1 - alpha\/2; n - 2)$],
  table.cell(fill: tints.beta.at(0))[koeficient $beta_j$], [#bell("two", w: 24pt, h: 9pt)], [$t_(1 - alpha\/2; n - k - 1)$],
  table.cell(fill: tints.model.at(0))[F-test ANOVA], [#fcurve(w: 24pt, h: 9pt)], [$F_(1 - alpha; k; n - k - 1)$, pravostranný],
  table.cell(fill: tints.rez.at(0))[Durbin-Watson], [], [$d < d_L$ → kladná autokorelace],
)
*Kvantily $t_("0,975"; "df")$* (oboustranný test, $alpha$ = 0,05):
#table(columns: (auto,) + (1fr,) * 8, align: center, inset: (x: 1pt, y: 1.5pt), fill: (x, y) => if x == 0 { luma(225) },
  [df], [10], [20], [22], [30], [60], [100], [120], [∞],
  [$t$], [2,228], [2,086], [2,074], [2,042], [2,000], [1,984], [1,980], [1,960],
)
df = $n - k - 1$, u testu korelace $n - 2$. F-test: $"df"_1 = k$ (čitatel), $"df"_2 = n - k - 1$ (jmenovatel), kvantil 0,95. \
Sig. „,000“ nebo „$<$ ,001“ znamená $p <$ 0,001. Zápis 2,15E-27 je 2,15 · $10^(-27)$. Další df a kvantily $F$ jsou v oddílu Kvantily na 4. straně.
  ],
  [
#sec[3. Dopočet vynechaných hodnot]
*Nejdřív $n$, $k$ a df:*
- $n$ = df Total + 1.
- $k$ = počet řádků pod (Constant) v Coefficients = počet proměnných v řádku Predictors = df Regression.
- df Residual = $n - k - 1$. Kvantil $t_("0,975"; "df")$ v zadání má stejné df.
#block(above: 2.5pt, below: 2.5pt, table(columns: (1fr, auto, auto, auto, 1fr), fill: (x, y) => if y == 0 { luma(225) }, inset: (x: 1.8pt, y: 1.3pt),
  [*ANOVA*], [*SS*], [*df*], [*MS*], [*F*],
  [Regression], [$SSM$], [$k$], hc[$MSM$], hc[$F$],
  [Residual], [$SSE$], [$n - k - 1$], hc[$MSE$], [],
  [Total], hc[$SST$], [$n - 1$], [], [],
))
$SST = SSM + SSE$ a df se sčítají stejně, chybějící řádek se dopočte odečtením. MS = SS ÷ df v témže řádku: $MSM = SSM div k$, $MSE = SSE div (n - k - 1)$, $F = MSM div MSE$.
#mini(columns: (1fr,) * 4, [R], [R Square], [Adjusted R Square], [Std. Error of the Estimate],
  [$R$], hc[$R^2$], hc[$R^2_"adj"$], hc[$s_e$])
#mini(columns: (auto,) + (1fr,) * 5, [Coefficients], [B], [Std. Error], [t], [Lower], [Upper],
  [řádek $j$], [$b_j$], [$s(b_j)$], hc[$T$], hc[dolní], hc[horní])
Vzorce pro $R^2$, $R^2_"adj"$ a $s_e$ jsou v oddílu 1. $T$ = B ÷ Std. Error, meze = B $plus.minus$ $t_(1 - alpha\/2; n - k - 1)$ · Std. Error, B je střed intervalu.
  ],
  [
#sec[4. Ověření předpokladů z výstupu]
#table(columns: (0.85fr, 1fr, 1.3fr), fill: (x, y) => if y == 0 { luma(225) }, inset: (x: 1.8pt, y: 1.4pt),
  [*Kde*], [*Splněno*], [*Porušeno*],
  [Normal P-P Plot], [body na diagonále], [soustavný odklon od diagonály → rezidua nejsou normální],
  [Histogram reziduí], [zvonovitý, souměrný kolem 0], [šikmý nebo s více vrcholy],
  [Scatterplot reziduí], [náhodný mrak ve vodorovném pásu kolem 0], [trychtýř → nekonstantní rozptyl; oblouk nebo body převážně na jedné straně nuly → nenulová střední hodnota, vztah není lineární],
  [Durbin-Watson], [kolem 2], [u 0 kladná, u 4 záporná autokorelace],
  [VIF, Tolerance, Correlations], [VIF pod 5, TOL nad 0,2, $abs(r)$ dvou $X$ pod 0,8], [jinak multikolinearita],
)
#v(2pt)
#grid(columns: (1fr,) * 5, column-gutter: 2pt,
  ico(cloud("band", zero: true, w: 30pt, h: 23pt), [v pořádku]), ico(cloud("funnel", zero: true, w: 30pt, h: 23pt), [trychtýř]), ico(cloud("arc", zero: true, w: 30pt, h: 23pt), [oblouk]),
  ico(pp(false, w: 23pt, h: 23pt), [P-P v pořádku]), ico(pp(true, w: 23pt, h: 23pt), [P-P odklon]),
)
  ],
)

#warn[Časté chyby][#grid(columns: (1fr, 1fr, 1fr), column-gutter: 7pt,
  [
- Hypotézy o $r$ nebo $b$ místo o $rho$ a $beta$. Koeficient $beta_0$ v $H_0$ ANOVY.
- Reziduum s opačným znaménkem ($hat(y) - y$).
- df Regression = $k$, ne $k + 1$. $n$ = df Total + 1, ne df Total.
- $F$ z podílu SS místo z podílu MS.
  ],
  [
- $s_e = sqrt(MSE)$, ne $MSE$ a ne $sqrt(SSE)$.
- Interval spolehlivosti s kvantilem 1,96 místo $t_(1-alpha\/2; n-k-1)$.
- Sig. „,000“ znamená $p <$ 0,001, ne nulu.
  ],
  [
- $R^2$ vyložené jako procento hodnot nebo vztažené k nezávisle proměnné.
- Z nezamítnutí $H_0: rho = 0$ neplyne nezávislost, jen neprokázaný lineární vztah.
- Odhad bez jednotky nebo s jinou jednotkou, než má $Y$ v zadání (\$ za m², ne Kč).
  ],
)]

// ===================== STRANA 2 =====================
#pagebreak()
#set text(size: 9.6pt)
#show math.equation: set text(size: 9.8pt)
#head([Vyřešený test 2 (2025/26)], [vynechané hodnoty dopočtené], leg)
Realitní kancelář odhaduje cenu za m² bytu ($Y$, v \$) podle stáří (roky), vzdálenosti nejbližší stanice hromadné dopravy (metry) a počtu obchodů v docházkové vzdálenosti. Hladina významnosti 5 %, $t_("0,975"; 305)$ = 1,968.
#grid(columns: (1fr, 1.3fr), column-gutter: 7pt,
  [
    #mini(columns: 5, [Correlations], [cena], [stáří], [doprava], [obchody],
      [cena za m²], [1], [−,221\*\*], rc[−,701\*\*], [,606\*\*],
      [stáří], [−,221\*\*], [1], [,037], [,022],
      [vzdálenost dopravy], rc[−,701\*\*], [,037], [1], rc[−,610\*\*],
      [počet obchodů], [,606\*\*], [,022], rc[−,610\*\*], [1])
    #mini(columns: 5, [R], [R Square], [Adjusted R Square], [Std. Error of the Estimate], [Durbin-Watson],
      [,765], hc[,586], rc[,582], hc[878,95], rc[1,961])
    #mini(columns: 4, [Model 2], [R], [R Square], [Adjusted R Square],
      [2 proměnné navíc], [,768], [,589], rc[,581])
  ],
  [
    #mini(columns: 6, [ANOVA], [Sum of Squares], [df], [Mean Square], [F], [Sig.],
      [Regression], rc[333 073 768], hc[3], hc[111 024 589], hc[143,71], rc[$<$ ,001],
      [Residual], rc[235 626 978], hc[305], hc[772 547,5], [], [],
      [Total], hc[568 700 746], rc[308], [], [], [])
    #mini(columns: 9, [], [B], [Std. Error], [Beta], [t], [Sig.], [Lower], [Upper], [VIF],
      [(Constant)], rc[4671,775], [155,705], [], [30,004], [$<$ ,001], [4365,382], [4978,167], [],
      [stáří], rc[−25,327], [4,489], [−,208], [−5,642], [$<$ ,001], [−34,161], [−16,493], rc[1,005],
      [vzdálenost dopravy], rc[−,571], [,052], [−,511], [−10,965], [$<$ ,001], [−,673], [−,468], rc[1,598],
      [počet obchodů], rc[139,462], rc[21,682], [,300], hc[6,432], rc[$<$ ,001], hc[96,792], hc[182,132], rc[1,596])
  ],
)

#columns(2, gutter: 7mm)[
#q[Krok 0: $n$, $k$ a df.] $n$ = df Total + 1 = 308 + 1 = 309. Pod (Constant) jsou tři řádky, tedy $k$ = 3 = df Regression. df Residual = 308 − 3 = 305, stejné df jako u kvantilu v zadání.

#tbox(tints.kor, [a) Korelace ceny a vzdálenosti dopravy, vhodnost proměnné])[
  $r$ = −0,701: silný nepřímý lineární vztah. S rostoucí vzdáleností od stanice cena za m² klesá. Dvě hvězdičky: korelační koeficient je významně nenulový na hladině 0,01. Proměnná je vhodná jako vysvětlující: s cenou koreluje nejsilněji ze tří proměnných a s ostatními $X$ má $abs(r)$ nejvýše 0,610 (s počtem obchodů), tedy pod 0,8.
]
#tbox(tints.beta, [b) Rovnice modelu])[
  Sloupec B: $hat("cena")$ = 4671,775 − 25,327 · stáří − 0,571 · vzdálenost + 139,462 · obchody. Výklad: každý další rok stáří sníží cenu v průměru o 25,327 \$ za m² při neměnných ostatních proměnných.
]
#tbox(tints.beta, [c) t-test a 95% interval pro počet obchodů])[
  $H_0: beta_3 = 0$, $H_1: beta_3 != 0$. $T$ = 139,462 ÷ 21,682 = 6,432. \
  Interval: 1,968 · 21,682 = 42,670; 139,462 $plus.minus$ 42,670 → (96,792; 182,132). Interval neobsahuje 0.
  #verdict(bell("two", k: 1.968, tk: 6.432, w: 40pt, h: 13pt))[$abs(T)$ = 6,432 $>$ $t_("0,975"; 305)$ = 1,968 a Sig. $<$ 0,001 → $H_0$ zamítáme. Počet obchodů má v modelu význam.]
]
#tbox(tints.model, [d) Reziduální směrodatná odchylka a F])[
  $MSE$ = 235 626 978 ÷ 305 = 772 547,5; $s_e$ = $sqrt("772 547,5")$ = 878,95 \$ za m². \
  $MSM$ = 333 073 768 ÷ 3 = 111 024 589,3; $F$ = 111 024 589,3 ÷ 772 547,5 = 143,71.
]
#tbox(tints.model, [e) Hypotézy analýzy rozptylu a rozhodnutí])[
  $H_0: beta_1 = beta_2 = beta_3 = 0$, $H_1$: aspoň jeden z koeficientů $beta_1, beta_2, beta_3$ je nenulový.
  #verdict(fcurve(k: 2.634, tk: 143.71, w: 40pt, h: 13pt))[$F$ = 143,71 $>$ $F_("0,95"; 3; 305)$ = 2,63 a Sig. $<$ 0,001 → $H_0$ zamítáme. Aspoň jeden koeficient je významně nenulový, model vysvětluje významnou část rozptylu ceny a je vhodný.]
]
#tbox(tints.model, [f) Koeficient determinace])[
  $SST$ = 333 073 768 + 235 626 978 = 568 700 746. $R^2$ = 333 073 768 ÷ 568 700 746 = 0,586 (z R: 0,765² = 0,585). Model vysvětluje 58,6 % rozptylu ceny za m².
]

#colbreak()
#tbox(tints.rez, [g) Předpoklady MNČ])[
  + Rezidua mají normální rozdělení s nulovou střední hodnotou a konstantním rozptylem.
  + Rezidua jsou navzájem nezávislá.
  + Vysvětlující proměnné jsou navzájem nezávislé.
]
#tbox(tints.rez, [h) Splnění předpokladů podle výstupu])[
  Grafy se posuzují od oka. Oficiální řešení tohoto testu k dispozici není.
  - Normalita, Normal P-P Plot: body sledují diagonálu, mezi 0,35 a 0,85 ale leží soustavně pod ní. Normalita je splněna jen přibližně.
  - Konstantní rozptyl, Scatterplot: většina bodů leží ve vodorovném pásu od −2 do 2 bez trychtýře → rozptyl je přibližně konstantní. Body vlevo (predikce −3 až −2) leží převážně nad nulou, model tam cenu podhodnocuje.
  - Nezávislost reziduí: Durbin-Watson = 1,961, kolem 2 → splněno.
  - Nezávislost vysvětlujících proměnných: VIF 1,005; 1,598 a 1,596 jsou pod 5, nejsilnější korelace dvou $X$ je −0,610, pod 0,8 → splněno.
]
#tbox(tints.beta, [i) Odhad ceny: stáří 20 let, 300 m, 4 obchody])[
  $hat(y)$ = 4671,775 − 25,327 · 20 − 0,571 · 300 + 139,462 · 4 = 4671,775 − 506,540 − 171,300 + 557,848 = 4551,78 \$ za m².
]
#tbox(tints.model, [j) Model 2 se dvěma proměnnými navíc])[
  $R^2$ vzrostl z 0,586 na 0,589, protože přidáním proměnných nikdy neklesne. $R^2_"adj"$ klesl z 0,582 na 0,581. Doporučit lze model 1: má vyšší korigovaný index determinace a méně proměnných.
]
#sec[Šablony odpovědí]
- *Korelace:* „Mezi veličinami je (slabý, středně silný, silný) (přímý, nepřímý) lineární vztah. S růstem … (roste, klesá) …“
- *Koeficient:* „Zvýší-li se … o 1 jednotku, změní se … v průměru o $b_j$ jednotek při neměnných ostatních proměnných.“
- *t-test:* „$H_0: beta_j = 0$ zamítáme na hladině 0,05, koeficient je významně nenulový, proměnná má v modelu význam.“
- *ANOVA:* „$H_0$ zamítáme, alespoň jeden koeficient je významně nenulový, model je vhodný.“
- *Determinace:* „Model vysvětluje … % rozptylu závisle proměnné.“
- *Volba modelu:* „Doporučit lze model s vyšším korigovaným indexem determinace.“
]

// ===================== STRANA 3 A DALŠÍ =====================
#pagebreak()
#set text(size: 8pt)
#show math.equation: set text(size: 8.2pt)
#head([Vzorce a pojmy], [témata 6 až 9], leg)

#columns(3, gutter: 7pt)[

#sec[Značení]
#table(columns: (auto, auto, 1fr), fill: (x, y) => if y == 0 { luma(225) },
  [*Populace*], [*Výběr*], [*Název*],
  [$rho$], [$r$], [korelační koeficient],
  [$sigma_(x y)$], [$s_(x y)$], [kovariance],
  [$beta_0$], [$b_0$], [absolutní člen (Constant)],
  [$beta_1, dots, beta_k$], [$b_1, dots, b_k$], [regresní koeficienty],
  [$epsilon$], [$e$], [náhodná složka, reziduum],
  [$sigma_epsilon$], [$s_e$], [reziduální směrodatná odchylka],
)
$Y$ závisle proměnná (vysvětlovaná), $X$ nezávisle proměnná (vysvětlující), $hat(y)$ hodnota vypočtená modelem, $n$ počet pozorování, $k$ počet vysvětlujících proměnných, $p$ hodnota p (sloupec Sig. nebo p-value). Hypotézy se píší o řeckém parametru ($rho$, $beta$), nikdy o $r$ nebo $b$.

#sec[Kovariance a korelační koeficient (téma 6)]
#f[$ s_(x y) = 1/(n-1) sum (x_i - overline(x))(y_i - overline(y)), quad r = s_(x y) / (s_x s_y) $]
#table(columns: (1fr, auto, auto), align: (x, y) => if x == 0 { left } else { center }, fill: (x, y) => if y == 0 { luma(225) },
  [*Tvrzení*], [*Kovariance*], [*Korelační koef.*],
  [míra lineárního vztahu], [ano], [ano],
  [znaménko = směr vztahu], [ano], [ano],
  [hodnota = síla vztahu], [ne], [ano],
  [závisí na jednotkách], [ano], [ne],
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

#tbox(tints.kor, [Test nulovosti korelačního koeficientu])[
  $H_0: rho = 0$ (veličiny jsou nekorelované), $H_1: rho != 0$
  #f[$ T = (r sqrt(n-2)) / sqrt(1 - r^2) tilde.op t(n-2) $]
  $W$: $abs(T) > t_(1-alpha\/2; n-2)$, nebo Sig. $<= alpha$. \
  *Zamítnutí:* korelační koeficient je významně nenulový, mezi veličinami je lineární vztah. \
  *Nezamítnutí:* nelze zamítnout, že veličiny jsou nekorelované. Výběrové $r$ se od nuly liší jen náhodně. \
  *Příklad* ($r$ = 0,654, $n$ = 100, $alpha$ = 0,05): $sqrt(98)$ = 9,8995; $sqrt(1 - "0,654"^2)$ = $sqrt("0,5723")$ = 0,7565; $T$ = 0,654 · 9,8995 ÷ 0,7565 = 8,558 $> t_("0,975"; 98)$ = 1,984 → $H_0$ zamítáme. \
  SPSS Correlations: Sig. (2-tailed) = $p$. Hvězdička \* značí Sig. $<$ 0,05, dvě hvězdičky \*\* Sig. $<$ 0,01. V jednoduché regresi vyjde stejné $T$ jako u t-testu koeficientu $beta_1$.
]

#sec[Jednoduchá lineární regrese (témata 7 a 8)]
#f[$ Y = beta_0 + beta_1 X + epsilon $ $ y_i = b_0 + b_1 x_i + e_i, quad hat(y)_i = b_0 + b_1 x_i $]
- Model popisuje lineární závislost $Y$ (závisle proměnná) na $X$ (nezávisle proměnná). Opačně to neplatí.
- $b_0$: průsečík přímky se svislou osou, hodnota $hat(y)$ pro $x$ = 0.
- $b_1$: směrnice přímky. Očekávaný počet jednotek, o kolik se změní $Y$, když se $X$ zvětší o 1 jednotku. Má vždy stejné znaménko jako $r$.
- Reziduum $e_i = y_i - hat(y)_i$ (pozorovaná minus vypočtená hodnota). Odchylka $hat(y)_i - overline(y)$ reziduum není.
#sh([Metoda nejmenších čtverců (MNČ)])
Minimalizuje součet čtverců odchylek pozorovaných hodnot $Y$ od hodnot vypočtených modelem, $sum (y_i - hat(y)_i)^2 = sum e_i^2$. Celkový součet čtverců se neminimalizuje, ten je dán daty.
#f[$ b_1 = s_(x y) / s_x^2 = r s_y / s_x, quad b_0 = overline(y) - b_1 overline(x) $]
Přímka vždy prochází bodem $(overline(x), overline(y))$. Součet reziduí je 0. \
*Ruční výpočet ze součtů čtverců:* $Q(x) = sum (x_i - overline(x))^2$, $Q(y) = sum (y_i - overline(y))^2$, $Q(x, y) = sum (x_i - overline(x))(y_i - overline(y))$, $Q(e) = sum e_i^2$. Ze zadaného rozptylu: $Q(x) = (n - 1) s_x^2$.
#f[$ r = Q(x, y) / sqrt(Q(x) Q(y)), quad b_1 = Q(x, y) / Q(x) $ $ s_e = sqrt(Q(e) / (n - 2)), quad s(b_1) = s_e / sqrt(Q(x)) $ $ SSM = b_1 Q(x, y), quad SST = Q(y), quad SSE = Q(e) $]
*Rovnice z grafu:* $b_0$ se odečte na svislé ose v $x$ = 0, $b_1 = Delta y \/ Delta x$ ze dvou bodů přímky. Přímka z bodu (0; 10) do bodu (8; 50): $b_1$ = 40 ÷ 8 = 5, rovnice $y_i = 10 + 5 x_i + e_i$. Klesající přímka má $b_1 < 0$.

#sh([Rozklad součtu čtverců a tabulka ANOVA])
#f[$ underbrace(sum (y_i - overline(y))^2, "Total") = underbrace(sum (hat(y)_i - overline(y))^2, "Regression") + underbrace(sum (y_i - hat(y)_i)^2, "Residual") $]
- Regression = model (M), Residual = rezidua neboli chyba (E), Total = celkem (T). MS = SS ÷ df v každém řádku, dopočty v oddílu 3 na první straně.
- Jednoduchá regrese: $k$ = 1, df = 1 a $n - 2$.
- Reziduální směrodatná odchylka $s_e = sqrt(MSE)$. SPSS Model Summary: Std. Error of the Estimate. Je to typická chyba odhadu v jednotkách $Y$.
#tbox(tints.model, [ANOVA v jednoduché regresi])[
  $H_0: beta_1 = 0$, $H_1: beta_1 != 0$. Je to stejná hypotéza jako u t-testu koeficientu $beta_1$ a platí $F = T^2$. \
  *Zamítnutí:* lineární regresní model je vhodný. *Nezamítnutí:* lineární regresní model není vhodný.
]
#tbox(tints.model, [Koeficient (index) determinace])[
  #f[$ R^2 = SSM / SST = 1 - SSE / SST, quad 0 <= R^2 <= 1 $]
  $R^2$ · 100 = procento rozptylu (variability) závisle proměnné vysvětlené různými hodnotami nezávisle proměnné a modelem. Nejde o procento hodnot a nejde o rozptyl nezávisle proměnné. V jednoduché regresi $R^2 = r^2$ ($r$ = 0,8 → $R^2$ = 0,64) a $R = abs(r)$.
]

#tbox(tints.beta, [t-test regresního koeficientu a interval spolehlivosti])[
  $H_0: beta_j = 0$, $H_1: beta_j != 0$, pro každý řádek tabulky Coefficients včetně Constant ($beta_0$).
  #f[$ T = b_j / s(b_j) tilde.op t(n - k - 1) $ $ b_j plus.minus t_(1-alpha\/2; n-k-1) dot.c s(b_j) $]
  $s(b_j)$ = sloupec Std. Error. Koeficient je významně nenulový, když Sig. $<= alpha$, $abs(T) > t_(1-alpha\/2; n-k-1)$ nebo interval spolehlivosti neobsahuje 0. Všechna tři pravidla dávají stejný závěr.
]

#sh([Intervaly kolem regresní přímky])
Interval spolehlivosti střední hodnoty $Y$ pro $x_0$:
#f[$ hat(y)_0 plus.minus t dot.c s_e sqrt(1/n + (x_0 - overline(x))^2 / Q(x)) $]
#block(breakable: false)[Predikční interval individuální hodnoty $Y$ pro $x_0$:
#f[$ hat(y)_0 plus.minus t dot.c s_e sqrt(1 + 1/n + (x_0 - overline(x))^2 / Q(x)) $]]
- Predikční interval individuální hodnoty je vždy širší než interval spolehlivosti střední hodnoty.
- Oba jsou nejužší pro $x_0 = overline(x)$. Predikce jsou spolehlivější pro hodnoty $X$ blízké průměru.

#sec[Vícerozměrná lineární regrese (téma 9)]
#f[$ Y = beta_0 + beta_1 X_1 + beta_2 X_2 + dots + beta_k X_k + epsilon $]
- Jedna závisle proměnná a několik nezávisle proměnných. Se dvěma vysvětlujícími proměnnými je to rovnice roviny.
- $b_j$: o kolik se v průměru změní $Y$, když $X_j$ vzroste o 1 jednotku a ostatní proměnné se nemění.
- Standardized Coefficients Beta nezávisí na jednotkách. Proměnná s největším $abs("Beta")$ má v modelu nejsilnější vliv.
- Odhad: dosadit hodnoty do rovnice. Reziduum = skutečná hodnota − odhadnutá hodnota.

#tbox(tints.model, [ANOVA ve vícerozměrné regresi])[
  $H_0: beta_1 = beta_2 = dots = beta_k = 0$. Koeficient $beta_0$ v hypotéze není. \
  $H_1$: alespoň jeden z koeficientů $beta_1, dots, beta_k$ je nenulový.
  #f[$ F = MSM / MSE = (R^2 \/ k) / ((1 - R^2) \/ (n - k - 1)) $]
  $F tilde.op F(k, n - k - 1)$, $W$: $F > F_(1-alpha; k; n-k-1)$, nebo Sig. $<= alpha$. \
  Po zamítnutí $H_0$ platí všechna tato tvrzení: alespoň jeden koeficient u nezávisle proměnných je významně nenulový, model vysvětlí významnou část rozptylu závisle proměnné, index determinace je významně nenulový. Které proměnné jsou významné, ukáží t-testy.
]
#tbox(tints.model, [Index determinace a korigovaný index])[
  #f[$ R^2_"adj" = 1 - (1 - R^2) (n - 1) / (n - k - 1) $]
  - $R = sqrt(R^2)$ je korelace mezi $y$ a $hat(y)$. $R^2$ není druhá mocnina korelace mezi vysvětlujícími proměnnými.
  - Přidání proměnné $R^2$ nikdy nesníží, ani když je nevýznamná.
  - $R^2_"adj" <= R^2$ vždy. Přidání nevýznamné proměnné může $R^2_"adj"$ snížit.
  - Model s nejvíce proměnnými nemá $R^2_"adj"$ nejvyšší automaticky. Modely se porovnávají podle $R^2_"adj"$ a při podobné hodnotě se volí ten s méně proměnnými.
]

#tbox(tints.rez, [Předpoklady MNČ])[
  + Rezidua mají normální rozdělení s nulovou střední hodnotou a konstantním rozptylem, $epsilon tilde.op N(0, sigma_epsilon^2)$. Konstantní rozptyl se nazývá homoskedasticita.
  + Rezidua jsou navzájem nezávislá (nekorelovaná).
  + Vysvětlující proměnné jsou navzájem nezávislé. Platí pro vícerozměrný model.
  Multikolinearita (závislost mezi vysvětlujícími proměnnými) a heteroskedasticita (nekonstantní rozptyl reziduí) jsou porušení předpokladů. Nezávislost $X$ na $Y$ předpokladem není.
]

#sh([Výběr proměnných z korelační matice])
- Řádek $Y$: silná korelace $X$ s $Y$ → vhodná vysvětlující proměnná. Slabá korelace s $Y$ → nevhodná.
- Ostatní pole: dvě $X$ silně korelované mezi sebou (hranice $abs(r) >$ 0,8, v selftestu 0,898) → nezahrnovat obě společně.
- Kladné $r(X, Y)$: růst $X$ je spojen s růstem $Y$.
#tbox(tints.rez, [Multikolinearita])[
  Závislost mezi vysvětlujícími proměnnými. SPSS Coefficients: sloupce Tolerance a VIF.
  #f[$ "TOL"_j = 1 - R^2_(X_j), quad "VIF"_j = 1 / "TOL"_j $ $ "podmíněnost" = sqrt(lambda_max \/ lambda_min) $]
  $R^2_(X_j)$ je index determinace regrese $X_j$ na ostatních vysvětlujících proměnných. Vlastní čísla $lambda$ matice $X^T X$ jsou v zadání, hodnota blízko 0 ukazuje na multikolinearitu. Další příznak: ANOVA je významná, ale dílčí t-testy koeficientů významné nejsou. \
  *Problém:* VIF $>$ 5, TOL $<$ 0,2, $abs(r)$ dvou vysvětlujících proměnných $>$ 0,8 nebo podmíněnost $>$ 30.
]
#tbox(tints.rez, [Durbin-Watsonův test autokorelace reziduí])[
  $H_0$: rezidua jsou nekorelovaná. $H_1$: rezidua mají kladnou autokorelaci.
  #f[$ d = (sum_(t=2)^n (e_t - e_(t-1))^2) / (sum_(t=1)^n e_t^2), quad 0 <= d <= 4 $]
  - $d < d_L$ → $H_0$ zamítáme, kladná autokorelace.
  - $d_U <= d <= 4 - d_U$ → $H_0$ nezamítáme, rezidua jsou nekorelovaná ($d$ kolem 2).
  - $d > 4 - d_L$ → záporná autokorelace.
  - Mezi $d_L$ a $d_U$ a mezi $4 - d_U$ a $4 - d_L$ test nerozhodne.
  Meze $d_L$ a $d_U$ jsou v zadání. *Příklad:* $d$ = 0,848, $d_L$ = 1,438, $d_U$ = 1,799: 0,848 $<$ 1,438 → kladná autokorelace.
]

#sec[Starší test 2: stejné otázky, jiná čísla]
$n$ = 326 (df Total 325), $k$ = 3, df Residual = 322, $t_("0,975"; 322)$ = 1,967.
#table(columns: (auto, 1fr), fill: (x, y) => if calc.odd(y) { zebra },
  [a) korelace], [$r$ = −0,697\*\*: středně silný až silný nepřímý vztah, s cenou nejsilnější. S obchody −0,599, pod 0,8 → vhodná],
  [b) rovnice], [$hat(y)$ = 4486,914 − 29,659 · stáří − 0,543 · vzdálenost + 180,003 · obchody],
  [c) t a interval], [$T$ = 180,003 ÷ 21,067 = #strong[8,544] $>$ 1,967; 180,003 $plus.minus$ 41,439 → #strong[(138,564; 221,442)]],
  [d) $s_e$ a $F$], [$MSE$ = 248 815 969 ÷ 322 = 772 720,4; $s_e$ = #strong[879,05]\; $F$ = 133 203 098 ÷ 772 720,4 = #strong[172,38]],
  [e) ANOVA], [Sig. $<$ 0,001 → $H_0: beta_1 = beta_2 = beta_3 = 0$ zamítáme],
  [f) $R^2$], [399 609 294 ÷ 648 425 263 = #strong[0,616] → 61,6 % rozptylu ceny],
  [h) předpoklady], [DW = 2,024; VIF 1,010; 1,568; 1,575; nejsilnější $abs(r)$ dvou $X$ je 0,599 → splněno],
  [i) odhad], [4486,914 − 593,180 − 162,900 + 720,012 = #strong[4450,85]],
  [j) model 2], [$R^2$ 0,616 → 0,619, $R^2_"adj"$ 0,613 → 0,612 → model 1],
)

#colbreak()
#sec[Selftest 7_8: reklama a příjmy, $n$ = 24]
#table(columns: (auto, 1fr), fill: (x, y) => if calc.odd(y) { zebra },
  [13 rovnice], [$hat(y)$ = 107,930 + 10,010 $x$],
  [14 TK pro $beta_0$], [107,930 ÷ 30,506 = #strong[3,538]],
  [15 oba nenulové], [ano: p = 0,002 a 0,000, intervaly bez nuly],
  [16 pozorování], [df Total + 1 = 23 + 1 = #strong[24]],
  [17 $s_e$], [$sqrt("2748,626")$ = #strong[52,427]],
  [18 $R^2$], [310 603,175 ÷ 371 072,949 = #strong[0,837]],
  [19 $F$], [310 603,175 ÷ 2748,626 = #strong[113,003]],
  [20 závěr ANOVA], [$H_0$ se zamítá, lineární model je vhodný],
  [21 odhad, $x$ = 15], [107,930 + 10,010 · 15 = #strong[258,080]],
  [22 reziduum], [267,171 − 258,080 = #strong[9,091]],
)

#sec[Selftest 9: ozon, $n$ = 111, $k$ = 3]
#table(columns: (auto, 1fr), fill: (x, y) => if calc.odd(y) { zebra },
  [6 rovnice], [$hat(y)$ = −72,570 + 0,055 · slunce + 1,711 · teplota − 2,951 · vítr],
  [7 odhad], [−72,570 + 10,120 + 131,747 − 26,559 = #strong[42,738]],
  [8 významné], [všechny tři: slunce p = 0,009; teplota $T$ = 7,548 $>$ 1,98; vítr má interval (−4,110; −1,791) bez nuly],
  [9 $H_0$ ANOVY], [$beta_1 = beta_2 = beta_3 = 0$],
  [10 závěr ANOVA], [$F$ = 113,704, p = 0,000 → $H_0$ se zamítá],
  [11 % rozptylu], [$R^2$ = 0,761 → #strong[76 %]],
  [12 multikolinearita], [ne, VIF 1,095 až 1,431 jsou pod 5],
  [13 předpoklady], [splněny: histogram zvonovitý, P-P na diagonále, scatterplot bez tvaru, DW = 2,009],
)

#sec[Kvantily pro $alpha$ = 0,05]
#table(columns: (auto,) + (1fr,) * 7, align: center, inset: (x: 1pt, y: 1.3pt),
  fill: (x, y) => if y <= 1 or x == 0 { luma(225) },
  table.cell(rowspan: 2)[df], table.cell(colspan: 2)[$t$], table.cell(colspan: 5)[$F_("0,95"; k; "df")$ pro $k$ =],
  [0,975], [0,95], [1], [2], [3], [4], [5],
  [5], [2,571], [2,015], [6,61], [5,79], [5,41], [5,19], [5,05],
  [10], [2,228], [1,812], [4,96], [4,10], [3,71], [3,48], [3,33],
  [15], [2,131], [1,753], [4,54], [3,68], [3,29], [3,06], [2,90],
  [20], [2,086], [1,725], [4,35], [3,49], [3,10], [2,87], [2,71],
  [25], [2,060], [1,708], [4,24], [3,39], [2,99], [2,76], [2,60],
  [30], [2,042], [1,697], [4,17], [3,32], [2,92], [2,69], [2,53],
  [40], [2,021], [1,684], [4,08], [3,23], [2,84], [2,61], [2,45],
  [60], [2,000], [1,671], [4,00], [3,15], [2,76], [2,53], [2,37],
  [100], [1,984], [1,660], [3,94], [3,09], [2,70], [2,46], [2,31],
  [120], [1,980], [1,658], [3,92], [3,07], [2,68], [2,45], [2,29],
  [300], [1,968], [1,650], [3,87], [3,03], [2,63], [2,40], [2,24],
  [∞], [1,960], [1,645], [3,84], [3,00], [2,60], [2,37], [2,21],
)
df = df Residual = $n - k - 1$, u testu korelace $n - 2$. Oboustranný test používá kvantil $t_("0,975")$. Jednostranný test používá kvantil $t_("0,95")$. Pro df mezi řádky se použije nejbližší menší df.

#colbreak()
#sec[Ruční výpočty bez výstupu SPSS]
*Prodej na internetu* ($n$ = 7, $overline(x)$ = 2,257, $overline(y)$ = 512,86, $r$ = 0,978, $b_1$ = 170,61, $Q(e)$ = 12 484,2):
- Test korelace: $T$ = 0,978 ÷ $sqrt((1 - "0,978"^2) ÷ 5)$ = 0,978 ÷ 0,0933 = 10,48, df = 5. Je větší než $t_("0,975"; 5)$ = 2,571 → $H_0: rho = 0$ zamítáme.
- $b_0$ = 512,86 − 170,61 · 2,257 = 127,8, tedy $hat(y)$ = 127,8 + 170,61 $x$. $R^2$ = 0,978² = 0,957.
- Reziduum bodu (1,7; 368): $hat(y)$ = 127,8 + 170,61 · 1,7 = 417,8; $e$ = 368 − 417,8 = −49,8.
- $s_e$ = $sqrt("12 484,2" ÷ 5)$ = 50,0.
*ANOVA ze součtů čtverců* ($n$ = 7, SSE = 0,408, SST = 10,59): SSM = 10,59 − 0,408 = 10,182; $R^2$ = 10,182 ÷ 10,59 = 0,961; MSE = 0,408 ÷ 5 = 0,0816; $F$ = 10,182 ÷ 0,0816 = 124,78 $> F_("0,95"; 1; 5)$ = 6,61 → $H_0$ zamítáme. \
*Interval s nulou:* 95% interval pro $beta_1$ je (−0,17; 0,18). Obsahuje 0 → koeficient není významně nenulový. \
*Jízdné* ($n$ = 32, $k$ = 3, SSM = 0,0387, SST = 0,0584): $R^2$ = 0,0387 ÷ 0,0584 = 0,66267; $R^2_"adj"$ = 1 − (1 − 0,66267) · 31 ÷ 28 = 0,6265. Tolerance 0,675; 0,538; 0,779 → VIF = 1 ÷ TOL = 1,48; 1,86; 1,28, vše pod 5. Podmíněnost $sqrt("1,21" ÷ "0,0031")$ = 19,8 $<$ 30 → bez multikolinearity.

#sec[Zpětné dopočty: co chybí a z čeho]
#table(columns: (auto, 1.15fr, 1fr), fill: (x, y) => if y == 0 { luma(225) }, inset: (x: 1.8pt, y: 1.4pt),
  [*Chybí*], [*Vzorec*], [*Test 2025/26*],
  [Std. Error], [(Upper − Lower) ÷ $2 t_("0,975")$ \ nebo B ÷ t], [85,340 ÷ 3,936 = 21,682],
  [B], [(Lower + Upper) ÷ 2 \ nebo t · Std. Error], [278,924 ÷ 2 = 139,462],
  [t], [B ÷ Std. Error], [−25,327 ÷ 4,489 = −5,642],
  [Lower, Upper], [B ∓ $t_("0,975")$ · Std. Error], [−25,327 ∓ 8,834],
  [MSE, SSE], [$MSE = s_e^2$, $SSE = s_e^2 (n - k - 1)$], [878,95² · 305 = 235,6 mil.],
  [SST], [$SSM div R^2$ nebo $SSE div (1 - R^2)$], [333 073 768 ÷ 0,5857 = 568,7 mil.],
  [$R^2$ z $F$], [$F k \/ (F k + n - k - 1)$], [431,13 ÷ 736,13 = 0,586],
  [$R^2$ z $R^2_"adj"$], [$1 - (1 - R^2_"adj") (n - k - 1) \/ (n - 1)$], [1 − 0,418 · 305 ÷ 308 = 0,586],
  [$R$], [$sqrt(R^2)$], [$sqrt("0,5857")$ = 0,765],
  [$n$, $k$], [$n$ = df Residual + $k$ + 1, $k$ = df Regression], [305 + 3 + 1 = 309],
  [TOL, VIF], [TOL = 1 ÷ VIF, VIF = 1 ÷ TOL], [1 ÷ 1,598 = 0,626],
  [$r$ při $k$ = 1], [$plus.minus sqrt(R^2)$ se znaménkem $b_1$], [selftest 7_8: $sqrt("0,837")$ = 0,915],
)
Vzorec pro $F$ z $R^2$ je v rámečku ANOVA ve vícerozměrné regresi. Výsledek z dosazení se od výstupu může lišit v posledních číslicích, protože hodnoty ve výstupu jsou zaokrouhlené.

]

// ===================== STRANA 5 =====================
#pagebreak()
#head([Varianty otázek], [části a) až j) s jiným výsledkem nebo jiným zadáním], leg)
#table(
  columns: (24mm, 52mm, 1fr),
  fill: (x, y) => if y == 0 { luma(225) },
  table.header([*Část*], [*Varianta ve výstupu nebo v zadání*], [*Odpověď*]),
  ..row(tints.kor, [*a) Korelace*], [$abs(r) <$ 0,3 s hvězdičkami (stáří −0,221\*\*)],
    [„Mezi veličinami je slabý nepřímý lineární vztah, korelační koeficient je významně nenulový. Proměnná vysvětluje cenu jen málo.“]),
  ..row(tints.kor, [*a) Korelace*], [bez hvězdiček, Sig. $> alpha$],
    [„Korelační koeficient není významně nenulový, lineární vztah se neprokázal. Proměnná není vhodná jako vysvětlující.“]),
  ..row(tints.kor, [*a) Korelace*], [s jinou $X$ má $abs(r) >$ 0,8],
    [„Proměnná silně koreluje s $X_m$, proto obě do modelu společně nepatří.“ Ponechá se ta z dvojice, která silněji koreluje s $Y$.]),
  ..row(tints.kor, [*Test $rho = 0$ ručně*], [$abs(T) <=$ KH],
    [„$H_0$ nezamítáme. Nelze zamítnout, že veličiny jsou nekorelované.“]),
  ..row(tints.beta, [*c) t-test*], [Sig. $> alpha$, $abs(T) <=$ KH, interval obsahuje 0],
    [„$H_0: beta_j = 0$ nezamítáme. Koeficient není významně nenulový, proměnná nemá v modelu význam.“]),
  ..row(tints.beta, [*c) t-test*], [absolutní člen (Constant)],
    [$H_0: beta_0 = 0$, $T = b_0 \/ s(b_0)$, df stejné jako u ostatních koeficientů. Selftest 7_8: 107,930 ÷ 30,506 = 3,538.]),
  ..row(tints.beta, [*c) t-test*], [jednostranně: „má kladný vliv“, „cenu zvyšuje“],
    [$H_1: beta_j > 0$. $H_0$ zamítáme, když $T > t_(1 - alpha; n - k - 1)$. Hodnota $p$ = Sig. ÷ 2, pokud má $b_j$ znaménko podle $H_1$. Pro záporný vliv $H_1: beta_j < 0$ a $T < -t_(1 - alpha; n - k - 1)$.]),
  ..row(tints.beta, [*b) Výklad*], [„Která proměnná má největší vliv?“],
    [Největší vliv má proměnná s největším $abs("Beta")$ ve sloupci Standardized Coefficients. V testu 2025/26 je to vzdálenost dopravy s Beta = −0,511.]),
  ..row(tints.beta, [*b) Výklad*], [změna $X_j$ o víc než 1 jednotku],
    [Změna $hat(y)$ = $b_j$ · změna $X_j$. Vzdálenost větší o 100 m: −0,571 · 100 = −57,1 \$ za m².]),
  ..row(tints.beta, [*b) Výklad $b_0$*], [„Interpretujte absolutní člen“],
    [$b_0$ je odhad $Y$, když jsou všechna $X$ nulová. Praktický výklad má jen tehdy, když nulové hodnoty všech $X$ leží v rozsahu dat.]),
  ..row(tints.model, [*e) ANOVA*], [Sig. $> alpha$ nebo $F <=$ KH],
    [„$H_0$ nezamítáme. Žádný koeficient není prokazatelně nenulový, lineární regresní model není vhodný.“]),
  ..row(tints.model, [*e) ANOVA*], [jednoduchá regrese, $k$ = 1],
    [$H_0: beta_1 = 0$, $H_1: beta_1 != 0$, $F = T^2$. Závěr je stejný jako u t-testu $beta_1$, df jsou 1 a $n - 2$.]),
  ..row(tints.model, [*e) Kritická hodnota*], [výběr z nabídky kvantilů],
    [Správný kvantil je $F_("0,95"; k; n - k - 1)$. Stupně volnosti čitatele $k$ jsou první a kvantil je 0,95. V testu 2025/26 je to $F_("0,95"; 3; 305)$ = 2,63. Špatně jsou $F_("0,95"; 305; 3)$ = 8,54 s prohozenými df a $F_("0,975"; 3; 305)$ = 3,16 se špatným kvantilem.]),
  ..row(tints.model, [*j) Volba modelu*], [model 2 má vyšší $R^2_"adj"$],
    [„Doporučit lze model 2, má vyšší korigovaný index determinace.“ Při téměř stejné hodnotě se volí model s méně proměnnými.]),
  ..row(tints.model, [*d), f) Dopočet*], [chybí jiné pole než v testu 2025/26],
    [Vzorce jsou v oddílech Dopočet vynechaných hodnot a Zpětné dopočty.]),
  ..row(tints.rez, [*h) Multikolinearita*], [VIF $>$ 5 nebo $abs(r)$ dvou $X$ $>$ 0,8],
    [„Předpoklad nezávislosti vysvětlujících proměnných je porušen.“ Z dvojice korelovaných $X$ se vyřadí ta, která slaběji koreluje s $Y$.]),
  ..row(tints.rez, [*h) Předpoklady*], [porušení ukazuje jen jeden graf],
    [Každý předpoklad se posoudí zvlášť. Příklad: „Rozptyl reziduí není konstantní (trychtýř), ostatní předpoklady jsou splněny.“]),
)

#sec[Stejné otázky k jiné proměnné, test 2025/26]
#table(columns: (auto, 1fr), fill: (x, y) => if calc.odd(y) { zebra },
  [a) stáří], [$r$ = −0,221\*\*: slabý nepřímý vztah, korelační koeficient je významně nenulový. S ostatními $X$ téměř nekoreluje (0,037 a 0,022).],
  [a) počet obchodů], [$r$ = 0,606\*\*: středně silný přímý vztah. Se vzdáleností dopravy má $abs(r)$ = 0,610, to je pod 0,8 → vhodná.],
  [c) stáří], [$T$ = −25,327 ÷ 4,489 = #strong[−5,642]. Interval −25,327 ∓ 1,968 · 4,489 = #strong[(−34,161; −16,493)] neobsahuje 0 → proměnná má v modelu význam.],
  [c) (Constant)], [$T$ = 4671,775 ÷ 155,705 = #strong[30,004].],
  [i) 10 let, 500 m, 2 obchody], [4671,775 − 253,270 − 285,500 + 278,924 = #strong[4411,93] \$ za m².],
  [c) vzdálenost], [−0,571 ÷ 0,052 = −10,98, výstup uvádí −10,965. Rozdíl způsobuje zaokrouhlení B a Std. Error ve výstupu.],
)

#grid(columns: (1.3fr, 1fr), column-gutter: 7pt,
  [
#sec[Ruční výpočet z dat bez výstupu (ilustrační data, $n$ = 5)]
#table(columns: (auto,) + (1fr,) * 10, align: center, inset: (x: 1pt, y: 1.4pt), fill: (x, y) => if y == 0 or y == 6 { luma(225) },
  [$i$], [$x$], [$y$], [$x - overline(x)$], [$y - overline(y)$], [součin], [$(x - overline(x))^2$], [$(y - overline(y))^2$], [$hat(y)$], [$e$], [$e^2$],
  [1], [1], [3], [−2], [−2,4], [4,8], [4], [5,76], [3,0], [0,0], [0,00],
  [2], [2], [5], [−1], [−0,4], [0,4], [1], [0,16], [4,2], [0,8], [0,64],
  [3], [3], [4], [0], [−1,4], [0], [0], [1,96], [5,4], [−1,4], [1,96],
  [4], [4], [7], [1], [1,6], [1,6], [1], [2,56], [6,6], [0,4], [0,16],
  [5], [5], [8], [2], [2,6], [5,2], [4], [6,76], [7,8], [0,2], [0,04],
  [$sum$], [15], [27], [0], [0], [$Q(x, y)$ \ = 12], [$Q(x)$ \ = 10], [$Q(y)$ \ = 17,2], [27], [0], [$Q(e)$ \ = 2,8],
)
$overline(x)$ = 15 ÷ 5 = 3, $overline(y)$ = 27 ÷ 5 = 5,4.
- Korelace: $r$ = 12 ÷ $sqrt(10 dot.c "17,2")$ = 12 ÷ 13,115 = 0,915. $T$ = 0,915 · $sqrt(3)$ ÷ $sqrt(1 - "0,837")$ = 3,93 $>$ $t_("0,975"; 3)$ = 3,182 → $H_0: rho = 0$ zamítáme.
- Přímka: $b_1$ = 12 ÷ 10 = 1,2; $b_0$ = 5,4 − 1,2 · 3 = 1,8; $hat(y)$ = 1,8 + 1,2 $x$. Součet reziduí je 0.
- ANOVA: $SSM = b_1 Q(x, y)$ = 14,4; $SSE = Q(e)$ = 2,8; $SST = Q(y)$ = 17,2; $R^2$ = 14,4 ÷ 17,2 = 0,837 = $r^2$.
- $MSE$ = 2,8 ÷ 3 = 0,933; $s_e$ = 0,966; $s(b_1)$ = 0,966 ÷ $sqrt(10)$ = 0,3055; $T$ = 1,2 ÷ 0,3055 = 3,93 (stejné jako u korelace); $F$ = 14,4 ÷ 0,933 = 15,43 = $T^2$ $>$ $F_("0,95"; 1; 3)$ = 10,13.
- Interval pro $beta_1$: 1,2 $plus.minus$ 3,182 · 0,3055 = 1,2 $plus.minus$ 0,972 → (0,228; 2,172).
- Pro $x_0$ = 4 je $hat(y)_0$ = 6,6 a $(x_0 - overline(x))^2 \/ Q(x)$ = 0,1. Střední hodnota: 6,6 $plus.minus$ 3,182 · 0,966 · $sqrt("0,2" + "0,1")$ = 6,6 $plus.minus$ 1,68. Individuální hodnota: 6,6 $plus.minus$ 3,182 · 0,966 · $sqrt(1 + "0,2" + "0,1")$ = 6,6 $plus.minus$ 3,51.
  ],
  [
#sec[Názvy sloupců ve výstupu]
#table(columns: (1fr, 1.1fr, 1fr), fill: (x, y) => if y == 0 { luma(225) }, inset: (x: 1.8pt, y: 1.4pt),
  [*Selftesty*], [*SPSS (test 2025/26)*], [*Význam*],
  [Coefficients], [B], [$b_j$, řádek (Constant) je $b_0$],
  [Std. Error], [Std. Error], [$s(b_j)$],
  [p-value], [Sig.], [hodnota $p$],
  [Lower 95%, Upper 95%], [Lower Bound, Upper Bound], [interval spolehlivosti pro $beta_j$],
  [SS, MS], [Sum of Squares, Mean Square], [součet čtverců, průměrný čtverec],
  [Std. Error (Model Summary)], [Std. Error of the Estimate], [$s_e$],
  [R Square], [R Square], [$R^2$, index determinace],
  [Adjusted R Square], [Adjusted R Square], [$R^2_"adj"$, korigovaný index],
  [], [Standardized Coefficients Beta], [koeficient bez jednotek],
  [VIF], [Collinearity Statistics VIF], [VIF],
)
  ],
)
