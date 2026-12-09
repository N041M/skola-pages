# škola-pages

Statický web na GitHub Pages se studijními materiály. Je česky a bez sestavování. README.md je popis pro lidi. Návod níže stačí k přidání položky bez procházení repozitáře.

- Text webu je neutrální. Neoslovuje čtenáře ani tykáním, ani vykáním.
- Web je kolekce rozkliknutelných testů a materiálů, které vytvořily jiné relace Claude. Soubory jsou ve složkách `předmět/téma/` a úvodní stránka je zobrazuje jako složky s kartami. Úvodní texty a odkazy na stažení se nepřidávají.
- Design je světlý s tmavou variantou, písmo je systémové, rohy jsou hranaté a výplně jsou jednobarevné.

## Mapa repozitáře

- `index.html` je úvodní stránka psaná ručně. Předmět je `<details class="folder folder-subject" open>`, v něm je téma `<details class="folder folder-topic" open>` a v tématu je `<ul class="grid">` s kartami.
- `assets/site.css` má barevné proměnné v `:root` a tmavou variantu v `@media (prefers-color-scheme: dark)`. Třídy jsou `.folder`, `.grid`, `.card`, `.crumb` a `.doc` pro text průvodce.
- `assets/md.js` má funkci `renderMarkdown`, kterou používají stránky průvodců.
- `apsta/testy-hypotez/` je vzorové téma. Má od každého typu položky jeden soubor.
- `.github/workflows/deploy-pages.yml` publikuje celý repozitář při každém pushi do `main`.

Velké soubory se nečtou celé. Soubor `tahak-testy-hypotez.pdf` se nečte vůbec. U `kviz-testy-hypotez.html` (68 kB) stačí CSS a HTML na začátku, komentář se schématem otázek nad `const BANK` a logika od `const STORE`.

## Pojmenování

Složky a soubory jsou malými písmeny bez diakritiky a slova odděluje pomlčka, například `apsta/testy-hypotez/kviz-testy-hypotez.html`. Text na stránkách diakritiku má.

## Karta na úvodní stránce

Každý soubor, na který se kliká, má v `index.html` jednu kartu ve svém tématu:

```html
<li><a class="card" href="predmet/tema/soubor.html"><span class="type">Kvíz</span><strong>Název</strong><span class="d">Jedna věta o obsahu.</span></a></li>
```

Použité typy jsou `PDF`, `Průvodce`, `Kvíz`, `Skript` a `ZIP`. Typ `Skript` má jen karta `numa/numa-script/NUMA_Script.m` a typ `ZIP` jen karta `numa/numa-script/NUMA_Script.zip`. Obě jsou výjimkou z pravidla o odkazech na stažení, protože si je uživatel vyžádal vedle karty návodu. Nové téma je kopie celého bloku `folder-topic` a nový předmět je kopie bloku `folder-subject`.

## Typy položek

Kvíz je jeden samostatný soubor HTML s CSS a JS uvnitř a bez externích závislostí. Nový kvíz vznikne kopií `apsta/testy-hypotez/kviz-testy-hypotez.html`, ve které se změní `<title>`, `<h1>`, `TOPICS`, `BANK` a `STORE`. `STORE` je klíč v localStorage a každý kvíz musí mít jiný, proto se rovná názvu souboru. Otázka má pole `t` (okruh z `TOPICS`), `k` (`single`, `multi` nebo `num`), `q` (text, smí obsahovat HTML), `o` (možnosti), `a` (index nebo pole indexů), `e` (vysvětlení) a `fixed` (možnosti se nemíchají).

Otázka `num` je v kvízu testů hypotéz šablona s poli `t`, `k`, `id` a `gen()`. `id` je stálý klíč, pod kterým si kvíz v localStorage pamatuje už použitá zadání, a po vydání se nemění. `gen()` vylosuje čísla a vrátí `q`, `a` (číslo), `dp` (počet desetinných míst odpovědi, 0 znamená přesné celé číslo) a `e`. Nápovědu a toleranci (1 % odpovědi, nejméně 10^−dp) doplní kvíz sám. Pomocné funkce jsou hned pod `BANK`: `randInt`, `randDec`, `pick`, `sign`, `around` (hodnota kolem kritické hodnoty, aby zhruba polovina zadání vedla k zamítnutí), `cz` (číslo s desetinnou čárkou), `decide` (věta o rozhodnutí) a kvantily `tQ`, `chiQ`, `fQ` a `Phi`. Kvíz regrese má zatím pevná čísla s poli `a`, `tol` a `hint`. Kvíz NUMA v `numa/chyby-a-soustavy-rovnic/` nemá statistické funkce a místo nich má maticové pomocné funkce `mat`, `vec`, `par`, `matMul`, `mulVec`, `tr`, `drawLU`, `drawDominant` a `inverse3`.

Studijní průvodce je soubor `studijni-pruvodce.md` a stránka `pruvodce.html` vedle něj. Stránka je kopie `apsta/testy-hypotez/pruvodce.html`, ve které se mění jen `<title>`. Druhý průvodce v tématu má vlastní název, například `postupy.md` a `postupy.html` v `numa/chyby-a-soustavy-rovnic/`, a stránka pak v `fetch` načítá tento soubor. `md.js` umí nadpisy `#` až `####`, odstavce, seznamy (`-`, `*`, `1.`), tabulky, bloky kódu mezi řádky `` ``` ``, `**tučné**`, `==zvýraznění==`, `` `kód` `` a odkazy `[text](https://…)`. Text bloku kódu se vypíše tak, jak je, bez tučného písma a zvýraznění. Ruční výpočet s maticemi je blok otevřený řádkem ```` ```matice ````, který se vykreslí jako řetězec matic v hranatých závorkách. Matice se píše `[1 −2 3; 0 −1 0]`, `*` před číslem označí pivot a `!` změněné číslo. Řádek `| ; ř₂ − 6·ř₁` dá řádkové úpravy vedle řádků poslední matice předchozího řádku, `→ krok 1` je šipka s popiskem a `- text` je poznámka pod řetězcem. Vzor je příklad GEM v `numa/chyby-a-soustavy-rovnic/studijni-pruvodce.md`. Svislítko uvnitř buňky tabulky se píše `\|`. Řádek `![popisek](obrazky/soubor.svg)` vloží obrázek s popiskem. Obrázky jsou SVG ve složce `obrazky/` tématu a tmavou variantu mají v `@media (prefers-color-scheme: dark)` uvnitř souboru. Řádky začínající `>` tvoří rámeček a první z nich je jeho nadpis. Nadpis `Shrnutí` dává modrý rámeček, `Pozor` červený a `Na písemku` nebo `Do zprávy` zelený. Uvnitř rámečku fungují seznamy. Kurzíva, vnořené seznamy a vzorce v LaTeXu se nevykreslí. Když průvodce potřebuje další prvek, rozšíří se `md.js`, protože ho sdílejí všechny průvodce.

PDF má vedle sebe zdrojový soubor Typst se stejným názvem a příponou `.typ`. Kompiluje se příkazem `typst compile soubor.typ`. Typst nemusí být nainstalovaný a ověří se to příkazem `which typst`.

Tahák smí mít více listů A4. Nový nebo přepracovaný tahák APSTA má grafickou úpravu jako `apsta/testy-hypotez/tahak-testy-hypotez-kompaktni.pdf` a vzor kódu je `apsta/regrese-a-casove-rady/tahak-korelace-a-regrese.typ`. První strana začíná tabulkou úloh podle otázky v zadání nebo tabulky SPSS. Barva pole říká, o jakém parametru úloha je, a legenda v hlavičce barvy pojmenuje. V miniaturách tabulek SPSS má dopočítaná hodnota čárkovaný rámeček a čtená hodnota červený. Pruhy oddílů jsou všechny tmavě modré.

Každá stránka HTML má na začátku `<main>` odkaz zpět: `<p class="crumb"><a href="../../">Škola</a></p>`.

## Kontrola a nasazení

Web se spouští z kořene repozitáře příkazem `python3 -m http.server` a otevírá se na http://localhost:8000/. Průvodce se přímo ze souboru nenačte. Kontroluje se světlá i tmavá varianta a šířka telefonu.

Zprávy commitů jsou anglicky jako dosavadní historie. Push do `main` nasadí web na https://n041m.github.io/skola-pages/.
