#set document(title: "NUMA_Script – návod")
#set page(paper: "a4", margin: (x: 2.2cm, y: 2cm), numbering: "1 / 1")
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "cs")
#set par(justify: true, leading: 0.6em, spacing: 0.9em)
#set heading(numbering: "1.")
#show heading.where(level: 1): it => block(above: 1.3em, below: 0.6em, text(size: 13pt, it))
#show raw: set text(font: "DejaVu Sans Mono", size: 8.6pt)
#show raw.where(block: true): it => block(width: 100%, fill: luma(240), inset: 7pt, radius: 0pt, breakable: false, it)
#set list(spacing: 0.7em)
#set terms(separator: [: ], hanging-indent: 1.2em, spacing: 0.8em)

#text(size: 18pt, weight: "bold")[NUMA_Script – návod]
#v(-0.4em)
Skript řeší čtyři úlohy 2. zápočtového testu z NUMA. Jsou to integrál, interpolace, nelineární rovnice a metoda nejmenších čtverců.

= Proměnné

Sloupec Úloha udává čísla úloh: 1 integrál, 2 interpolace, 3 nelineární rovnice, 4 metoda nejmenších čtverců. Sloupec Bez řádku udává hodnotu, kterou skript použije, když řádek v souboru chybí.

#{
  set text(size: 8.8pt)
  set par(justify: false)
  show raw: set text(size: 7.6pt)
  show table.cell.where(y: 0): set text(weight: "bold")
  table(
    columns: (auto, auto, 1fr, 0.62fr),
    inset: (x: 5pt, y: 3.2pt),
    stroke: 0.5pt + luma(170),
    table.header[Proměnná][Úloha][Význam][Bez řádku],
    [`f`], [1], [integrovaná funkce], [povinná],
    [`f`], [2], [funkce, ze které skript spočítá `y_uzly`], [–],
    [`f`], [3], [levá strana rovnice $f(x) = 0$], [povinná],
    [`a`, `b`], [1], [dolní a horní mez integrálu], [povinné],
    [`a`, `b`], [3], [krajní body intervalu s kořenem], [povinné, kromě `hledat_interval = true`],
    [`n`], [1], [počet podintervalů], [`10`],
    [`tol`], [1, 3], [požadovaná přesnost], [`1e-6`],
    [`metoda`], [1], [`'obdelnik'`, `'lichobeznik'`, `'simpson'`, `'zdvojovani'`, `'zdvojovani_obdelnik'`, `'romberg'`], [`'obdelnik'`],
    [`metoda`], [2], [`'auto'`, `'vandermonde'`, `'lagrange'`, `'newton'`, `'splajn'`, `'linearni'`], [`'auto'`],
    [`metoda`], [3], [`'auto'`, `'puleni'`, `'newton'`, `'iterace'`, `'regula'`], [`'auto'`],
    [`df`], [3], [první derivace $f$], [ze Symbolic Math Toolboxu],
    [`d2f`], [1, 3], [druhá derivace $f$], [ze Symbolic Math Toolboxu],
    [`d4f`], [1], [čtvrtá derivace $f$], [ze Symbolic Math Toolboxu],
    [`g`], [3], [rovnice upravená na tvar $x = g(x)$ pro prostou iteraci], [$x - lambda f(x)$, když $f'$ na intervalu nemění znaménko],
    [`dg`], [3], [derivace $g$], [ze Symbolic Math Toolboxu],
    [`x0`], [3], [počáteční aproximace Newtonovy metody a prosté iterace], [krajní bod s $f(x_0) dot f''(x_0) > 0$ (Newton), střed intervalu (iterace)],
    [`hledat_interval`], [3], [`true` vypíše tabulku hodnot $f(x)$ a intervaly, ve kterých $f$ mění znaménko], [`false`],
    [`hledat_od`, `hledat_do`], [3], [začátek a konec tabulky hodnot], [`-3`, `3`],
    [`hledat_krok`], [3], [krok tabulky hodnot], [`0.5`],
    [`x_uzly`], [2, 4], [uzly interpolace, body $x_i$], [povinná],
    [`y_uzly`], [2, 4], [hodnoty v uzlech, naměřené hodnoty $y_i$], [povinná, v úloze 2 ji nahradí `f`],
    [`x_cil`], [2, 4], [bod, ve kterém zadání chce hodnotu], [hodnota se nepočítá],
    [`pribude_uzel`], [2], [`true`, když zadání k tabulce později přidá uzel], [`false`],
    [`stupen`], [4], [stupeň polynomu, 1 je přímka, 2 parabola], [povinná `stupen`, nebo `baze`],
    [`baze`], [4], [funkce modelu, například `{@(x) 1, @(x) exp(x)}`], [povinná `stupen`, nebo `baze`],
    [`mist`], [1–4], [počet desetinných míst ve výpisu, celé číslo od 0 do 15], [`6`],
    [`radku`], [1, 3], [největší počet řádků tabulek ve výpisu], [`Inf`],
    [`graf`], [1–4], [`false` vypne graf], [`true`],
    [`pouzit_syms`], [1, 3], [`false` vypne Symbolic Math Toolbox], [`true`],
    [`uloha`], [1–4], [číslo úlohy, když ji skript podle proměnných pozná špatně], [podle proměnných],
  )
}

= Příprava

Skript a šablony jsou ke stažení na #link("https://github.com/N041M/skola-pages/tree/main/numa/numa-script")[github.com/N041M/skola-pages/tree/main/numa/numa-script]. Soubor `NUMA_Script.m` a soubory s příklady patří do jedné složky. Tato složka musí být v MATLABu nastavená jako Current Folder.

Každý příklad má vlastní soubor, například nový prázdný soubor (New Script). Více příkladů se vejde do jednoho souboru, když každý začíná řádkem `%%` a spouští se tlačítkem Run Section. Skript po každém spuštění smaže proměnné zadání, takže se příklady navzájem neovlivní. Šablony `sablona_integral.m`, `sablona_interpolace.m`, `sablona_rovnice.m` a `sablona_mnc.m` nejsou nutné, ale mají připravené všechny proměnné své úlohy, takže stačí zkopírovat šablonu a přepsat hodnoty. Jméno souboru začíná písmenem a nemá mezery ani diakritiku, například `priklad1.m`. Jméno funkce MATLABu nejde použít, například soubor `integral.m` skončí chybou `Execution of script integral as a function is not supported`.

= Zápis příkladu

Data příkladu se do souboru zapíšou jako proměnné a poslední řádek je `NUMA_Script`. Soubor se spustí tlačítkem Run. Skript pozná úlohu podle proměnných. Za proměnnou, která v souboru chybí, dosadí výchozí hodnotu. Všechny proměnné s výchozími hodnotami jsou v tabulce v oddílu 1.

Funkce se píšou s operátory `* / ^` bez teček a desetinná čísla s tečkou.

*Integrál* (`sablona_integral.m`). Metoda je `'obdelnik'`, `'lichobeznik'`, `'simpson'`, `'zdvojovani'`, `'zdvojovani_obdelnik'` nebo `'romberg'`. Integrál potřebuje řádek `metoda` nebo `n`, jinak ho skript vyřeší jako rovnici. Bez řádku `metoda` počítá skript obdélníkovou metodou a bez řádku `n` s 10 podintervaly.
```
clear;
f = @(x) 1/(1 + x);
a = 0;
b = 1;
n = 4;
metoda = 'lichobeznik';
d2f = @(x) 2/(1 + x)^3;
NUMA_Script
```
Výpis obsahuje mimo jiné `I ~ 0.697024`, `|chyba| <= 0.010417` a `n pro přesnost 1e-06 je 409`.

Metody `'zdvojovani'`, `'zdvojovani_obdelnik'` a `'romberg'` řádek `n` nepoužívají. Zdvojnásobují počet podintervalů, dokud rozdíl dvou po sobě jdoucích výsledků neklesne na přesnost `tol` (výchozí hodnota je `1e-6`).
```
clear;
f = @(x) 1/(1 + x);
a = 0;
b = 1;
metoda = 'zdvojovani';
tol = 1e-4;
NUMA_Script
```
Výpis obsahuje `I ~ 0.693162` a `počet zdvojnásobení k = 6, tedy 64 podintervalů`.

*Interpolace* (`sablona_interpolace.m`). Bez řádku `metoda` platí `metoda = 'auto'`. Skript pak zvolí metodu sám a ve výsledcích vypíše důvod. Další metody jsou `'vandermonde'`, `'lagrange'`, `'newton'`, `'splajn'` a `'linearni'`. Bez `x_cil` vypíše skript jen polynom nebo splajn. Místo `y_uzly` stačí funkce, například `f = @(x) exp(x)`, a skript hodnoty v uzlech spočítá sám. Řádek `pribude_uzel = true` patří k zadání, které k tabulce později přidá uzel. Metoda `'auto'` pak zvolí Newtonův tvar, ke kterému se nový uzel připíše jako jeden člen.
```
clear;
x_uzly = [0 1 2 4];
y_uzly = [1 2 0 3];
x_cil = 1.5;
NUMA_Script
```
Výpis obsahuje `p(x) = 1 + 3.833333*x - 3.5*x^2 + 0.666667*x^3` a `p(1.5) = 1.125`.

*Nelineární rovnice* (`sablona_rovnice.m`). Do `f` patří levá strana rovnice $f(x) = 0$, do `a` a `b` krajní body intervalu s kořenem. Metoda je `'auto'`, `'puleni'`, `'newton'`, `'iterace'` nebo `'regula'`. Zadání „s přesností na $p$ desetinných míst“ znamená `tol = 0.5*10^(-p)`. Když interval s kořenem není známý, řádek `hledat_interval = true` vypíše tabulku hodnot $f(x)$ od $-3$ do $3$ s krokem $0.5$ a intervaly, ve kterých $f$ mění znaménko. Jiný rozsah a krok nastaví řádky `hledat_od`, `hledat_do` a `hledat_krok`.
```
clear;
f = @(x) exp(x) - 3*x;
a = 0;
b = 1;
tol = 0.5e-4;
df = @(x) exp(x) - 3;
d2f = @(x) exp(x);
NUMA_Script
```
Výpis obsahuje `metoda: Newtonova metoda` a `kořen x = 0.619061 ± 5e-05`.

Řádek `x0` je počáteční aproximace Newtonovy metody a prosté iterace. Bez něj začne Newtonova metoda v krajním bodě, ve kterém $f(x_0) dot f''(x_0) > 0$, a prostá iterace ve středu intervalu. Prostá iterace bere rovnici upravenou na tvar $x = g(x)$ z řádku `g`. Bez něj skript sestrojí $g(x) = x - lambda f(x)$, když $f'$ na intervalu nemění znaménko.
```
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0.5e-4;
metoda = 'iterace';
g = @(x) cos(x);
dg = @(x) -sin(x);
x0 = 0.5;
NUMA_Script
```
Výpis obsahuje `g(x) = cos(x)` a `kořen x = 0.739069 ± 5e-05`.

*Metoda nejmenších čtverců* (`sablona_mnc.m`). Řádek `stupen` (1 je přímka, 2 parabola) nebo `baze` vedle bodů znamená metodu nejmenších čtverců. Bez nich skript body interpoluje. Jiný model se zadá jako `baze = {@(x) 1, @(x) exp(x)}` pro $y = a_1 + a_2 e^x$. Stejná hodnota $x$ se v `x_uzly` smí opakovat.
```
clear;
x_uzly = [0 1 2 2.5 3];
y_uzly = [2.9 3.7 4.1 4.4 5.0];
stupen = 1;
x_cil = 2;
NUMA_Script
```
Výpis obsahuje `y(x) = 2.926724 + 0.643103*x`, `y(2) = 4.212931` a `reziduum ||r|| = 0.263105`.

Ve všech úlohách fungují nepovinné řádky `mist = 6` (počet desetinných míst ve výpisu, celé číslo od 0 do 15) a `graf = false` (bez grafu). U integrálu a rovnice zkrátí řádek `radku = 6` tabulky na první a poslední řádky. Když skript pozná úlohu špatně, určí ji řádek `uloha = 1`, `2`, `3` nebo `4`.

= Výpis

/ VÝSLEDKY: Odpovědi na otázky zadání. Patří na papír.
/ POSTUP: Číslované kroky řešení s dosazenými čísly. Patří na papír.
/ KONTROLA: Porovnání s funkcí MATLABu a graf. Na papír nepatří.
/ POZOR: Řádek u výsledků, který říká, co je se zadáním v nepořádku a co s tím udělat.

= Časté chyby

/ Desetinná čárka: `a = 0,5;` uloží do `a` nulu a MATLAB vypíše `a = 0`. Skript to nepozná a počítá s $a = 0$. V hranatých závorkách vzniknou z `[0,5 1]` tři čísla a skript ohlásí, že se počty uzlů a hodnot nerovnají. Správně je `0.5`.
/ ln místo log: MATLAB funkci `ln` nezná a skript skončí chybou. Přirozený logaritmus je `log(x)`, tangens `tan(x)` a $e^x$ je `exp(x)`.
/ Soubor v jiné složce: MATLAB vypíše `Unrecognized function or variable 'NUMA_Script'`. Soubor s příkladem patří do složky s `NUMA_Script.m` a ta musí být Current Folder.
/ Překlep ve jménu: Proměnnou, jejíž jméno se od správného liší jen velikostí písmen nebo podtržítkem, například `Tol` nebo `xuzly`, skript nepoužije a ohlásí řádkem `POZOR: Proměnnou Tol skript nepoužil. Nemá se jmenovat tol?` Jiné chybné jméno nehlásí a místo něj použije výchozí hodnotu.
/ Rovnice se znakem ==: Funkce se znakem `==` vrací pravdivostní hodnotu a skript skončí chybou. Rovnice $e^x = 3x$ se zapíše jako `f = @(x) exp(x) - 3*x`, tedy levá strana minus pravá strana.

= Bez Symbolic Math Toolboxu

Derivace počítá skript pomocí Symbolic Math Toolboxu. Na počítači bez něj se derivace zadají jako funkce:

- integrál: `d2f` pro obdélníkovou a lichoběžníkovou metodu, `d4f` pro Simpsonovu metodu,
- rovnice: `df` a `d2f` pro Newtonovu metodu a Fourierovy podmínky, `dg` pro prostou iteraci s vlastní funkcí `g`.

Zadanou derivaci skript porovná s numerickou derivací a při velkém rozdílu vypíše řádek POZOR. Když integrálu chybí derivace, skript skončí chybou, která ji jmenuje. Když výpočet skončí chybou u příkazu `sym`, pomůže řádek `pouzit_syms = false` a zadané derivace.
