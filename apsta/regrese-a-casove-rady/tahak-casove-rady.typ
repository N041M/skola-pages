// Tahák: časové řady (APSTA, téma 10). Kompilace: typst compile tahak-casove-rady.typ
// Jedna strana: míry dynamiky, složky řady, klouzavé průměry, trend, dekompozice a míry kvality modelu.
#set page(paper: "a4", margin: 5mm)
#set text(font: ("Helvetica Neue", "Arial"), size: 7.8pt, lang: "cs")
#set par(leading: 0.48em, spacing: 0.48em, justify: false)
#show math.equation: set text(size: 8pt)
#set list(spacing: 0.48em, indent: 0pt, body-indent: 3pt)
#set enum(spacing: 0.48em, indent: 0pt, body-indent: 3pt)

#let navy = rgb("#1f3f6f")
#let teal = rgb("#0f6e73")
#let slate = rgb("#4d4d4d")
#let zebra = rgb("#eef2f8")
#let tint = (rgb("#e0f1f1"), rgb("#74b5b8"))
#set table(stroke: 0.35pt + luma(120), inset: (x: 1.8pt, y: 1.2pt), align: horizon)

#let sec(title, color) = block(width: 100%, fill: color, inset: (x: 3pt, y: 1.8pt), above: 4.5pt, below: 2.5pt, sticky: true,
  text(fill: white, weight: "bold", size: 8.4pt, title))
#let tbox(title, body) = block(width: 100%, fill: tint.at(0), stroke: 0.5pt + tint.at(1), inset: (x: 3pt, y: 2.5pt), above: 3pt, below: 3pt,
  { text(weight: "bold", size: 8pt, title); linebreak(); body })
#let f(body) = block(width: 100%, fill: white, stroke: 0.35pt + luma(200), inset: (x: 2pt, y: 1.6pt), above: 2pt, below: 2pt, align(center, body))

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
  place(line(start: (0pt, 0.85 * h), end: (w, 0.4 * h), stroke: 0.45pt + rgb("#2d6fc0")))
  place(curve(stroke: 0.5pt + black, curve.move(pts.at(0)), ..pts.slice(1).map(p => curve.line(p))))
})

#block(width: 100%, fill: navy, inset: (x: 5pt, y: 3pt), below: 4pt,
  grid(columns: (auto, 1fr), align: horizon, gutter: 8pt,
    text(fill: white, weight: "bold", size: 10pt)[Časové řady],
    text(fill: white, size: 7.6pt)[APSTA, téma 10. Příklady mají čísla ze selftestu: tržby firmy 2010 až 2019 a návštěvníci přírodní rezervace Q1 2015 až Q4 2019.]))

#columns(3, gutter: 8pt)[

#sec([Pojmy a značení], navy)
$z_t$ hodnota řady v čase $t$, $t = 1, 2, dots, n$. $hat(z)_t$ hodnota vypočtená modelem, $e_t = z_t - hat(z)_t$ chyba modelu. $T$ trendová, $S$ sezónní, $C$ cyklická a $R$ náhodná (reziduální) složka.
- *Intervalová řada:* hodnota za období (tržby za měsíc). Hodnoty lze sčítat a závisí na délce období.
- *Okamžiková řada:* stav k okamžiku (počet zaměstnanců k 1. 1.). Průměruje se chronologickým průměrem $(1/2 z_1 + z_2 + dots + z_(n-1) + 1/2 z_n) \/ (n - 1)$.

#sec([Očištění od kalendářních variací], navy)
Měsíce mají různý počet dní, proto se měsíční hodnoty intervalové řady přepočítají na měsíc průměrné délky.
#f[$ z_t^((0)) = z_t dot.c overline(d) / d_t $]
$d_t$ = počet dní daného měsíce, $overline(d)$ = průměrný počet dní v měsíci = 365 ÷ 12 = 30,4167 (přestupný rok 366 ÷ 12 = 30,5).
#table(columns: (auto, 1fr, 1fr, 1fr), align: center, fill: (x, y) => if y == 0 or x == 0 { luma(225) },
  [dní v měsíci], [28], [30], [31],
  [násobí se], [1,0863], [1,0139], [0,9812],
)
*Příklad:* únor, hodnota 1100, nepřestupný rok: 1100 · 30,4167 ÷ 28 = 1194,940.

#sec([Míry dynamiky], navy)
#table(columns: (1fr, auto), inset: (x: 1.8pt, y: 2.6pt), fill: (x, y) => if calc.odd(y) { zebra },
  [první diference = absolutní přírůstek], [$Delta_t = z_t - z_(t-1)$],
  [koeficient růstu], [$k_t = z_t \/ z_(t-1)$],
  [relativní přírůstek], [$delta_t = k_t - 1$],
  [druhá diference], [$Delta_t^((2)) = Delta_t - Delta_(t-1)$],
  [průměrný absolutní přírůstek], [$overline(Delta) = (z_n - z_1) \/ (n - 1)$],
  [průměrný koeficient růstu], [$overline(k) = root(n-1, z_n \/ z_1)$],
  [průměrné tempo růstu v %], [$(overline(k) - 1) dot.c 100$],
)
Pro $t$ = 1 diference ani koeficient růstu neexistují, začíná se od $t$ = 2. \
*Příklad:* $z_1$ = 20,5; $z_2$ = 24,6: $Delta_2$ = 24,6 − 20,5 = 4,1; $k_2$ = 24,6 ÷ 20,5 = 1,2, tedy růst o 20 %. \
*Příklad:* $z_1$ = 100, $z_4$ = 133,1: $overline(Delta)$ = 33,1 ÷ 3 = 11,03; $overline(k)$ = $root(3, "1,331")$ = 1,10, průměrné tempo růstu 10 %. \
Stálé první diference ukazují na lineární trend, stálé druhé diference na kvadratický trend (parabolu).

#sec([Složky časové řady], navy)
#table(columns: (auto, 1fr, 1fr), fill: (x, y) => if y == 0 { luma(225) },
  [*Složka*], [*Popisuje*], [*Lze určit*],
  [trendová $T$], [dlouhodobý směr vývoje], [vždy],
  [sezónní $S$], [pravidelné kolísání s periodou do jednoho roku], [jen z dat častějších než ročních za více let],
  [cyklická $C$], [kolísání kolem trendu s periodou delší než rok], [jen z dlouhé řady za mnoho let],
  [náhodná $R$], [nesystematické výkyvy], [vždy],
)
- 12 měsíčních pozorování z jednoho roku: lze určit jen trendovou a náhodnou složku. Každý měsíc je v datech jednou, sezónnost se od ostatních složek neoddělí.
- Roční data sezónní složku nemají.

#sec([Aditivní a multiplikativní dekompozice], navy)
#f[aditivní: $Z_t = T_t + S_t + C_t + R_t$ \ multiplikativní: $Z_t = T_t dot.c S_t dot.c C_t dot.c R_t$]
#table(columns: (1.7fr, 1fr, 1.1fr), align: (x, y) => if x == 0 { left } else { center }, fill: (x, y) => if y == 0 { luma(225) },
  [], [*Aditivní*], [*Multiplikativní*],
  [chybějící složka se nahradí], [0], [1],
  [průměr náhodné složky za celou řadu], [0], [1],
  [sezónní složka], [v jednotkách řady], [index bez jednotky],
  [součet sezónních složek za rok], [0], [počet sezón],
  [velikost sezónních výkyvů], [stálá], [roste s úrovní řady],
)
#v(1pt)
#grid(columns: (1fr, 1fr), column-gutter: 4pt, align: center,
  [#series(false) \ #text(size: 6.8pt)[aditivní: výkyvy stejně velké]],
  [#series(true) \ #text(size: 6.8pt)[multiplikativní: výkyvy rostou]],
)

#colbreak()
#sec([Klouzavé průměry], teal)
Průměr z $m$ sousedních hodnot, který se posouvá po řadě o jedno období.
- Délka $m$ = délka sezóny: čtvrtletní data 4, měsíční data 12.
- Výpočtem se eliminuje sezónní a náhodná složka. Řada klouzavých průměrů obsahuje trendovou a cyklickou složku.
- Lichá délka: prostý průměr $m$ hodnot kolem $t$. Sudá délka: centrovaný průměr, krajní hodnoty mají váhu $1/2$.
- Na každém konci řady chybí $m \/ 2$ hodnot, u liché délky $(m - 1) \/ 2$.
#f[$ m = 4: quad overline(z)_t = (1/2 z_(t-2) + z_(t-1) + z_t + z_(t+1) + 1/2 z_(t+2)) / 4 $ $ = (z_(t-2) + 2 z_(t-1) + 2 z_t + 2 z_(t+1) + z_(t+2)) / 8 $]
*Příklad:* návštěvníci 2691, 6313, 9234, 2813, 3269. Pro Q3 2015 ($t$ = 3): (1345,5 + 6313 + 9234 + 2813 + 1634,5) ÷ 4 = 21 340 ÷ 4 = 5335.

#sec([Lineární trend], teal)
#f[$ z_t = b_0 + b_1 t + e_t, quad t = 1, 2, dots, n $]
- Koeficienty se odhadnou regresní analýzou (MNČ), čas je nezávisle proměnná.
- $b_1$ = průměrná změna řady za jedno období. $b_1 > 0$: rostoucí trend, $b_1 < 0$: klesající trend. Rovnice přímky = lineární trend.
- Přímka prochází bodem $(overline(t), overline(z))$, kde $overline(t) = (n + 1) \/ 2$. Proto $b_0 = overline(z) - b_1 overline(t)$.
- $b_0$ je hodnota trendu pro $t$ = 0, tedy jedno období před začátkem řady.
*Příklad:* tržby 2010 až 2019, model $z_t = b_0 + 30 t + e_t$, průměr 565. $n$ = 10, $overline(t)$ = 5,5; $b_0$ = 565 − 30 · 5,5 = 400. Tržby se každý rok zvýší v průměru o 30 mil. Kč. \
Nelineární trendy: kvadratický $b_0 + b_1 t + b_2 t^2$, exponenciální $b_0 dot.c b_1^t$.

#sec([Predikce a její meze], teal)
- Predikce z trendu: dosadit $t$ budoucího období. Tržby 2020: $t$ = 11, 400 + 30 · 11 = 730.
- Extrapolace předpokládá, že se podmínky vývoje nezmění. Po zásadní změně (spojení firem, rozšíření výroby) sestavený model není vhodné použít.
- Interpolace = shoda modelu s pozorovanými hodnotami. Extrapolace = předpověď mimo pozorované období.

#sec([Míry kvality modelu], teal)
Chyba modelu $e_t = z_t - hat(z)_t$.
#table(columns: (auto, auto, 1fr), inset: (x: 1.8pt, y: 2.6pt), fill: (x, y) => if y == 0 { luma(225) },
  [*Míra*], [*Vzorec*], [*Název*],
  [ME], [$1/n sum e_t$], [průměrná chyba, kladné a záporné chyby se ruší],
  [MAE], [$1/n sum abs(e_t)$], [průměrná absolutní chyba],
  [MSE], [$1/n sum e_t^2$], [průměr druhých mocnin chyb],
  [RMSE], [$sqrt("MSE")$], [odmocnina z MSE, v jednotkách řady],
  [MAPE], [$100/n sum abs(e_t \/ z_t)$], [průměrná absolutní procentní chyba],
)
- ME nikdy není větší než MAE.
- Vhodnější je model s nižšími hodnotami MAE a MSE.
- MNČ dává nejmenší možné MSE. Nulové je jen tehdy, když model prochází všemi body.
- V tabulce ANOVA regrese je MSE něco jiného: SSE dělené stupni volnosti, ne počtem pozorování.
- Míry interpolační kvality hodnotí shodu s pozorovanými hodnotami, ne schopnost předpovídat budoucnost.

#sec([Exponenciální vyrovnávání], teal)
#f[$ hat(z)_t = w z_t + (1 - w) hat(z)_(t-1), quad 0 < w < 1, quad hat(z)_1 = z_1 $]
- Váhy pozorování klesají směrem do minulosti. Nejnovější pozorování mají největší váhu.
- Klasický dekompoziční model dává všem pozorováním stejnou váhu.
- Větší $w$: rychlejší reakce na změny. Menší $w$: hladší vyrovnaná řada.
*Příklad:* $w$ = 0,4, $z_1$ = 100, $z_2$ = 120: $hat(z)_1$ = 100, $hat(z)_2$ = 0,4 · 120 + 0,6 · 100 = 108.

#colbreak()
#sec([Multiplikativní dekompozice krok za krokem], slate)
#tbox([Návštěvníci rezervace, čtvrtletně Q1 2015 až Q4 2019])[
  + *Počet pozorování:* 5 let · 4 čtvrtletí = 20. $t$ = 1 je Q1 2015.
  + *Klouzavé průměry* délky 4, protože sezóna má 4 čtvrtletí. Jsou centrované.
  + *Trend* se odhadne regresí na řadě klouzavých průměrů: $T_t$ = 5041,561 + 95,116 $t$. Je to přímka s kladnou směrnicí, tedy lineární rostoucí trend.
  + *Sezónní indexy:* $z_t$ ÷ klouzavý průměr, například Q3 2015: 9234 ÷ 5335 = 1,731. Hodnoty stejných čtvrtletí se zprůměrují.
  + *Standardizace:* indexy se upraví tak, aby jejich součet byl počet sezón (4, u měsíců 12) a průměr 1. Q1 = 0,517; Q2 = 1,271; Q3 = 1,701; Q4 = 4 − 0,517 − 1,271 − 1,701 = 0,511.
  + *Výklad indexu:* Q3 = 1,701 → ve 3. čtvrtletí přijde o 70 % více návštěvníků, než je roční průměr. Q4 = 0,511 → o 49 % méně.
  + *Predikce:* $hat(z)_t = T_t dot.c S_j$, cyklická složka se zanedbá (= 1). Q3 2020: $t$ = 20 + 3 = 23; $T_23$ = 5041,561 + 95,116 · 23 = 7229,229; $hat(z)_23$ = 7229,229 · 1,701 = 12 296,919.
]
*Index času:* $t$ = (rok − první rok) · počet sezón + pořadí sezóny. Q3 2020: (2020 − 2015) · 4 + 3 = 23. \
*Značení NS:* standardizovaný sezónní index se značí i NS. Příklad: $T_5$ = 140, NS = 0,80 → $hat(z)_5$ = 140 · 0,80 = 112. \
*Aditivní model* má stejný postup s rozdíly místo podílů: sezónní složka = průměr ($z_t$ − klouzavý průměr), standardizace na součet 0, predikce $T_t + S_j$.

#sec([Tvrzení ze selftestu], slate)
#table(columns: (1.25fr, 1fr), fill: (x, y) => if y == 0 { luma(225) } else if calc.even(y) { zebra },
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

#sec([Časté chyby ve výpočtu], slate)
- Délka klouzavých průměrů zvolená jinak než podle délky sezóny.
- Součet standardizovaných sezónních indexů 1 místo počtu sezón.
- Špatný index $t$ u predikce: počítá se od začátku řady, ne od začátku roku.
- $b_0$ dosazené jako průměr řady. Průměru odpovídá $overline(t) = (n + 1) \/ 2$, ne $t$ = 0.
- Únor očištěný dělením místo násobením: očištěná hodnota února je větší než původní.

]
