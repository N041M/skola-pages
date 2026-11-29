# Grafové úlohy: studijní průvodce k zápočtové písemce z DMO

Průvodce řeší všechny úlohy z listu „Opakování před zápočtovou písemkou“ (27 stran), z doplňku se dvěma grafy a maticemi a z ukázky zápočtové písemky, která je vidět na záznamu druhého opakovacího cvičení. Postupy odpovídají tomu, co vyučující psal na obrazovku na záznamech obou cvičení. Zvuk záznamů přepsaný není, takže slovní výklad v průvodci chybí. Všechna čísla jsou přepočítaná v Pythonu z grafů a matic opsaných ze zadání. Grafy bez popisků vrcholů mají popisky doplněné v průvodci, a to po řádcích shora dolů a zleva doprava.

## 0. Co obsahuje zápočtová písemka

Podle příspěvku vyučující v Teams, který je vidět na konci záznamu prvního cvičení, má zápočtová písemka pět otázek:

| Počet | Typ otázky | Kapitola |
|---|---|---|
| 1 | Najít dvě maximální nezávislé množiny a nezávislost, dvě kliky a klikovost, silně souvislé komponenty a kondenzaci nebo střídavé cesty a kružnice dané délky k zadanému párování | 8, 9, 10 |
| 1 | Algoritmus na hledání artikulací a bloků | 7 |
| 1 | Jeden algoritmus: eulerovský tah v orientovaném grafu, Dijkstrův algoritmus v orientovaném grafu, test acykličnosti, topologické uspořádání, CPM, maďarská metoda nebo sekvenční barvení | 2, 5, 11 až 14 |
| 2 | Aplikační úloha na minimální kostru, bipartitní grafy, artikulace, barvení, labyrinty, eulerovský tah, čínského pošťáka, minimální pokrytí, hamiltonovské cesty, párování nebo nejkratší cesty | 1 až 6 |

Úlohy na labyrinty a minimální pokrytí v podkladech nejsou, a proto je průvodce neřeší.

Ukázka zápočtové písemky z druhého cvičení má tyto úlohy:

1. Střídavá cesta délky 3 a dvě střídavé cesty délky 2 k párování P = {ab, ed} (3 body). Řešení je v kapitole 10.
2. Artikulace a bloky algoritmem ARTIKULACE A BLOKY od vrcholu a podle abecedy (5 bodů). Řešení je v kapitole 7.
3. Barevnost grafu sekvenčním barvením a vysvětlení, proč je z obrázku hned vidět barevnost 4 (5 bodů). Řešení je v kapitole 2.
4. Vyznačené cesty mezi 11 místy s nejkratší celkovou délkou: do které oblasti úloha patří a jakým algoritmem se řeší (4 body). Řešení je v kapitole 4.
5. Nejkratší kontrolní trasa po všech cestách v lázních: do které oblasti úloha patří (3 body). Řešení je v kapitole 5.

> Na písemku
> - U aplikační úlohy se píše oblast teorie grafů, použitý algoritmus a jeho kroky, ne jen výsledek.
> - Algoritmy se procházejí podle abecedy, pokud zadání neříká jinak. Ukázka písemky to u artikulací požaduje výslovně („začněte vrcholem a a dodržujte lexikografické pravidlo“).
> - Graf zadaný maticí sousednosti se vyplatí nejdřív nakreslit. Na cvičení se to tak dělalo u klik, nezávislých množin a párování.

## 1. Poznat oblast úlohy

Strany 2 až 15 listu jsou slovní úlohy s řádkem „Úloha patří do oblasti“. Oblast se pozná podle toho, co má řešení splnit.

| Zadání chce | Oblast | Postup |
|---|---|---|
| Projít každou ulici, chodbu nebo cestu aspoň jednou a ujít co nejméně | Čínský pošťák | Zdvojit nejkratší cesty mezi vrcholy lichého stupně a najít eulerovský tah (kapitola 5) |
| Projít každým mostem nebo hranou právě jednou | Eulerovský tah | Spočítat stupně vrcholů (kapitola 5) |
| Navštívit každé místo právě jednou | Hamiltonovská cesta nebo kružnice | Zkoušet, vrcholy stupně 2 určují hrany (kapitola 6) |
| Propojit všechna místa s nejmenší celkovou délkou | Minimální kostra | Kruskalův nebo Primův algoritmus (kapitola 4) |
| Některé dvojice nesmí být ve stejném čase, místnosti nebo skupině | Barvení vrcholů | Barevnost odhadnout klikou a najít obarvení (kapitola 2) |
| Rozdělit do dvou skupin, aby se ve skupině nikdo neznal | Bipartitní graf | Hledat lichou kružnici (kapitola 3) |
| Vyřazení jednoho vrcholu rozpojí síť | Artikulace | Odebrat vrchol a zkontrolovat souvislost (kapitola 7) |
| Přiřadit auta garážím nebo pracovníky místům s nejmenším součtem | Přiřazovací problém | Maďarská metoda (kapitola 11) |
| Nejkratší nebo nejdelší cesta | Extremální cesty | Acyklický graf topologicky, jinak Dijkstra (kapitoly 12 a 13) |
| Projekt s činnostmi a jejich dobami | Kritická cesta | CPM (kapitola 14) |
| Co nejvíc přepravit sítí s kapacitami | Maximální tok | Zlepšující cesty (kapitola 15) |

Výsledky slovních úloh ze stran 2 až 15:

| Strana | Úloha | Oblast | Výsledek |
|---|---|---|---|
| 2 | Letní kurz, 8 předmětů | Barvení | Přednášky trvají 3 hodiny denně |
| 3 | Vodovodní trubky | Minimální kostra | Délka 14 |
| 4 | Zvonky se jménem Novák | Čínský pošťák | Procházka 62 = 56 + 6 |
| 5 | Večeře u dvou stolů | Bipartitní graf | Nejde to, a, d a f se znají navzájem |
| 6 | Galerie | Čínský pošťák | Trasa 24 = 19 + 5 |
| 7 | Zajíček roznáší noviny | Hamiltonovská kružnice | a, b, d, f, h, c, e, g, a |
| 8 | 7 nebezpečných látek | Barvení | 4 místnosti |
| 9 | Výluka stanice XX | Artikulace | Druhé oznámení s autobusy mezi A a B |
| 10 | Elektrifikace vesnic | Minimální kostra | Délka 42 |
| 11 | Režisér a 6 herců | Barvení | Jde to, stačí 4 herci |
| 12 | Obchůzka ZOO | Hamiltonovská kružnice | a, b, c, d, f, g, e, j, i, h, a |
| 13 | 9 mostů | Eulerovský tah | Podařilo se jen spolužákovi z ostrova B |
| 14 | Autobusová stanoviště | Barvení | Stačí 3 stanoviště, 3 se dají zrušit |
| 15 | Jazykový kurz, 9 účastníků | Barvení | Jde to, například {A, B, C}, {D, E, G}, {F, H, I} |

## 2. Barvení vrcholů

Obarvení grafu přiřadí každému vrcholu barvu (číslo) tak, že sousední vrcholy mají různé barvy. **Barevnost χ(G)** je nejmenší počet barev, kterým jde graf obarvit. Ve slovní úloze je vrchol věc, která potřebuje „místo“ (čas, místnost, stanoviště, herce), a hrana spojuje dvě věci, které nesmí mít stejné místo. Barevnost je pak nejmenší počet míst.

Barevnost se odhaduje zdola i shora:

- **Klika** je množina vrcholů, které jsou spojené každý s každým. **Klikovost ω(G)** je velikost největší kliky. Vrcholy kliky potřebují různé barvy, a proto platí ω(G) ≤ χ(G).
- Graf, který jde nakreslit bez křížení hran, je **rovinný**. Podle věty o čtyřech barvách má každý rovinný graf χ(G) ≤ 4. Na cvičení se z toho u obou grafů ze strany 16 vycházelo zápisem „ROVIN ⇒ χ ≤ 4“.
- Když se najde obarvení s tolika barvami, kolik je ω(G), je barevnost určená přesně.

### Sekvenční barvení

Sekvenční barvení na cvičení postupuje takto. U každého neobarveného vrcholu je dvojice **s|d**. Číslo s je počet různých barev, které už mají sousedé vrcholu. Číslo d je počet jeho neobarvených sousedů. Na začátku je s = 0 a d je stupeň vrcholu.

> Na písemku
> 1. Ke každému vrcholu napsat 0|stupeň.
> 2. Vybrat vrchol s největším s. Při shodě vybrat vrchol s největším d.
> 3. Dát mu nejmenší barvu 1, 2, 3, …, kterou nemá žádný jeho obarvený soused.
> 4. U jeho neobarvených sousedů přepočítat s|d a pokračovat krokem 2, dokud nejsou obarvené všechny vrcholy.
> 5. Odhadnout barevnost zdola klikou. Když se počet použitých barev rovná klikovosti, je to barevnost.

Při shodě s i d nechal vyučující výběr na sobě. Průvodce v takovém případě bere vrchol, který je dřív v abecedě.

### Strana 16, první graf

Vrcholy jsou označené po řádcích: a nahoře, b vpravo nahoře, c a d uprostřed, e vlevo, f vpravo, g a h dole. Vrcholy a, d, e a h tvoří kliku K₄, takže ω = 4 a χ ≥ 4.

| Krok | s\|d neobarvených vrcholů před výběrem | Vybraný vrchol | Barva |
|---|---|---|---|
| 1 | a 0\|5, b 0\|2, c 0\|2, d 0\|5, e 0\|4, f 0\|3, g 0\|2, h 0\|5 | a (shoda s d a h, rozhoduje abeceda) | 1 |
| 2 | b 1\|1, c 0\|2, d 1\|4, e 1\|3, f 1\|2, g 0\|2, h 1\|4 | d (shoda s h) | 2 |
| 3 | b 1\|1, c 1\|1, e 2\|2, f 1\|2, g 1\|1, h 2\|3 | h | 3 |
| 4 | b 1\|1, c 1\|1, e 3\|1, f 2\|1, g 2\|0 | e | 4 |
| 5 | b 1\|1, c 2\|0, f 2\|1, g 2\|0 | f | 2 |
| 6 | b 2\|0, c 2\|0, g 2\|0 | b | 3 |
| 7 | c 2\|0, g 2\|0 | c | 1 |
| 8 | g 2\|0 | g | 1 |

![Strana 16, první graf po sekvenčním barvení. Číslo u vrcholu je barva.](obrazky/p16a-sekvencni.svg)

Algoritmus použil 4 barvy a graf obsahuje K₄, takže χ = 4. Stejné obarvení vyšlo na cvičení.

### Strana 16, druhý graf

Vrcholy jsou označené po řádcích: horní řada a, b, c, prostřední řada d (vlevo) a e (vpravo), dolní řada f, g, h. Největší kliky jsou trojúhelníky, například a, b, g, takže ω = 3. Graf jde překreslit bez křížení (na cvičení se tak překreslil), takže 3 ≤ χ ≤ 4.

| Krok | s\|d neobarvených vrcholů před výběrem | Vybraný vrchol | Barva |
|---|---|---|---|
| 1 | a 0\|4, b 0\|5, c 0\|3, d 0\|2, e 0\|2, f 0\|2, g 0\|5, h 0\|3 | b (shoda s g) | 1 |
| 2 | a 1\|3, c 1\|2, d 0\|2, e 0\|2, f 1\|1, g 1\|4, h 1\|2 | g | 2 |
| 3 | a 2\|2, c 2\|1, d 1\|1, e 0\|2, f 1\|1, h 2\|1 | a | 3 |
| 4 | c 2\|1, d 2\|0, e 0\|2, f 2\|0, h 2\|1 | c (shoda s h) | 3 |
| 5 | d 2\|0, e 1\|1, f 2\|0, h 2\|1 | h | 3 |
| 6 | d 2\|0, e 1\|0, f 2\|0 | d | 1 |
| 7 | e 1\|0, f 2\|0 | f | 2 |
| 8 | e 1\|0 | e | 1 |

![Strana 16, druhý graf po sekvenčním barvení](obrazky/p16b-sekvencni.svg)

Stačily 3 barvy a ω = 3, takže χ = 3. Na cvičení vyučující začal dolním prostředním vrcholem g, takže tam má g barvu 1 a b barvu 2.

### Ukázka písemky, úloha 3

Vrcholy jsou označené po řádcích: a nahoře, b vpravo nahoře, c uprostřed, d vlevo od středu, e vlevo, f dole vlevo, g dole vpravo. Hrany jsou ab, ac, ad, bc, bg, cd, cf, cg, de, df, dg, ef a fg.

| Krok | s\|d neobarvených vrcholů před výběrem | Vybraný vrchol | Barva |
|---|---|---|---|
| 1 | a 0\|3, b 0\|3, c 0\|5, d 0\|5, e 0\|2, f 0\|4, g 0\|4 | c (shoda s d) | 1 |
| 2 | a 1\|2, b 1\|2, d 1\|4, e 0\|2, f 1\|3, g 1\|3 | d | 2 |
| 3 | a 2\|1, b 1\|2, e 1\|1, f 2\|2, g 2\|2 | f (shoda s g) | 3 |
| 4 | a 2\|1, b 1\|2, e 2\|0, g 3\|1 | g | 4 |
| 5 | a 2\|1, b 2\|1, e 2\|0 | a (shoda s b) | 3 |
| 6 | b 3\|0, e 2\|0 | b | 2 |
| 7 | e 2\|0 | e | 1 |

![Ukázka písemky, úloha 3, po sekvenčním barvení](obrazky/z3-sekvencni.svg)

Barevnost 4 je vidět hned z obrázku ze dvou důvodů. Vrcholy c, d, f a g jsou spojené každý s každým, takže graf obsahuje K₄ a χ ≥ 4. Graf je rovinný (vrcholy a a b jdou překreslit dovnitř trojúhelníku c, d, g bez křížení), takže χ ≤ 4.

### Slovní úlohy na barvení

#### Strana 2, letní kurz

Vrcholy jsou předměty a hrany jsou zakázané dvojice ae, df, ch, eh, fg, cg, ac, bg a bf. Předměty b, f a g tvoří trojúhelník, takže jsou potřeba aspoň 3 hodiny. Sekvenční barvení dá 3 barvy: v 1. hodině c, e a f, ve 2. hodině a, d, g a h, ve 3. hodině b. Přednášky tedy trvají 3 hodiny denně.

![Strana 2: předměty obarvené třemi barvami](obrazky/p2-rozvrh.svg)

#### Strana 8, nebezpečné látky

Látky a, b, d a e tvoří K₄, takže jsou potřeba aspoň 4 místnosti. Sekvenční barvení dá 4 barvy: místnost 1 pro e a c, místnost 2 pro a a f, místnost 3 pro b a g, místnost 4 pro d. Nejméně jsou nutné 4 místnosti.

![Strana 8: sekvenční barvení látek](obrazky/p8-barveni.svg)

#### Strana 11, režisér

Postavy b, c, d a h jsou na jevišti každá s každou, takže jsou potřeba aspoň 4 herci. Sekvenční barvení dá 4 barvy: herec 1 hraje a a d, herec 2 hraje c a e, herec 3 hraje b, f a g, herec 4 hraje h. Hru jde se šesti herci zahrát a stačili by i čtyři.

![Strana 11: postavy obarvené čtyřmi barvami](obrazky/p11-herci.svg)

#### Strana 14, autobusová stanoviště

Graf obsahuje trojúhelníky, například a, b, d, takže jsou potřeba aspoň 3 stanoviště. Sekvenční barvení dá 3 barvy: stanoviště 1 pro d, e a h, stanoviště 2 pro b, g, i a j, stanoviště 3 pro a, c a f. Ze 6 stanovišť jdou 3 zrušit.

![Strana 14: linky obarvené třemi barvami](obrazky/p14-stanoviste.svg)

#### Strana 15, jazykový kurz

Vrcholy jsou účastníci a hrany jsou dvojice, které se znají: AD, AF, AG, BE, BF, CI, EF, FG a GI. Úloha chce obarvení třemi barvami, ve kterém má každá barva právě 3 vrcholy. Takové rozdělení existuje, například {A, B, C}, {D, E, G}, {F, H, I}. Ve skupině {A, B, C} se nikdo nezná, protože mezi A, B a C není žádná hrana. Stejně se ověří i další dvě skupiny. Vyhovujících rozdělení je celkem 12.

> Pozor
> - Algoritmus sekvenčního barvení nemusí najít nejmenší počet barev. Výsledek je jen horní odhad. Barevnost je určená, až když se počet barev rovná dolnímu odhadu z kliky.
> - Rovinnost se posuzuje podle toho, jestli graf jde překreslit bez křížení. Křížení hran na konkrétním obrázku ještě neznamená, že graf rovinný není.

## 3. Bipartitní grafy

Graf je **bipartitní**, když jeho vrcholy jdou rozdělit do dvou skupin tak, že každá hrana vede mezi skupinami. Je to totéž jako obarvení dvěma barvami. Graf je bipartitní právě tehdy, když neobsahuje kružnici liché délky.

> Na písemku
> 1. Vybrat vrchol a dát ho do skupiny 1.
> 2. Jeho sousedy dát do skupiny 2, jejich sousedy do skupiny 1 a tak dál.
> 3. Když mají dva sousední vrcholy stejnou skupinu, graf obsahuje lichou kružnici a bipartitní není.

Na straně 5 se kamarádi a, d a f znají navzájem (hrany ad, af a df), takže tvoří kružnici délky 3. Dva z nich by vždy seděli u stejného stolu. Kamarády proto nejde posadit ke dvěma stolům tak, aby se u stolu nikdo neznal.

![Strana 5: trojúhelník a, d, f brání rozdělení ke dvěma stolům](obrazky/p5-vecere.svg)

## 4. Minimální kostra

**Kostra** souvislého grafu je strom, který obsahuje všechny vrcholy grafu. Graf s n vrcholy má kostru s n − 1 hranami. **Minimální kostra** má nejmenší součet ohodnocení hran. Ve slovní úloze se pozná podle toho, že se mají propojit všechna místa (trubkami, dráty, cestami) a celková délka má být co nejmenší.

> Na písemku
> Kruskalův algoritmus:
> 1. Seřadit hrany podle ohodnocení od nejmenšího.
> 2. Brát hrany v tomto pořadí. Hranu přidat, když nevytvoří kružnici s hranami už vybranými. Jinak ji přeskočit.
> 3. Skončit, když je vybraných n − 1 hran.
>
> Primův (Jarníkův) algoritmus začne v jednom vrcholu a vždy přidá nejkratší hranu, která vede z už propojené části do nového vrcholu.

### Strana 3, vodovodní trubky

Graf má 10 vrcholů, takže kostra má 9 hran. Kruskalův algoritmus:

| Hrana | Ohodnocení | Rozhodnutí |
|---|---|---|
| ac, ae, bj, eg, df, hi | 1 | Všech šest přidat |
| ab | 2 | Přidat |
| cf | 2 | Přidat |
| dj | 2 | Přeskočit, j–b–a–c–f–d by byla kružnice |
| ce | 3 | Přeskočit, c–a–e je propojené |
| ai | 4 | Přidat, devátá hrana |

![Strana 3: minimální kostra délky 14](obrazky/p3-kostra.svg)

Minimální kostra má délku 1 · 6 + 2 + 2 + 4 = 14. Tři hrany s ohodnocením 2 (ab, cf a dj) spojují tři části {a, c, e, g}, {b, j} a {d, f} a stačí z nich libovolné dvě. Minimální kostry délky 14 jsou proto tři.

### Strana 10, elektrifikace vesnic

Graf má 8 vrcholů, takže kostra má 7 hran.

| Hrana | Ohodnocení | Rozhodnutí |
|---|---|---|
| ef | 4 | Přidat |
| fh | 5 | Přidat |
| ad, de, gh | 6 | Všechny tři přidat |
| bc | 7 | Přidat |
| af | 8 | Přeskočit, a–d–e–f je propojené |
| cd | 8 | Přidat, sedmá hrana |

![Strana 10: minimální kostra délky 42](obrazky/p10-kostra.svg)

Minimální kostra má délku 4 + 5 + 6 + 6 + 6 + 7 + 8 = 42 a je jediná.

### Ukázka písemky, úloha 4

Úloha patří do oblasti minimální kostry. Hrany grafu jsou ab 4, bc 6, cg 8, ad 2, be 4, cf 1, gh 5, de 5, ef 4, fh 1, di 6, fi 6, fk 2, ij 4 a jk 4. Graf má 11 vrcholů, takže kostra má 10 hran.

Kruskalův algoritmus postupně přidá cf 1, fh 1, ad 2, fk 2, ab 4, be 4, ef 4, ij 4 a jk 4. Hranu de 5 přeskočí, protože d–a–b–e už je propojené. Pak přidá gh 5 jako desátou hranu. Hrany s ohodnocením 6 a 8 už nejsou potřeba.

![Ukázka písemky, úloha 4: minimální kostra délky 31](obrazky/z4-kostra.svg)

Vyznačené cesty mají délku 31 a tato kostra je jediná. Do písemky se píše oblast (minimální kostra), název algoritmu a pořadí, ve kterém se hrany přidávaly.

## 5. Eulerovské tahy a čínský pošťák

**Eulerovský tah** projde každou hranou grafu právě jednou. Je **uzavřený**, když skončí ve vrcholu, kde začal.

- Souvislý neorientovaný graf má uzavřený eulerovský tah právě tehdy, když mají všechny vrcholy sudý stupeň.
- Souvislý neorientovaný graf má otevřený eulerovský tah právě tehdy, když má právě dva vrcholy lichého stupně. Tah začíná v jednom z nich a končí ve druhém.
- Orientovaný graf má uzavřený eulerovský tah, když je souvislý a v každém vrcholu je počet vycházejících hran d⁺ roven počtu vcházejících hran d⁻. Otevřený tah má, když jeden vrchol má d⁺ = d⁻ + 1 (tam tah začíná), jeden vrchol má d⁻ = d⁺ + 1 (tam končí) a ostatní mají d⁺ = d⁻.

### Strana 13, mosty

Části města jsou vrcholy a mosty hrany (A–B dvakrát, C–D dvakrát, AE, AC, BC, BD a ED).

| Vrchol | A | B | C | D | E |
|---|---|---|---|---|---|
| Stupeň | 4 | 4 | 4 | 4 | 2 |

![Strana 13: části města a 9 mostů](obrazky/p13-mosty.svg)

Všechny stupně jsou sudé, takže existuje uzavřený eulerovský tah a každý otevřený tah je vyloučený. Vycházka má skončit v cukrárně na ostrově B, a proto musí na B i začít. Každým mostem právě jednou mohl projít jen spolužák z ostrova B, například B, A, B, C, A, E, D, C, D, B.

### Úloha čínského pošťáka

Úloha čínského pošťáka hledá nejkratší uzavřený sled, který projde každou hranou aspoň jednou. Když jsou všechny stupně sudé, stačí eulerovský tah. Jinak se musí některé hrany projít dvakrát.

> Na písemku
> 1. Najít vrcholy lichého stupně. Je jich vždy sudý počet.
> 2. Spočítat nejkratší vzdálenosti mezi nimi.
> 3. Rozdělit je do dvojic tak, aby součet vzdáleností ve dvojicích byl co nejmenší. Pro 4 liché vrcholy jsou jen 3 možnosti rozdělení.
> 4. Hrany na nejkratších cestách mezi vrcholy z dvojic zdvojit. Teď mají všechny vrcholy sudý stupeň.
> 5. Délka trasy = součet všech hran + součet vzdáleností ve dvojicích. Trasa je eulerovský tah ve zdvojeném grafu.

### Strana 4, zvonky se jménem Novák

Úloha patří do oblasti čínského pošťáka. Liché stupně mají vrcholy f, g, i a l (všechny stupně 5 nebo 3).

| Dvojice | Nejkratší cesta | Délka |
|---|---|---|
| f–g | f, e, g | 2 |
| f–i | f, i | 2 |
| f–l | f, c, l | 2 |
| g–i | g, e, f, i | 4 |
| g–l | g, e, f, c, l | 4 |
| i–l | i, f, c, l | 4 |

Rozdělení do dvojic {f–g, i–l}, {f–i, g–l} a {f–l, g–i} stojí všechna 2 + 4 = 6. Procházka je dlouhá 56 + 6 = 62. Pro rozdělení {f–g, i–l} se zdvojí hrany fe, eg, if, fc a cl a jedna z možných tras je a, b, f, c, d, l, c, f, e, f, i, a, j, h, e, g, c, l, f, i, e, g, h, i, j, k, a.

![Strana 4: liché vrcholy jsou červené, zdvojené hrany čárkované](obrazky/p4-postak.svg)

### Strana 6, galerie

Součet délek chodeb je 19. Liché stupně mají b, d, e a f.

| Rozdělení do dvojic | Vzdálenosti | Součet |
|---|---|---|
| b–d a e–f | 3 (b, V, d) + 2 (e, f) | 5 |
| b–f a d–e | 2 (b, c, f) + 4 (d, e) | 6 |
| b–e a d–f | 4 (b, c, f, e) + 3 (d, g, a, f) | 7 |

Nejlepší je zdvojit cestu b, V, d a hranu ef. Nejkratší prohlídka je dlouhá 19 + 5 = 24, například V, b, V, d, e, b, c, f, e, f, a, g, d, V.

![Strana 6: zdvojené chodby jsou čárkované](obrazky/p6-galerie.svg)

### Ukázka písemky, úloha 5

Úloha patří do oblasti čínského pošťáka. Graf má hrany ab, bc, ac, ad, cd, ae, ef a cf. Vrcholy a a c mají stupeň 4, ostatní stupeň 2. Všechny stupně jsou sudé, takže zaměstnanec nemusí žádnou cestu jít dvakrát a projde eulerovský tah, například a, b, c, a, d, c, f, e, a.

![Ukázka písemky, úloha 5: všechny stupně jsou sudé](obrazky/z5-lazne.svg)

### Eulerovský tah v orientovaném grafu (strana 24)

Na cvičení se tah hledal přímo v matici sousednosti se zásobníkem (LIFO).

> Na písemku
> 1. Ke každému řádku napsat d⁺/d⁻ (počet jedniček v řádku a ve sloupci) a podle kritéria rozhodnout, jestli tah existuje a kde začíná.
> 2. Počáteční vrchol dát do zásobníku.
> 3. Z vrcholu na vrcholu zásobníku jít první nepoužitou hranou podle abecedy, hranu v matici škrtnout a nový vrchol dát do zásobníku.
> 4. Když z vrcholu na vrcholu zásobníku nevede žádná nepoužitá hrana, vyjmout ho a připsat do ET′.
> 5. Až je zásobník prázdný, je eulerovský tah ET posloupnost ET′ pozpátku.

#### První matice

Hrany jsou ab, af, bc, ca, cg, df, ea, fb, fe a gd.

| Vrchol | a | b | c | d | e | f | g |
|---|---|---|---|---|---|---|---|
| d⁺/d⁻ | 2/2 | 1/2 | 2/1 | 1/1 | 1/1 | 2/2 | 1/1 |

Vrchol c má o jednu vycházející hranu víc, takže tah začíná v c. Vrchol b má o jednu vcházející hranu víc, takže tah končí v b. Postup:

1. Do zásobníku jde c, a, b, c, g, d, f, b. Z b už žádná hrana nevede, b jde do ET′.
2. Z f vede nepoužitá hrana fe. Do zásobníku jde e, a, f. Z f ani z ostatních vrcholů v zásobníku už nic nevede.
3. Vrcholy se vyjímají v pořadí f, a, e, f, d, g, c, b, a, c.

ET′ = b, f, a, e, f, d, g, c, b, a, c a ET = **c, a, b, c, g, d, f, e, a, f, b**. Tah má 10 hran a je stejný jako na cvičení.

#### Druhá matice

Hrany jsou ac, be, bg, cf, db, ea, ef, fb, fd a ge. Všechny vrcholy mají d⁺ = d⁻, takže existuje uzavřený tah a začíná se v a. Zásobník dostane a, c, f, b, e, a. Z a nic nevede, a jde do ET′. Pak e, f, d, b, g, e a vyjímá se až do konce. ET′ = a, e, g, b, d, f, e, b, f, c, a a ET = **a, c, f, b, e, f, d, b, g, e, a**.

> Pozor
> - Tah se po prvním uváznutí nesmí ukončit. Uvázne se ve vrcholu, kde tah končí, a zbylé hrany se připojí, až se vyjme dost vrcholů ze zásobníku.
> - ET′ je tah pozpátku. Odpověď je ET.

## 6. Hamiltonovské cesty a kružnice

**Hamiltonovská kružnice** projde každým vrcholem právě jednou a vrátí se do výchozího vrcholu. **Hamiltonovská cesta** projde každým vrcholem právě jednou a nevrací se. Jednoduché kritérium existence jako u eulerovských tahů neexistuje, kružnice se hledá zkoušením.

> Na písemku
> - Vrchol stupně 2 má v hamiltonovské kružnici obě své hrany. Těmi se začíná.
> - Když vrchol má už dvě vybrané hrany, ostatní jeho hrany se škrtnou.
> - Když vznikne kružnice, která nevede přes všechny vrcholy, volba byla špatná.

### Strana 7, zajíček

Vrcholy e a g mají stupeň 2, takže kružnice obsahuje hrany ce, eg a ga. Doplní se ab, bd, df, fh a hc. Kružnice a, b, d, f, h, c, e, g, a navštíví každé zvířátko právě jednou a vrátí se do a.

![Strana 7: hamiltonovská kružnice](obrazky/p7-hamilton.svg)

### Strana 12, ZOO

Vrcholy c, i a j mají stupeň 2, takže kružnice obsahuje hrany bc, cd, hi, ij a je. Doplní se ab, df, fg, ge a ha. Obchůzka a, b, c, d, f, g, e, j, i, h, a vede přes každý objekt právě jednou.

![Strana 12: hamiltonovská kružnice](obrazky/p12-hamilton.svg)

## 7. Artikulace a bloky

**Artikulace** je vrchol, po jehož odebrání se souvislý graf rozpadne na víc částí. **Blok** je největší část grafu bez artikulace. Dva bloky mají společný nejvýš jeden vrchol a ten je artikulací.

Na straně 9 po vyřazení stanice XX zůstanou stanice B a D spojené jen spolu a se zbytkem sítě ne. XX je artikulace, a proto se cestujícím sdělí druhé oznámení s náhradní autobusovou dopravou mezi A a B.

![Strana 9: XX je artikulace, B a D se odpojí](obrazky/p9-metro.svg)

### Algoritmus ARTIKULACE A BLOKY

Algoritmus prochází graf do hloubky od vrcholu a a sousedy bere podle abecedy. Každý vrchol dostane dvojici (pořadí, low). Pořadí je číslo, kdy byl vrchol objeven. Low je nejmenší pořadí, kam se z vrcholu a jeho potomků dá dostat jednou zpětnou hranou.

> Na písemku
> 1. Vrchol a dostane (1, 1) a jde do zásobníku vrcholů.
> 2. Z aktuálního vrcholu u vzít prvního neobjeveného souseda v podle abecedy. Hranu uv zapsat do zásobníku hran, v dostane (další pořadí, stejné číslo jako low).
> 3. Když má u souseda, který je už objevený a není jeho rodič, je to zpětná hrana. Zapíše se do zásobníku hran a low(u) se sníží na pořadí toho souseda, pokud je menší.
> 4. Když u nemá neobjevené sousedy, vrátit se do rodiče p. Low(p) se sníží na low(u), pokud je menší.
> 5. Při návratu z u do p porovnat low(u) s pořadím p. Když low(u) ≥ pořadí(p), je p artikulace a ze zásobníku hran se vyjmou hrany až po hranu pu včetně. Ty tvoří jeden blok.
> 6. Kořen a je artikulace jen tehdy, když z něj průchod do hloubky vyšel aspoň dvakrát.

### Strana 17, matice sousednosti

| | a | b | c | d | e | f | g | h | i |
|---|---|---|---|---|---|---|---|---|---|
| a | | | 1 | | 1 | | | 1 | |
| b | | | 1 | 1 | | | | | |
| c | 1 | 1 | | 1 | 1 | | | | 1 |
| d | | 1 | 1 | | | 1 | | | 1 |
| e | 1 | | 1 | | | | | 1 | |
| f | | | | 1 | | | 1 | | |
| g | | | | | | 1 | | | |
| h | 1 | | | | 1 | | | | |
| i | | | 1 | 1 | | | | | |

Průchod do hloubky (stejně jako na cvičení):

| Krok | Co se stane | Hrana do zásobníku | (pořadí, low) |
|---|---|---|---|
| 1 | Začátek v a | | a (1, 1) |
| 2 | a → c | ac | c (2, 2) |
| 3 | c → b | cb | b (3, 3) |
| 4 | b → d | bd | d (4, 4) |
| 5 | Zpětná hrana d–c | dc | d (4, 2) |
| 6 | d → f | df | f (5, 5) |
| 7 | f → g | fg | g (6, 6) |
| 8 | Návrat g → f: low(g) = 6 ≥ 5, **f je artikulace**, blok B1 = fg | | |
| 9 | Návrat f → d: low(f) = 5 ≥ 4, **d je artikulace**, blok B2 = df | | |
| 10 | d → i | di | i (7, 7) |
| 11 | Zpětná hrana i–c | ic | i (7, 2) |
| 12 | Návrat i → d: 2 < 4. Návrat d → b: 2 < 3, low(b) = 2 | | b (3, 2) |
| 13 | Návrat b → c: low(b) = 2 ≥ 2, **c je artikulace**, blok B3 = cb, bd, dc, di, ic | | |
| 14 | c → e | ce | e (8, 8) |
| 15 | Zpětná hrana e–a | ea | e (8, 1) |
| 16 | e → h | eh | h (9, 9) |
| 17 | Zpětná hrana h–a | ha | h (9, 1) |
| 18 | Návraty h → e → c → a, low(c) = 1. Kořen a má jediného potomka, artikulace není. Blok B4 = ac, ce, ea, eh, ha | | |

Artikulace jsou c, d a f. Bloky jsou B1 = {f, g}, B2 = {d, f}, B3 = {b, c, d, i} a B4 = {a, c, e, h}.

![Strana 17, matice: bloky jsou barevně, artikulace červeně](obrazky/p17b-bloky.svg)

### Strana 17, nakreslený graf

Stejný postup od a podle abecedy dá pořadí a (1, 1), b (2, 1), d (3, 2), e (4, 2), f (5, 1), c (6, 5), i (7, 5), g (8, 1) a h (9, 9). Artikulace jsou b, f a g. Bloky jsou {b, d, e}, {c, f, i}, {g, h} a {a, b, f, g}.

![Strana 17, nakreslený graf: bloky a artikulace](obrazky/p17a-bloky.svg)

### Ukázka písemky, úloha 2

| | a | b | c | d | e | f | g |
|---|---|---|---|---|---|---|---|
| a | | 1 | | | 1 | 1 | |
| b | 1 | | | | 1 | 1 | |
| c | | | | 1 | 1 | | |
| d | | | 1 | | 1 | | |
| e | 1 | 1 | 1 | 1 | | | |
| f | 1 | 1 | | | | | 1 |
| g | | | | | | 1 | |

1. a (1, 1) → b (2, 2) → e (3, 3). Zpětná hrana e–a dá e (3, 1).
2. e → c (4, 4) → d (5, 5). Zpětná hrana d–e dá d (5, 3).
3. Návrat d → c: 3 < 4, low(c) = 3. Návrat c → e: low(c) = 3 ≥ 3, **e je artikulace**, blok ec, cd, de.
4. Návrat e → b: 1 < 2, low(b) = 1. Pak b → f (6, 6), zpětná hrana f–a dá f (6, 1).
5. f → g (7, 7). Návrat g → f: 7 ≥ 6, **f je artikulace**, blok fg.
6. Návraty f → b → a. Blok ab, be, ea, bf, fa.

Artikulace jsou e a f. Bloky jsou {c, d, e}, {f, g} a {a, b, e, f}.

![Ukázka písemky, úloha 2: bloky a artikulace](obrazky/z2-bloky.svg)

> Pozor
> - Low se snižuje jen zpětnou hranou, ne hranou k rodiči.
> - Podmínka pro artikulaci je low(potomka) ≥ pořadí(rodiče). Pro kořen platí jen počet jeho potomků.

## 8. Silně souvislé komponenty a kondenzace

V orientovaném grafu jsou dva vrcholy **silně propojené**, když z každého vede orientovaná cesta do druhého. **Silně souvislá komponenta** je největší množina navzájem silně propojených vrcholů. **Kondenzace** nahradí každou komponentu jedním vrcholem a ponechá hrany mezi komponentami. Kondenzace nikdy neobsahuje cyklus.

> Na písemku
> 1. Najít orientované cykly. Vrcholy na společném cyklu patří do stejné komponenty.
> 2. Komponenty, které mají společný vrchol, sloučit.
> 3. Vrchol, který neleží na žádném cyklu, je komponenta sám.
> 4. Nakreslit kondenzaci: komponenta K₁ → K₂, když vede aspoň jedna hrana z K₁ do K₂.

Na straně 18 cyklus a → b → c → d → a dává K₁ = {a, b, c, d}. Hrany i → j a j → i dávají K₂ = {i, j}. Cykly e → f → g → e, e → h → e a e → f → h → e dávají K₃ = {e, f, g, h}. Z K₃ nevede žádná hrana ven a do K₂ žádná hrana nevede, takže se komponenty dál nespojí.

![Strana 18: tři silně souvislé komponenty, hrany mezi nimi jsou světlé](obrazky/p18-komponenty.svg)

Hrany mezi komponentami jsou i → a (K₂ → K₁), j → e (K₂ → K₃), c → e a d → e (K₁ → K₃). Kondenzace má tři vrcholy a hrany K₂ → K₁, K₁ → K₃ a K₂ → K₃.

![Strana 18: kondenzace](obrazky/p18-kondenzace.svg)

## 9. Kliky a nezávislé množiny

**Klika** je množina vrcholů, které jsou spojené každý s každým. Klika je **maximální**, když už k ní nejde přidat další vrchol. **Klikovost ω(G)** je velikost největší kliky. **Nezávislá množina** je množina vrcholů, mezi kterými není žádná hrana. Je maximální, když k ní nejde přidat další vrchol. **Nezávislost α(G)** je velikost největší nezávislé množiny. Klika v grafu G je nezávislá množina v doplňku grafu G.

> Na písemku
> - Graf z matice nakreslit. Kliku hledat u vrcholů s vysokým stupněm, nezávislou množinu u vrcholů s nízkým stupněm.
> - U každé nalezené množiny ověřit všechny dvojice v matici. U kliky musí být všude 1, u nezávislé množiny všude prázdno.
> - U klikovosti a nezávislosti napsat i dvě různé maximální množiny, jak úloha žádá.

### Strana 19, kliky

| | a | b | c | d | e | f | g | h |
|---|---|---|---|---|---|---|---|---|
| a | | 1 | | | | | | 1 |
| b | 1 | | 1 | 1 | | 1 | | 1 |
| c | | 1 | | 1 | | | | |
| d | | 1 | 1 | | 1 | 1 | | 1 |
| e | | | | 1 | | 1 | | |
| f | | 1 | | 1 | 1 | | 1 | 1 |
| g | | | | | | 1 | | 1 |
| h | 1 | 1 | | 1 | | 1 | 1 | |

Kliky jsou například K₁ = {b, d, f, h} a K₂ = {d, e, f}. Další maximální kliky jsou {a, b, h}, {b, c, d} a {f, g, h}. Klikovost je ω = 4. Stejný výsledek vyšel na cvičení.

![Strana 19, první matice: K₁ modře, K₂ zeleně](obrazky/p19a-kliky.svg)

Ve druhé matici (a: b, f; b: a, c, e, f; c: b, d, g, h; d: c, e, g; e: b, d, f; f: a, b, e; g: c, d, h; h: c, g) jsou největší kliky trojúhelníky {a, b, f}, {b, e, f}, {c, d, g} a {c, g, h}. Klikovost je ω = 3.

### Strana 20, nezávislé množiny

| | a | b | c | d | e | f | g | h |
|---|---|---|---|---|---|---|---|---|
| a | | 1 | | | | | | 1 |
| b | 1 | | 1 | 1 | | | | 1 |
| c | | 1 | | 1 | | | | |
| d | | 1 | 1 | | 1 | 1 | | |
| e | | | | 1 | | 1 | | |
| f | | | | 1 | 1 | | 1 | 1 |
| g | | | | | | 1 | | 1 |
| h | 1 | 1 | | | | 1 | 1 | |

Nezávislé množiny jsou například M₁ = {a, c, e, g} a M₂ = {a, d, g}. Obě jsou maximální. Největší je M₁, takže nezávislost je α = 4. Jiná nezávislá množina se čtyřmi vrcholy v grafu není.

![Strana 20, první matice: M₁ = {a, c, e, g}](obrazky/p20a-nezavisle.svg)

Ve druhé matici (a: b, c, e, f, g; b: a, c; c: a, b, d, e, f, g; d: c, e; e: a, c, d, f, g; f: a, c, e, g; g: a, c, e, f) jsou největší nezávislé množiny {b, d, f} a {b, d, g}. Nezávislost je α = 3.

### Ukázka zkouškového testu, úloha 5

Matice a: b, d, e, f; b: a, c, d, e; c: b, d, f; d: a, b, c, e; e: a, b, d, f; f: a, c, e. Kliky jsou například {a, b, d, e} a {a, e, f}. Klikovost je ω = 4.

## 10. Párování a střídavé cesty

**Párování** P je množina hran, které nemají společný vrchol. Vrchol je **pokrytý**, když z něj vede hrana z P. **Střídavá cesta** vzhledem k P je cesta, jejíž hrany střídavě patří a nepatří do P. Na cvičení se za střídavou cestu délky 1 počítala každá hrana. Střídavá cesta, jejíž oba koncové vrcholy nejsou pokryté, se nazývá **zlepšující**. Když se v ní hrany z P a mimo P prohodí, vznikne párování o jednu hranu větší.

> Na písemku
> 1. Graf z matice nakreslit a hrany z P zvýraznit (na cvičení vlnovkou).
> 2. Cestu skládat z hran střídavě v P a mimo P a žádný vrchol neopakovat.
> 3. Délka cesty je počet hran.

### Strana 21, P = {ab, cd, ef}

| | a | b | c | d | e | f | g | h | i |
|---|---|---|---|---|---|---|---|---|---|
| a | | 1 | | | | | | 1 | |
| b | 1 | | 1 | | | | | | |
| c | | 1 | | 1 | | | | | |
| d | | | 1 | | 1 | | | | |
| e | | | | 1 | | 1 | | | 1 |
| f | | | | | 1 | | 1 | | |
| g | | | | | | 1 | | 1 | |
| h | 1 | | | | | | 1 | | |
| i | | | | | 1 | | | | |

![Strana 21: hrany párování P jsou červené](obrazky/p21-parovani.svg)

- Délka 1: libovolná hrana, například ab, cd, ef a hg (stejně jako na cvičení).
- Délka 3: abcd (ab v P, bc mimo, cd v P), cdef a gfei (gf mimo, fe v P, ei mimo).
- Délka 7: habcdefg. Vrcholy h a g nejsou pokryté, takže cesta je zlepšující. Prohozením vznikne párování {ha, bc, de, fg} se čtyřmi hranami.

### Strana 22, P = {cb, ed, gf}

| | a | b | c | d | e | f | g |
|---|---|---|---|---|---|---|---|
| a | | 1 | | | | | |
| b | 1 | | 1 | | | | 1 |
| c | | 1 | | | | 1 | |
| d | | | | | 1 | | 1 |
| e | | | | 1 | | | |
| f | | | 1 | | | | 1 |
| g | | 1 | | 1 | | 1 | |

![Strana 22: hrany párování P jsou červené](obrazky/p22-parovani.svg)

- Délka 3: například edgf (ed v P, dg mimo, gf v P), bcfg nebo cbgf.
- Délka 6: abcfgde (ab mimo, bc v P, cf mimo, fg v P, gd mimo, de v P). Stejné cesty vyšly na cvičení.

### Ukázka písemky, úloha 1, P = {ab, ed}

| | a | b | c | d | e | f |
|---|---|---|---|---|---|---|
| a | | 1 | | 1 | 1 | |
| b | 1 | | 1 | 1 | | |
| c | | 1 | | | | |
| d | 1 | 1 | | | 1 | 1 |
| e | 1 | | | 1 | | 1 |
| f | | | | 1 | 1 | |

![Ukázka písemky, úloha 1: hrany párování P jsou červené](obrazky/z1-parovani.svg)

- Délka 3: například abde (ab v P, bd mimo, de v P). Další jsou cbae, cbad, bade nebo aedf.
- Délka 2: například abc (ab v P, bc mimo) a ade (ad mimo, de v P).

## 11. Přiřazovací problém a maďarská metoda

Přiřazovací problém přiřadí n objektům (autům) n míst (garáží) tak, že každé místo dostane právě jeden objekt a součet cen (vzdáleností) je nejmenší.

> Na písemku
> 1. Od každého řádku odečíst jeho minimum.
> 2. Od každého sloupce odečíst jeho minimum.
> 3. Hledat n nul tak, aby každá byla v jiném řádku a jiném sloupci. Když se najdou, určují optimální přiřazení.
> 4. Jinak pokrýt všechny nuly co nejmenším počtem čar (řádků a sloupců). Nejmenší nepokryté číslo odečíst od všech nepokrytých čísel a přičíst k číslům na průsečících dvou čar. Pokračovat krokem 3.
> 5. Součet spočítat z původní tabulky.

Na cvičení se u tabulky 5 × 5 odečítaly nejdřív sloupce a pak řádky, u tabulek 3 × 3 nejdřív řádky. Na pořadí nezáleží, optimální součet vyjde stejný.

### Strana 23, auta a garáže

```matice
C = [10 20 15 12 10; 8 10 15 11 6; 15 18 12 8 10; 10 12 4 15 20; 15 11 14 10 15]
| −10; −6; −8; −4; −10
→ řádky
[0 10 5 2 0; 2 4 9 5 0; 7 10 4 0 2; 6 8 0 11 16; 5 1 4 0 5]
→ sloupce −0, −1, −0, −0, −0
[*0 !9 5 2 0; 2 !3 9 5 *0; 7 !9 4 *0 2; 6 !7 *0 11 16; 5 !*0 4 0 5]
- Řádek 2 má jedinou nulu ve sloupci G5, takže A2 → G5. Řádek 1 pak dostane nulu v G1.
- Řádek 4 má jedinou nulu v G3 a řádek 3 jedinou nulu v G4. Řádek 5 dostane zbylou nulu v G2.
```

Přiřazení A1 → G1, A2 → G5, A3 → G4, A4 → G3 a A5 → G2 má součet 10 + 6 + 8 + 4 + 11 = **39 km**. Je jediné optimální a stejné vyšlo na cvičení.

### Tabulky 3 × 3 ze strany 23

Žlutá tabulka (6 4 5; 3 3 4; 4 5 6):

```matice
[6 4 5; 3 3 4; 4 5 6]
| −4; −3; −4
→ řádky
[2 0 1; 0 0 1; 0 1 2]
→ sloupce −0, −0, −1
[2 *0 0; 0 0 *0; *0 1 1]
```

Optimální součet je 12, například 1 → b, 2 → c, 3 → a (4 + 4 + 4). Stejný součet má i 1 → c, 2 → b, 3 → a (5 + 3 + 4).

Modrá tabulka (3 4 5; 3 3 7; 1 3 9):

```matice
[3 4 5; 3 3 7; 1 3 9]
| −3; −3; −1
→ řádky
[0 1 2; 0 0 4; 0 2 8]
→ sloupce −0, −0, −2
[0 1 *0; 0 *0 2; *0 2 6]
```

Optimální přiřazení 1 → c, 2 → b, 3 → a má součet 5 + 3 + 1 = 9.

### Ukázka zkouškového testu, úloha 7: krok s čarami

Čtyři auta A1 až A4 a pracoviště P1 až P4:

```matice
[9 7 6 3; 7 9 4 3; 7 8 5 7; 9 6 1 2]
| −3; −3; −5; −1
→ řádky
[6 4 3 0; 4 6 1 0; 2 3 0 2; 8 5 0 1]
→ sloupce −2, −3, −0, −0
[4 1 3 0; 2 3 1 0; 0 0 0 2; 6 2 0 1]
→ čáry: řádek 3, sloupce 3 a 4, m = 1
[!3 !0 3 0; !1 !2 1 0; 0 0 !1 !3; !5 !1 0 1]
- Po redukci jsou nezávislé jen 3 nuly. Řádky 1 a 2 mají nulu jen ve sloupci 4.
- Nuly pokryjí 3 čáry. Nejmenší nepokryté číslo je 1. Odečte se od nepokrytých čísel (řádky 1, 2, 4 ve sloupcích 1 a 2) a přičte k průsečíkům (řádek 3, sloupce 3 a 4).
- Teď jsou 4 nezávislé nuly: A1 → P2, A2 → P4, A3 → P1, A4 → P3.
```

Optimální součet je 7 + 3 + 7 + 1 = **18 km**.

> Pozor
> - Součet se počítá z původní tabulky, ne z upravené.
> - Nuly se nesmí vybírat dvě ve stejném řádku nebo sloupci. Když se jich nenajde n, nutně následuje krok s čarami.

## 12. Acyklické grafy

Orientovaný graf je **acyklický**, když neobsahuje orientovaný cyklus. Právě acyklický graf jde **topologicky uspořádat**: vrcholy jdou očíslovat tak, že každá hrana vede z menšího čísla do většího.

### Topologické uspořádání (strana 25)

> Na písemku
> 1. Najít v matici sloupec bez jedniček. Jeho vrchol nemá vcházející hrany.
> 2. Když je takových sloupců víc, vybrat vrchol první v abecedě. Dát mu další číslo.
> 3. Škrtnout jeho řádek, tím zmizí jeho vycházející hrany.
> 4. Opakovat, dokud nejsou očíslované všechny vrcholy.

| | a | b | c | d | e | f | g | h | i |
|---|---|---|---|---|---|---|---|---|---|
| a | | | | | | 1 | 1 | | |
| b | | | 1 | 1 | | | | | |
| c | | | | 1 | | | | | |
| d | | | | | | | | | |
| e | | | 1 | | | | 1 | | |
| f | | | 1 | | | | 1 | | |
| g | | | | 1 | | | | | |
| h | 1 | | | | | | | | |
| i | | | | | 1 | | | 1 | |

| Číslo | Prázdné sloupce mezi zbylými | Vybraný vrchol |
|---|---|---|
| 1 | b, i | b |
| 2 | i | i |
| 3 | e, h | e |
| 4 | h | h |
| 5 | a | a |
| 6 | f | f |
| 7 | c, g | c |
| 8 | g | g |
| 9 | d | d |

Topologické uspořádání je b, i, e, h, a, f, c, g, d. Stejné vyšlo na cvičení.

### Test acykličnosti (strana 26)

Matice: a → b, e; b → c, e, f; c → a; d → a; f → d, e; g → a, d. Prázdný sloupec má jen g. Po škrtnutí řádku g už žádný sloupec prázdný není (a má jedničku od c a d, b od a, c od b, d od f, e od a, b a f, f od b). Graf proto nejde topologicky uspořádat a **není acyklický**. Obsahuje například cyklus a → b → c → a.

### Extremální cesty v acyklickém grafu (strana 27)

> Na písemku
> 1. Vrcholy topologicky uspořádat.
> 2. Výchozí vrchol dostane 0.
> 3. Vrcholy procházet v topologickém pořadí. Každý dostane minimum (nejkratší cesta) nebo maximum (nejdelší cesta) ze součtů „hodnota předchůdce + ohodnocení hrany“ přes všechny hrany, které do něj vcházejí.
> 4. U každého vrcholu si poznamenat, odkud hodnota přišla. Cesta se čte pozpátku.

Topologické pořadí je a, b, c, d, f, e, h, g (na cvičení očíslované 1 až 8).

| Vrchol | Vcházející hrany | Nejkratší | Nejdelší |
|---|---|---|---|
| a | | 0 | 0 |
| b | a 0 + 1 | 1 (a) | 1 (a) |
| c | b 1 + 2 | 3 (b) | 3 (b) |
| d | a 0 + 5, b 1 + 7 | 5 (a) | 8 (b) |
| f | d + 6 | 11 (d) | 14 (d) |
| e | a 0 + 8, f + 2 | 8 (a) | 16 (f) |
| h | e + 7 | 15 (e) | 23 (e) |
| g | e + 6, f + 1, h + 2 | 12 (f) | 25 (h) |

Ve sloupci nejdelších cest se počítá s nejdelšími hodnotami předchůdců, například d dostane max(0 + 5, 1 + 7) = 8 a f pak 8 + 6 = 14. Nejkratší cesta do c je a, b, c (3), do f a, d, f (11), do g a, d, f, g (12) a do h a, e, h (15). Nejdelší cesta do g je a, b, d, f, e, h, g s délkou 25.

![Strana 27: u vrcholu je nejkratší | nejdelší vzdálenost z a, nejdelší cesta do g je zeleně](obrazky/p27-extremalni.svg)

Na cvičení se nejdelší cesty počítaly jako kritická cesta: k vrcholům se psaly dvojice jako u CPM a za g se přidal fiktivní konec.

### Doplněk: nejkratší a nejdelší cesta z e do b

První matice z doplňku má hrany ab 15, af 6, ca 8, da 1, dc 3, ec 3, eg 3, fb 2, ga 10 a gd 2. Prázdný sloupec má jen e a uspořádání pokračuje e, g, d, c, a, f, b. Graf je acyklický, takže se použije algoritmus na extremální cesty.

| Vrchol | Vcházející hrany | Nejkratší | Nejdelší |
|---|---|---|---|
| e | | 0 | 0 |
| g | e + 3 | 3 (e) | 3 (e) |
| d | g + 2 | 5 (g) | 5 (g) |
| c | e 0 + 3, d + 3 | 3 (e) | 8 (d) |
| a | c + 8, d + 1, g + 10 | 6 (d) | 16 (c) |
| f | a + 6 | 12 (a) | 22 (a) |
| b | a + 15, f + 2 | 14 (f) | 31 (a) |

Nejkratší cesta z e do b je e, g, d, a, f, b s délkou **14**. Nejdelší cesta je e, g, d, c, a, b s délkou **31**.

![Doplněk: nejkratší cesta z e do b. Světlé hrany bd a fd má jen druhá matice.](obrazky/d3-nejkratsi.svg)

![Doplněk: nejdelší cesta z e do b](obrazky/d3-nejdelsi.svg)

## 13. Dijkstrův algoritmus

Dijkstrův algoritmus hledá nejkratší cesty z jednoho vrcholu v grafu s nezápornými ohodnoceními hran. Na rozdíl od algoritmu z kapitoly 12 funguje i v grafu s cykly.

> Na písemku
> 1. Výchozí vrchol dostane 0, ostatní ∞.
> 2. Mezi nedefinitivními vrcholy vybrat ten s nejmenší hodnotou a prohlásit ji za definitivní.
> 3. Pro každou hranu z něj do nedefinitivního vrcholu v: když je hodnota + ohodnocení menší než hodnota v, přepsat ji a poznamenat předchůdce.
> 4. Opakovat, dokud nejsou všechny dosažitelné vrcholy definitivní.

V druhé matici z doplňku přibyly k hranám první matice hrany bd 1 a fd 2. Teď existuje cyklus a → b → d → a, topologické uspořádání nejde a použije se Dijkstrův algoritmus z e.

| Krok | Definitivní | a | b | c | d | f | g |
|---|---|---|---|---|---|---|---|
| 1 | e = 0 | ∞ | ∞ | 3 (e) | ∞ | ∞ | 3 (e) |
| 2 | c = 3 | 11 (c) | ∞ | | ∞ | ∞ | 3 (e) |
| 3 | g = 3 | 11 (c) | ∞ | | 5 (g) | ∞ | |
| 4 | d = 5 | 6 (d) | ∞ | | | ∞ | |
| 5 | a = 6 | | 21 (a) | | | 12 (a) | |
| 6 | f = 12 | | 14 (f) | | | | |
| 7 | b = 14 | | | | | | |

Nejkratší cesta z e do b je e, g, d, a, f, b s délkou **14**. Nové hrany bd a fd na ní nic nezměnily.

> Pozor
> - Hodnota se stává definitivní až při výběru, ne při prvním zapsání.
> - Při shodě (c a g mají obě 3) nezáleží na tom, který vrchol se vybere dřív.

## 14. Metoda kritické cesty CPM

Síť projektu má činnosti na hranách a ohodnocení je doba trvání. Hrana s dobou 0 (čárkovaně) je fiktivní činnost, která jen určuje pořadí. Každý uzel má tři údaje: číslo, nejdřívější možný termín (vlevo dole) a nejpozdější přípustný termín (vpravo dole).

> Na písemku
> 1. Uzly očíslovat topologicky.
> 2. Dopředu: první uzel má nejdřívější termín 0. Další uzel dostane maximum z „nejdřívější termín předchůdce + doba činnosti“ přes všechny vcházející činnosti.
> 3. Nejdřívější termín posledního uzlu je doba trvání projektu. Je to i jeho nejpozdější termín.
> 4. Dozadu: uzel dostane minimum z „nejpozdější termín následníka − doba činnosti“ přes všechny vycházející činnosti.
> 5. Kritické uzly mají oba termíny stejné. Kritická cesta vede kritickými uzly po činnostech s nulovou rezervou.
> 6. Celková rezerva činnosti i → j = nejpozdější termín j − nejdřívější termín i − doba činnosti.

V úloze 2 z doplňku je číslování uzlů stejné jako na cvičení: horní řada 1, 2, 3, 5, 9, prostřední řada 4, 6, 8 a dole 7.

| Uzel | Nejdřívější termín | Nejpozdější termín |
|---|---|---|
| 1 | 0 | 0 |
| 2 | 3 | 3 |
| 3 | 7 | 7 |
| 4 | 7 | 7 |
| 5 | 10 | 11 |
| 6 | 11 | 11 |
| 7 | 11 | 13 |
| 8 | 16 | 16 |
| 9 | 19 | 19 |

Výpočty, u kterých se vybírá z více hodnot: uzel 4 má max(3 + 2, 7 + 0) = 7, uzel 7 má max(7 + 2, 11 + 0) = 11, uzel 8 má max(11 + 5, 11 + 3) = 16 a uzel 9 má max(10 + 8, 16 + 3) = 19. Dozadu: uzel 7 má 16 − 3 = 13, uzel 5 má 19 − 8 = 11, uzel 6 má min(16 − 5, 13 − 0) = 11 a uzel 3 má min(11 − 3, 7 − 0) = 7.

| Činnost | Doba | Rezerva |
|---|---|---|
| 1 → 2 | 3 | 0 |
| 2 → 3 | 4 | 0 |
| 2 → 4 | 2 | 2 |
| 3 → 4 | 0 | 0 |
| 3 → 5 | 3 | 1 |
| 4 → 6 | 4 | 0 |
| 4 → 7 | 2 | 4 |
| 5 → 9 | 8 | 1 |
| 6 → 7 | 0 | 2 |
| 6 → 8 | 5 | 0 |
| 7 → 8 | 3 | 2 |
| 8 → 9 | 3 | 0 |

![Doplněk: síť CPM, kritická cesta je modře](obrazky/d2-cpm.svg)

Projekt trvá **19** a kritická cesta je 1, 2, 3, 4, 6, 8, 9. Stejný výsledek vyšel na cvičení.

> Pozor
> - Dopředu se bere maximum, dozadu minimum.
> - Fiktivní činnost s dobou 0 se počítá jako každá jiná. Na kritické cestě může ležet (zde 3 → 4).

## 15. Maximální tok

Síť má zdroj s, stok t a kapacity hran. **Tok** přiřadí hranám čísla od 0 do kapacity tak, že do každého vnitřního vrcholu vtéká stejně, jako z něj vytéká. **Řez** rozdělí vrcholy na část se zdrojem a část se stokem. Jeho kapacita je součet kapacit hran, které vedou z části se zdrojem do části se stokem. Největší tok se rovná nejmenší kapacitě řezu.

Postup pro maximální tok na záznamech není. Průvodce používá Fordův-Fulkersonův algoritmus se zlepšujícími cestami.

> Na písemku
> 1. Začít s nulovým tokem.
> 2. Najít cestu ze s do t, po které jde tok zvětšit. Po hraně ve směru se dá přidat kapacita − tok, proti směru hrany se dá ubrat tok, který na ní je.
> 3. Tok po cestě zvětšit o nejmenší z těchto rezerv.
> 4. Opakovat, dokud taková cesta existuje.
> 5. Vrcholy dosažitelné ze s po hranách s rezervou tvoří minimální řez. Jeho kapacita ověří výsledek.

Kapacity v úloze 1 z doplňku jsou sa 16, sc 13, ab 12, ac 10, ca 4, bc 9, cd 14, db 7, bt 20 a dt 4.

| Zlepšující cesta | Rezervy po cestě | Zvětšení | Tok celkem |
|---|---|---|---|
| s, a, b, t | 16, 12, 20 | 12 | 12 |
| s, c, d, t | 13, 14, 4 | 4 | 16 |
| s, c, d, b, t | 9, 10, 7, 8 | 7 | 23 |

Pak už žádná zlepšující cesta není. Ze s se po hranách s rezervou dá dojít jen do a, c a d. Řez {s, a, c, d} | {b, t} obsahuje hrany ab 12, db 7 a dt 4 s kapacitou 12 + 7 + 4 = 23. Maximální tok je **23**.

![Doplněk: tok/kapacita na hranách, hrany minimálního řezu červeně](obrazky/d1-tok.svg)

> Pozor
> - Hrana bc vede z části se stokem do části se zdrojem, a proto se do kapacity řezu nepočítá.
> - Tok na hraně nesmí překročit kapacitu a ve vnitřním vrcholu musí přítok odpovídat odtoku. U výsledku se to vyplatí zkontrolovat, třeba u b: 12 + 7 = 19.
