// Tahák: časové řady (APSTA, téma 10). Kompilace: typst compile tahak-casove-rady.typ
// Strana 1: rozcestník úloh podle otázky v zadání a multiplikativní dekompozice krok za krokem.
// Strana 2: vzorce, pojmy, varianty výpočtů a tvrzení ze selftestu.
#import "tahak-styl.typ": *
#show: tahak

// Odstín pole říká, se kterou složkou řady úloha pracuje.
#let tints = (zmena: barvy.modra, trend: barvy.zelena, sez: barvy.zluta, chyba: barvy.fialova)
#let leg = legend(
  [#sw(tints.zmena) změny mezi obdobími], [#sw(tints.trend) trend $T$], [#sw(tints.sez) sezónní složka $S$], [#sw(tints.chyba) chyby modelu],
  dopocitat, cist)

// Ikona řady se sezónními výkyvy kolem přímkového trendu.
#let series(mult, w: 84pt, h: 30pt) = box(width: w, height: h, fill: white, stroke: 0.35pt + luma(120), {
  let n = 72
  let pts = range(n + 1).map(i => {
    let x = i / n
    let tr = 0.15 + 0.45 * x
    let sn = calc.sin(2 * calc.pi * 6 * x)
    let y = if mult { tr * (1 + 0.45 * sn) } else { tr + 0.11 * sn }
    (x * w, (1 - y) * h)
  })
  place(line(start: (0pt, 0.85 * h), end: (w, 0.4 * h), stroke: 0.45pt + tailc))
  place(curve(stroke: 0.5pt + black, curve.move(pts.at(0)), ..pts.slice(1).map(p => curve.line(p))))
})

// ===================== STRANA 1 =====================
#head([Časové řady], [tahák APSTA, téma 10. Test 2 z roku 2025/26 časové řady neobsahoval.], leg)

#sec[1. Která úloha: podle otázky v zadání]
#table(
  columns: (25mm, 47mm, 55mm, 1fr),
  fill: (x, y) => if y == 0 { luma(225) },
  table.header([*Úloha*], [*Otázka v zadání (selftest 10)*], [*Vzorec*], [*Odpověď a výklad*]),
  ..row(tints.zmena, [*Očištění od kalendářních variací*],
    [„Očistěte hodnotu od vlivu různého počtu dní v měsících“ (1)],
    [$ z_t^((0)) = z_t dot.c overline(d) / d_t, quad overline(d) = 365 / 12 = "30,4167" $],
    [Únor 1100: 1100 · 30,4167 ÷ 28 = 1194,940. Hodnota krátkého měsíce po očištění vzroste. V přestupném roce je $overline(d)$ = 30,5 a únor má 29 dní.]),
  ..row(tints.zmena, [*Diference a koeficient růstu*],
    [„Vypočtěte první diferenci a koeficient růstu pro druhou hodnotu“ (2)],
    [$ Delta_t = z_t - z_(t-1), quad k_t = z_t / z_(t-1), quad delta_t = k_t - 1 $],
    [$Delta_2$ = 24,6 − 20,5 = 4,1; $k_2$ = 24,6 ÷ 20,5 = 1,2, tedy růst o 20 %. Pro $t$ = 1 se nepočítají.]),
  ..row(tints.zmena, [*Průměrný přírůstek a tempo růstu*],
    [„Průměrný absolutní přírůstek“, „průměrné tempo růstu“],
    [$ overline(Delta) = (z_n - z_1) / (n - 1), quad overline(k) = root(n - 1, z_n / z_1) $],
    [Průměrné tempo růstu v % = $(overline(k) - 1) dot.c 100$. Řada 100, 120, 150, 130: $overline(Delta)$ = 10; $overline(k)$ = $root(3, "1,3")$ = 1,091, tedy 9,1 % za období.]),
  ..row(tints.trend, [*Lineární trend, $b_0$*],
    [„Určete hodnotu koeficientu $b_0$“ ($z_t = b_0 + 30 t + e_t$, průměr 565) (11), „Lze trend odhadnout regresí?“ (3)],
    [$ b_0 = overline(z) - b_1 overline(t), quad overline(t) = (n + 1) / 2 $],
    [Roky 2010 až 2019: $n$ = 10, $overline(t)$ = 5,5; $b_0$ = 565 − 30 · 5,5 = 400. Trend se odhaduje regresí, čas je nezávisle proměnná.]),
  ..row(tints.trend, [*Výklad $b_1$, typ trendu*],
    [„Každý rok se tržby zvýší o 30“ (12), „O jaký trend se jedná?“ (16)],
    [$ T_t = b_0 + b_1 t $],
    [$b_1$ je průměrná změna řady za jedno období. Při $b_1 > 0$ je trend lineární rostoucí. Při $b_1 < 0$ je lineární klesající. Člen $t^2$ nebo $b_1^t$ znamená nelineární trend.]),
  ..row(tints.trend, [*Predikce z trendu*],
    [„Predikujte tržby v roce 2020“, firma se spojí s jinou (13)],
    [$ hat(z)_t = b_0 + b_1 t, quad t "budoucího období" $],
    [Když se podmínky nezmění, je predikce pro $t$ = 11 rovna 400 + 30 · 11 = 730. Když se podmínky vývoje změní (spojení firem, rozšíření výroby), sestavený model se nepoužije.]),
  ..row(tints.trend, [*Klouzavé průměry*],
    [„Určete vhodnou délku klouzavých průměrů“ (15), „Co obsahuje řada klouzavých průměrů?“ (7)],
    [Délka $m$ je délka sezóny, u čtvrtletí 4 a u měsíců 12. Při sudé délce se počítá centrovaný průměr.],
    [Řada klouzavých průměrů obsahuje trendovou a cyklickou složku. Sezónní a náhodnou složku eliminuje.]),
  ..row(tints.trend, [*Exponenciální vyrovnávání*],
    [„Dává všem pozorováním stejnou váhu?“ (10)],
    [$ hat(z)_t = w z_t + (1 - w) hat(z)_(t-1), quad 0 < w < 1 $],
    [Ne. Váhy klesají směrem do minulosti a největší váhu mají nejnovější pozorování. Stejnou váhu dává klasický dekompoziční model.]),
  ..row(tints.sez, [*Složky a typ modelu*],
    [„Které složky lze určit z 12 měsíců jednoho roku?“ (4), „$Z_t = T_t S_t C_t R_t$ je aditivní?“ (5), chybějící složka (6), průměr náhodné složky (8)],
    [aditivní $Z_t = T_t + S_t + C_t + R_t$ \ multiplikativní $Z_t = T_t dot.c S_t dot.c C_t dot.c R_t$],
    [Z 12 měsíců jednoho roku lze určit jen trendovou a náhodnou složku. Součin je multiplikativní model. V aditivním modelu se chybějící složka nahradí nulou a průměr náhodné složky je 0. V multiplikativním je obojí 1.]),
  ..row(tints.sez, [*Počet pozorování, index času*],
    [„Z kolika pozorování se řada sestává?“ (14)],
    [$n$ = počet let · počet sezón \ $t$ = (rok − první rok) · počet sezón + pořadí sezóny],
    [Q1 2015 až Q4 2019: 5 · 4 = 20. Q3 2020: (2020 − 2015) · 4 + 3 = 23.]),
  ..row(tints.sez, [*Sezónní index, výklad*],
    [„Doplňte standardizovaný index pro 4. čtvrtletí“ (17), „o 70 % více osob než roční průměr“ (18)],
    [součet standardizovaných indexů = počet sezón, průměr = 1],
    [Q4 = 4 − 0,517 − 1,271 − 1,701 = 0,511. Index 1,701 znamená o 70 % více, než je roční průměr. Index 0,511 znamená o 49 % méně.]),
  ..row(tints.sez, [*Predikce z dekompozice*],
    [„Predikujte počet návštěvníků ve 3. čtvrtletí 2020“ (19)],
    [$ hat(z)_t = T_t dot.c S_j, quad "aditivně" hat(z)_t = T_t + S_j $],
    [$T_23$ = 5041,561 + 95,116 · 23 = 7229,229; $hat(z)_23$ = 7229,229 · 1,701 = 12 296,919. Cyklická složka se zanedbá (= 1).]),
  ..row(tints.chyba, [*Míry kvality modelu*],
    [„Vyberte pravdivá tvrzení o mírách interpolační kvality“ (9)],
    [$e_t = z_t - hat(z)_t$; ME, MAE, MSE, RMSE, MAPE v oddílu Míry kvality],
    [MSE je průměr druhých mocnin chyb. Vhodnější je model s nižšími MAE a MSE. MNČ dává nejmenší možné MSE, ne nulové.]),
)

#grid(columns: (1.15fr, 1fr), column-gutter: 7pt,
  [
#sec[2. Multiplikativní dekompozice krok za krokem (selftest 10, otázky 14 až 19)]
Návštěvníci přírodní rezervace, čtvrtletně Q1 2015 až Q4 2019.
#mini(columns: (auto, auto, auto, 1fr, 1.2fr, 1fr), align: center,
  [rok], [čtvrtletí], [$t$], [$z_t$], [klouzavý průměr], [$z_t$ ÷ průměr],
  [2015], [Q1], [1], [2691], [], [],
  [2015], [Q2], [2], [6313], [], [],
  [2015], [Q3], [3], rc[9234], hc[5335], hc[1,731],
  [2015], [Q4], [4], rc[2813], hc[5450,375], hc[0,516],
  [2016], [Q1], [5], [3269], [], [],
  [2016], [Q2], [6], [6658], [], [],
)
+ *Počet pozorování:* 5 let · 4 čtvrtletí = 20. $t$ = 1 je Q1 2015.
+ *Klouzavé průměry* délky 4, centrované. Q3 2015: (½ · 2691 + 6313 + 9234 + 2813 + ½ · 3269) ÷ 4 = 21 340 ÷ 4 = 5335. Q4 2015: (½ · 6313 + 9234 + 2813 + 3269 + ½ · 6658) ÷ 4 = 5450,375. Na každém konci chybí 2 průměry.
+ *Trend* se odhadne regresí na řadě klouzavých průměrů: $T_t$ = 5041,561 + 95,116 $t$, lineární rostoucí.
+ *Sezónní indexy:* $z_t$ ÷ klouzavý průměr, Q3 2015: 9234 ÷ 5335 = 1,731. Podíly stejného čtvrtletí se zprůměrují.
+ *Standardizace* na součet 4 (u měsíců 12):
#mini(columns: (auto,) + (1fr,) * 4, align: center,
  [index], [Q1], [Q2], [Q3], [Q4],
  [standardizovaný], rc[0,517], rc[1,271], rc[1,701], hc[0,511])
6. *Výklad:* Q3 = 1,701, ve 3. čtvrtletí přijde o 70 % více návštěvníků, než je roční průměr.
7. *Predikce* Q3 2020: $t$ = 23; $T_23$ = 7229,229; $hat(z)_23$ = 7229,229 · 1,701 = 12 296,919.
  ],
  [
#sec[3. Aditivní nebo multiplikativní]
#table(columns: (1.6fr, 1fr, 1.1fr), align: (x, y) => if x == 0 { left } else { center }, fill: (x, y) => if y == 0 { luma(225) },
  [], [*Aditivní*], [*Multiplikativní*],
  [chybějící složka se nahradí], [0], [1],
  [průměr náhodné složky], [0], [1],
  [sezónní složka], [v jednotkách řady], [index bez jednotky],
  [součet sezónních složek za rok], [0], [počet sezón],
  [velikost sezónních výkyvů], [stálá], [roste s úrovní řady],
  [predikce], [$T_t + S_j$], [$T_t dot.c S_j$],
)
#grid(columns: (1fr, 1fr), column-gutter: 4pt, align: center,
  [#series(false) \ #text(size: 6.8pt)[aditivní: výkyvy stejně velké]],
  [#series(true) \ #text(size: 6.8pt)[multiplikativní: výkyvy rostou]],
)
#warn[Časté chyby][
- Délka klouzavých průměrů jiná než délka sezóny.
- Součet standardizovaných indexů 1 místo počtu sezón.
- Index $t$ u predikce počítaný od začátku roku místo od začátku řady.
- $b_0$ dosazené jako průměr řady. Průměru odpovídá $overline(t) = (n + 1) \/ 2$, ne $t$ = 0.
- Únor očištěný dělením místo násobením. Očištěná hodnota února je větší než původní.
- Predikce z trendu po změně podmínek vývoje, například po spojení firem.
]
  ],
)

// ===================== STRANA 2 =====================
#pagebreak()
#head([Vzorce a varianty], [téma 10], leg)

#columns(3, gutter: 7pt)[

#sec[Pojmy a značení]
$z_t$ hodnota řady v čase $t$, $t = 1, 2, dots, n$. $hat(z)_t$ hodnota vypočtená modelem, $e_t = z_t - hat(z)_t$ chyba modelu. $T$ trendová, $S$ sezónní, $C$ cyklická a $R$ náhodná (reziduální) složka. $m$ délka sezóny, $d_t$ počet dní měsíce, $w$ vyrovnávací konstanta.
- *Intervalová řada:* hodnota za období (tržby za měsíc). Hodnoty lze sčítat a závisí na délce období.
- *Okamžiková řada:* stav k okamžiku (počet zaměstnanců k 1. 1.). Průměruje se chronologickým průměrem $(1/2 z_1 + z_2 + dots + z_(n-1) + 1/2 z_n) \/ (n - 1)$. Stavy 50, 60, 70, 80: (25 + 60 + 70 + 40) ÷ 3 = 65.

#tbox(tints.zmena, [Očištění od kalendářních variací])[
  #f[$ z_t^((0)) = z_t dot.c overline(d) / d_t $]
  $overline(d)$ = 365 ÷ 12 = 30,4167, v přestupném roce 366 ÷ 12 = 30,5.
  #table(columns: (auto, 1fr, 1fr, 1fr), align: center, fill: (x, y) => if y == 0 or x == 0 { luma(225) },
    [dní v měsíci], [28], [30], [31],
    [násobí se], [1,0863], [1,0139], [0,9812],
  )
  Únor 1100 v nepřestupném roce: 1100 · 30,4167 ÷ 28 = 1194,940. V přestupném roce: 1100 · 30,5 ÷ 29 = 1156,897.
]

#tbox(tints.zmena, [Míry dynamiky])[
  #table(columns: (1fr, auto), inset: (x: 1.8pt, y: 2.2pt), fill: (x, y) => if calc.odd(y) { white },
    [první diference = absolutní přírůstek], [$Delta_t = z_t - z_(t-1)$],
    [koeficient růstu (řetězový index)], [$k_t = z_t \/ z_(t-1)$],
    [relativní přírůstek], [$delta_t = k_t - 1$],
    [bazický index], [$z_t \/ z_1$],
    [druhá diference], [$Delta_t^((2)) = Delta_t - Delta_(t-1)$],
    [průměrný absolutní přírůstek], [$overline(Delta) = (z_n - z_1) \/ (n - 1)$],
    [průměrný koeficient růstu], [$overline(k) = root(n-1, z_n \/ z_1)$],
    [průměrné tempo růstu v %], [$(overline(k) - 1) dot.c 100$],
  )
  Pro $t$ = 1 diference ani koeficient růstu neexistují. Stálé první diference ukazují na lineární trend, stálé druhé diference na kvadratický trend (parabolu). \
  *Příklad:* $z_1$ = 100, $z_4$ = 133,1: $overline(Delta)$ = 33,1 ÷ 3 = 11,03; $overline(k)$ = $root(3, "1,331")$ = 1,10, průměrné tempo růstu 10 %.
]

#sec[Složky časové řady]
#table(columns: (auto, 1fr, 1fr), fill: (x, y) => if y == 0 { luma(225) },
  [*Složka*], [*Popisuje*], [*Lze určit*],
  [trendová $T$], [dlouhodobý směr vývoje], [vždy],
  [sezónní $S$], [pravidelné kolísání s periodou do jednoho roku], [jen z dat častějších než ročních za více let],
  [cyklická $C$], [kolísání kolem trendu s periodou delší než rok], [jen z dlouhé řady za mnoho let],
  [náhodná $R$], [nesystematické výkyvy], [vždy],
)
- 12 měsíčních pozorování z jednoho roku: lze určit jen trendovou a náhodnou složku. Každý měsíc je v datech jednou, sezónnost se od ostatních složek neoddělí.
- Roční data sezónní složku nemají.

#colbreak()
#tbox(tints.trend, [Klouzavé průměry])[
  Průměr z $m$ sousedních hodnot, který se posouvá po řadě o jedno období.
  - Při liché délce je to prostý průměr $m$ hodnot kolem $t$. Pro $m$ = 3 je $overline(z)_t = (z_(t-1) + z_t + z_(t+1)) \/ 3$.
  - Při sudé délce je to centrovaný průměr, ve kterém mají krajní hodnoty váhu ½.
  - Na každém konci řady chybí $m \/ 2$ hodnot, u liché délky $(m - 1) \/ 2$.
  #f[$ m = 4: quad overline(z)_t = (z_(t-2) + 2 z_(t-1) + 2 z_t + 2 z_(t+1) + z_(t+2)) / 8 $]
  Pro měsíční data ($m$ = 12) mají váhu ½ hodnoty $z_(t-6)$ a $z_(t+6)$, dělí se 12.
]

#tbox(tints.trend, [Lineární trend])[
  #f[$ z_t = b_0 + b_1 t + e_t, quad t = 1, 2, dots, n $]
  - Koeficienty se odhadnou regresí (MNČ), čas je nezávisle proměnná.
  - Přímka prochází bodem $(overline(t), overline(z))$, kde $overline(t) = (n + 1) \/ 2$. Proto $b_0 = overline(z) - b_1 overline(t)$.
  - $b_0$ je hodnota trendu pro $t$ = 0, tedy jedno období před začátkem řady.
  - Nelineární trendy: kvadratický $b_0 + b_1 t + b_2 t^2$, exponenciální $b_0 dot.c b_1^t$.
  *Ruční výpočet z dat:*
  #f[$ b_1 = (sum (t - overline(t))(z_t - overline(z))) / (sum (t - overline(t))^2) $]
  Řada 100, 120, 150, 130: $overline(t)$ = 2,5; $overline(z)$ = 125. Čitatel (−1,5)(−25) + (−0,5)(−5) + 0,5 · 25 + 1,5 · 5 = 60, jmenovatel 2,25 + 0,25 + 0,25 + 2,25 = 5. $b_1$ = 60 ÷ 5 = 12; $b_0$ = 125 − 12 · 2,5 = 95. $T_t$ = 95 + 12 $t$, predikce $T_5$ = 155.
]

#tbox(tints.trend, [Predikce a její meze])[
  - Predikce z trendu: dosadit $t$ budoucího období. Tržby 2020: $t$ = 11, 400 + 30 · 11 = 730.
  - Extrapolace předpokládá, že se podmínky vývoje nezmění. Po změně podmínek, například po spojení firem, sestavený model není vhodné použít.
  - Interpolace je shoda modelu s pozorovanými hodnotami. Extrapolace je předpověď mimo pozorované období.
  - Index času u měsíčních dat: řada od ledna 2019, březen 2021: (2021 − 2019) · 12 + 3 = 27.
]

#tbox(tints.trend, [Exponenciální vyrovnávání])[
  #f[$ hat(z)_t = w z_t + (1 - w) hat(z)_(t-1), quad 0 < w < 1, quad hat(z)_1 = z_1 $]
  - Váhy pozorování klesají směrem do minulosti a největší váhu mají nejnovější pozorování.
  - Při větším $w$ reaguje vyrovnaná řada rychleji na změny. Při menším $w$ je hladší.
  *Příklad:* $w$ = 0,4; $z$ = 100, 120, 110: $hat(z)_1$ = 100, $hat(z)_2$ = 0,4 · 120 + 0,6 · 100 = 108, $hat(z)_3$ = 0,4 · 110 + 0,6 · 108 = 108,8. Předpověď na další období je poslední vyrovnaná hodnota 108,8.
]

#colbreak()
#tbox(tints.sez, [Sezónní složka: standardizace a očištění])[
  - Multiplikativně: $S_j^* = S_j dot.c m \/ sum S_j$. Indexy 0,52; 1,28; 1,72; 0,52 mají součet 4,04, násobí se 4 ÷ 4,04: 0,515; 1,267; 1,703; 0,515.
  - Aditivně: $S_j^* = S_j - sum S_j \/ m$, součet je pak 0. Sezónní složka = průměr rozdílů $z_t$ − klouzavý průměr.
  - Sezónně očištěná hodnota: $z_t \/ S_j$, aditivně $z_t - S_j$. Q3 2015: 9234 ÷ 1,701 = 5428,57.
  - Aditivní predikce: $T_5$ = 140, $S_1$ = −28 → $hat(z)_5$ = 140 − 28 = 112. Standardizovaný sezónní index se značí i NS: $T_5$ = 140, NS = 0,80 → $hat(z)_5$ = 140 · 0,80 = 112.
]

#tbox(tints.chyba, [Míry kvality modelu])[
  #table(columns: (auto, auto, 1fr), inset: (x: 1.8pt, y: 2.2pt), fill: (x, y) => if y == 0 { luma(225) } else { white },
    [*Míra*], [*Vzorec*], [*Název*],
    [ME], [$1/n sum e_t$], [průměrná chyba, kladné a záporné chyby se ruší],
    [MAE], [$1/n sum abs(e_t)$], [průměrná absolutní chyba],
    [MSE], [$1/n sum e_t^2$], [průměr druhých mocnin chyb],
    [RMSE], [$sqrt("MSE")$], [odmocnina z MSE, v jednotkách řady],
    [MAPE], [$100/n sum abs(e_t \/ z_t)$], [průměrná absolutní procentní chyba],
  )
  *Příklad:* $z$ = 10, 12, 15, 14; $hat(z)$ = 11, 12, 13, 15; $e$ = −1, 0, 2, −1. ME = 0 ÷ 4 = 0; MAE = 4 ÷ 4 = 1; MSE = 6 ÷ 4 = 1,5; RMSE = 1,225; MAPE = 25 · (0,1 + 0 + 0,133 + 0,071) = 7,62 %.
  - $abs("ME")$ nikdy není větší než MAE.
  - MNČ dává nejmenší možné MSE. Nulové je jen tehdy, když model prochází všemi body.
  - V tabulce ANOVA regrese je MSE něco jiného: SSE dělené stupni volnosti, ne počtem pozorování.
]

#sec[Tvrzení ze selftestu 10]
#table(columns: (1.3fr, 1fr), fill: (x, y) => if y == 0 { luma(225) } else if calc.even(y) { zebra },
  [*Tvrzení*], [*Odpověď*],
  [Lineární trend lze odhadnout regresí, čas je nezávisle proměnná.], [pravda],
  [$Z_t = T_t S_t C_t R_t$ je aditivní model.], [nepravda, je multiplikativní],
  [Chybějící složku multiplikativního modelu lze nahradit nulou.], [nepravda, nahrazuje se jedničkou],
  [Klouzavé průměry obsahují sezónní a cyklickou složku, eliminují trendovou a náhodnou.], [nepravda, obsahují trendovou a cyklickou, eliminují sezónní a náhodnou],
  [Průměr náhodné složky multiplikativního modelu má být 1.], [pravda],
  [Z 12 měsíčních pozorování jednoho roku lze určit sezónní složku.], [nepravda, jen trendovou a náhodnou],
  [Exponenciální vyrovnávání dává všem pozorováním stejnou váhu.], [nepravda, novější mají větší váhu],
  [ME je průměrná absolutní chyba.], [nepravda, to je MAE],
  [ME je vždy vyšší než MAE.], [nepravda, ME není nikdy větší],
  [MSE je průměr druhých mocnin chyb modelu.], [pravda],
  [Nejvhodnější je model s nejvyššími MSE a MAE.], [nepravda, s nejnižšími],
  [MSE je při odhadu trendu MNČ nulová.], [nepravda, je nejmenší možná],
  [Kvalita interpolace je schopnost předpovídat budoucí hodnoty.], [nepravda, je to shoda s pozorovanými hodnotami],
)
]
