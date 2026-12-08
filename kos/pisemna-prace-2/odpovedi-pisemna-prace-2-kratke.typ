#set document(title: "Komplexní systémy – krátké odpovědi k druhé písemné práci")
#set page(paper: "a4", margin: (x: 2.3cm, top: 2cm, bottom: 2.2cm), numbering: "1")
#set text(font: "Charter", size: 10.5pt, lang: "cs")
#set par(justify: true, leading: 0.62em, spacing: 0.95em)
#set list(indent: 0.6em, spacing: 0.6em)
#set enum(indent: 0.6em, spacing: 0.6em)
#set table(stroke: 0.5pt + luma(140), inset: 5pt)
#show table: set par(justify: false)
#show table: set text(size: 9.5pt)
#show regex(" [vkszouaiVKSZOUAI] "): it => it.text.slice(0, 2) + "\u{00A0}"
#show raw: set text(font: "Menlo", size: 8.8pt)

#let accent = rgb("#1f3a68")
#let sans = "Helvetica Neue"

#show heading.where(level: 1): it => {
  v(0.9em)
  block(width: 100%, stroke: (bottom: 1pt + accent), inset: (bottom: 4pt), below: 0.9em)[
    #text(font: sans, size: 15pt, weight: "bold", fill: accent, it.body)
  ]
}

#let q(n, title, src) = block(above: 1.4em, below: 0.7em, breakable: false, sticky: true)[
  #grid(columns: (if type(n) == str { 2.9em } else { 2em }, 1fr),
    text(font: sans, weight: "bold", size: 11.5pt, fill: accent)[#n.],
    [#text(font: sans, weight: "bold", size: 11.5pt)[#title] \
     #text(font: sans, size: 8pt, fill: luma(100))[Zdroj: #src]])
]

#let note(label, body) = block(width: 100%, inset: (left: 9pt, y: 3pt), stroke: (left: 1.5pt + luma(140)), above: 0.9em, below: 0.9em)[
  #set text(size: 8.8pt)
  #set par(spacing: 0.6em)
  #text(font: sans, weight: "bold", size: 8pt)[#label]#h(0.5em)#body
]

#let term(t, body) = par(hanging-indent: 1.2em)[*#t*#h(0.45em)#body]

#let lab(t) = text(font: sans, weight: "bold", size: 9pt)[#t]

#let model(n, name, src, ucel, princip, vstupy, vystupy, experiment) = {
  q(n, name, src)
  grid(columns: (5.6em, 1fr), column-gutter: 0.9em, row-gutter: 0.75em,
    lab[Účel], ucel,
    lab[Princip], princip,
    lab[Vstupy], par(justify: false, vstupy),
    lab[Výstupy], vystupy,
    lab[Experiment], experiment)
}
// ---------------------------------------------------------------

#text(font: sans, size: 24pt, weight: "bold", fill: accent)[Komplexní systémy]
#v(-0.6em)
#text(font: sans, size: 13pt)[Krátké odpovědi k druhé písemné práci: 20 otázek a 15 modelů z NetLogu]

#block(inset: (left: 9pt, y: 3pt), stroke: (left: 1.5pt + luma(140)))[
  #set text(size: 9pt)
  Podrobnější odpovědi s poznámkami jsou v souboru KOS-odpovedi-pisemna-prace-2.pdf. Odkaz „P8, s.~14“ znamená slajd 14 přednášky P8. EK je přednáška Ekonomika jako komplexní systém a Generativní umělá inteligence a agentové modely.
]

= Modely epidemií

#q(1, [Jmenujte alespoň tři otázky, na které lze hledat odpovědi prostřednictvím modelů epidemií.], [P7, s.~6, 15 a 22])

- Proč mají různé epidemie různou dynamiku, například ustálený stav, oscilace nebo nepravidelné velké epidemie?
- Jaká je nejmenší populace, ve které se nemoc dlouhodobě udrží, a lze nemoc vymýtit?
- Existuje práh infekčnosti, nad kterým epidemie vypukne? V modelu SIR je to $R_0 > 1$.
- Jak průběh epidemie ovlivňuje struktura kontaktů, tedy typ sítě?
- Jaká preventivní opatření zabrání vzniku epidemie?
- Jak cílit imunizaci? V bezškálové síti je nejúčinnější očkovat uzly vysokého stupně.

#q(2, [Popište hlavní metody matematické a výpočetní epidemiologie.], [P7, s.~8–9])

+ *Statistické metody* zpracovávají historická data, například o šíření moru v Evropě v letech 1347–1351.
+ *Dynamické modely* popisují šíření nemoci diferenciálními rovnicemi. Patří sem modely SIS, SIR a SEIR.
+ *Pravděpodobnostní modely* používají stochastické procesy, perkolaci a Markovovy řetězce.
+ *Diskrétní matematika a síťové modely* zkoumají šíření po sociální síti, například trasování kontaktů.

Výpočetní modely se řadí podle podrobnosti: homogenní míšení, sociální struktura, kontaktní síť, víceúrovňový model a agentový model, ve kterém je každý člověk samostatný agent.

#q(3, [Vyjmenujte a stručně popište základní deterministické modely šíření epidemií.], [P7, s.~10–14])

Populace se dělí do skupin podle zdravotního stavu a rovnice popisují přechody mezi nimi.

- *SIS*: jedinec onemocní, uzdraví se a je znovu náchylný. Příklady jsou chřipka a chlamydie.
- *SIR*: po nemoci je jedinec imunní, izolovaný nebo mrtvý a znovu neonemocní. Příklady jsou SARS a ebola.
- *SIRS*: imunita po nemoci časem zmizí a jedinec je znovu náchylný.
- *SEIR*: přibývá stav E (exposed), kdy je jedinec nakažený, ale ještě není infekční. Příkladem je COVID-19.

#q(4, [Vysvětlete rozdíly mezi matematickým, agentovým a síťovým SIR modelem.], [P7, s.~14–23])

#table(columns: (auto, 1fr, 1fr, 1fr),
  [], [*Matematický*], [*Agentový*], [*Síťový*],
  [jednotka], [celkové počty S, I, R], [jednotlivý agent], [uzel sítě],
  [kontakty], [každý potká každého (homogenní míšení)], [agenti se pohybují v prostoru a nakazí se od souseda], [nákaza se šíří jen po hranách sítě],
  [náhoda], [deterministický], [stochastický, běží se opakovaně], [stochastický, běží se opakovaně],
  [výsledek], [plynulé křivky, $R_0 = beta slash gamma$], [lze testovat konkrétní opatření], [průběh závisí na typu sítě],
  [NetLogo], [–], [Virus, epiDEM Basic], [Virus on a Network],
)

V bezškálové síti neexistuje práh pro vznik epidemie (P7, s.~22).

#q(5, [Popište model SIR, vysvětlete pojem základní reprodukční číslo.], [P7, s.~14–15])

Model dělí populaci na náchylné (S), infekční (I) a vyléčené nebo mrtvé (R). Jedinec prochází stavy S → I → R a onemocní nejvýš jednou.

$ (d S)/(d t) = -beta (S I)/N, quad (d I)/(d t) = beta (S I)/N - gamma I, quad (d R)/(d t) = gamma I $

Parametr $beta$ je infekčnost a $gamma$ je míra uzdravení. Nemoc trvá průměrně $1 slash gamma$.

*Základní reprodukční číslo* $R_0 = beta slash gamma$ je průměrný počet lidí, které nakazí jeden nemocný v plně náchylné populaci. Epidemie vypukne, když $R_0 > 1$. Aby se nemoc nešířila, je třeba očkovat podíl $1 - 1 slash R_0$ populace. Pro spalničky s $R_0 = 15$ je to asi 93~%.

#q(6, [Popište alespoň tři možnosti, jak lze výpočetní epidemiologické modely rozšiřovat (zdokonalovat, udělat realističtější).], [P7, s.~24–27])

+ *Podrobnější populace*: agenti mají věk, imunitu a různou náchylnost.
+ *Realističtější kontakty*: subpopulace, sociální síť s vahami kontaktů nebo model postavený na geografických a demografických datech.
+ *Populační dynamika a čas*: porodnost, úmrtnost a roční období.
+ *Zásahy proti epidemii*: vakcinace, izolace a omezení kontaktů.
+ *Mutace nemoci*: nové varianty viru a koevoluce viru a populace.

Příkladem je umělé město Peking s 19 miliony agentů, kteří mají kontakty v rodině, v práci a v dopravě (P7, s.~39–45).

= Adaptivita a emergence

#q(7, [Vysvětlete vztah mezi adaptivitou a emergencí v komplexním systému.], [P8, s.~2–4; P1, s.~25])

*Adaptivita* je schopnost systému a jeho agentů měnit chování podle zkušeností, zpětné vazby a změn prostředí. *Emergence* jsou projevy na makroúrovni, které nemají ekvivalent u jedinců.

Adaptivita vytváří podmínky pro emergenci. Když se agenti učí a přizpůsobují, jejich interakce vedou k samoorganizaci, kolektivní inteligenci a stabilním vzorcům chování celku. Bez adaptace by systém zůstal statický a k emergenci by nedocházelo (P8, s.~2). Vztah funguje i opačně. Emergentní vzorec mění prostředí agentů a agenti se mu znovu přizpůsobují.

Příklad: v modelu vlků a ovcí s adaptivním pohybem zvířat se zmenšilo kolísání obou populací (P8, s.~36–38).

#q(8, [Uveďte, jaké výpočetní přístupy či algoritmy lze použít k implementaci adaptivních agentů nebo adaptivních populací.], [P8, s.~7–8 a 28–32])

+ *Rojová inteligence*: kolektivní adaptace mnoha jednoduchých agentů, například mravenčí algoritmy ACO nebo včelí algoritmus.
+ *Adaptace založená na pravidlech*: agent se řídí pravidly IF-ELSE a podle úspěšnosti je mění. Hráč v El Farol používá prediktor, který v minulosti fungoval nejlépe.
+ *Učení posilováním*: agent se učí metodou pokus–omyl podle odměn. Algoritmus Q-learning aktualizuje hodnotu akce $a$ ve stavu $s$:
  $ Q(s, a) <- Q(s, a) + alpha (r + gamma max_(a') Q(s', a') - Q(s, a)) $
+ *Genetické algoritmy*: populace se vyvíjí výběrem, mutacemi a křížením.

Další možností je imitace, kdy agent převezme strategii nejúspěšnějšího souseda (Prisoner's Dilemma Basic Evolutionary).

#q(9, [Uveďte příklad komplexního systému s adaptivními agenty.], [P3, s.~41–43; P8, s.~5])

*Problém El Farol* (W. Brian Arthur). 100 hráčů se každý týden rozhoduje, zda půjde do baru s omezenou kapacitou. Každý hráč má několik prediktorů návštěvnosti a používá ten, který v minulých týdnech fungoval nejlépe. Hráči se tak učí z historie. Návštěvnost bez domluvy kolísá kolem kapacity baru.

Další příklady z přednášky: mraveniště, imunitní systém, finanční trhy, kde investoři mění strategie podle trendů, doprava, kde řidiči mění trasu podle provozu, a sociální sítě (P8, s.~5).

= Stigmergie a mravenčí algoritmy

#q(10, [Vysvětlete pojem stigmergie.], [P8, s.~8 a 12])

Stigmergie je nepřímá komunikace skrze stopy zanechané v prostředí. Stopa, kterou zanechá jeden agent, podnítí další akci stejného nebo jiného agenta. Výsledek této akce je nový podnět a akce se řetězí. Pojem zavedl Pierre-Paul Grassé (1959) při studiu termitů.

Stigmergie je nepřímá, nesymbolická, zprostředkovaná prostředím a lokální, protože informaci lze získat jen na místě, kde je uložená.

Příklady: mravenci kladou feromon a ostatní jdou za silnější stopou. Termiti přinášejí třísky k hromádkám, které vytvořili jiní termiti.

#q(11, [Popište mravenčí algoritmus hledání nejkratší cesty.], [P8, s.~13–17])

+ Mravenci hledají potravu náhodnou chůzí.
+ Mravenec, který nese potravu, zanechává feromonovou stopu.
+ Ostatní mravenci volí s vyšší pravděpodobností směr se silnější stopou.
+ Na kratší cestě se mravenci vracejí dřív, a proto na ní stopa sílí rychleji (pozitivní zpětná vazba).
+ Stopa vyprchává, a proto delší a nepoužívané cesty slábnou (negativní zpětná vazba).

Časem většina kolonie používá nejkratší cestu. V pokusu se dvěma lávkami volí mravenec první lávku s pravděpodobností

$ p_1 = (m_1 + k)^h / ((m_1 + k)^h + (m_2 + k)^h) $

kde $m_1$ a $m_2$ jsou počty mravenců, kteří už prošli první a druhou lávkou, $k approx 20$ a $h approx 2$ (Goss a kol., 1989).

#q(12, [Vysvětlete princip ACO algoritmů.], [P8, s.~18–23])

ACO (Ant Colony Optimization) řeší optimalizační úlohy na grafu pomocí umělých mravenců, kteří komunikují stigmergicky přes stopu na hranách.

+ Na hrany se položí počáteční stopa a mravenci se rozmístí do vrcholů.
+ Každý mravenec staví řešení krok po kroku. Další vrchol volí s pravděpodobností, která roste s intenzitou stopy a s viditelností, tedy s převrácenou hodnotou vzdálenosti.
+ Po dokončení řešení část stopy vyprchá a mravenci přidají feromon na hrany svého řešení. Lepší řešení dostane víc feromonu.
+ Kroky se opakují, dokud neproběhne stanovený počet iterací nebo dokud všichni mravenci nenajdou stejné řešení.

Umělý mravenec má na rozdíl od skutečného paměť (tabu-list), vidí vlastnosti prostředí a žije v diskrétním čase. Výhody ACO jsou škálovatelnost, odolnost vůči šumu a schopnost reagovat na změny. Používá se pro problém obchodního cestujícího, rozvrhování, rozvoz zboží, barvení grafu a směrování v sítích.

#q(13, [Vysvětlete zadání problému obchodního cestujícího a jeho řešení použitím ACO algoritmu.], [P8, s.~21–23])

*Zadání.* Je dáno $n$ měst a vzdálenosti $d_(i j)$. Hledá se nejkratší okružní cesta, která každým městem projde právě jednou.

*Řešení.* Mravenci se rozmístí do měst. Mravenec $k$ v městě $i$ volí další město $j$, které ještě není v jeho tabu-listu, s pravděpodobností

$ p_(i j)^k = ([tau_(i j)]^alpha dot [eta_(i j)]^beta) / (sum_(l in J_k) [tau_(i l)]^alpha dot [eta_(i l)]^beta) $

kde $tau_(i j)$ je intenzita stopy, $eta_(i j) = 1 slash d_(i j)$ je viditelnost a $J_k$ jsou města, která mravenec ještě nenavštívil. Po $n$ krocích mají všichni mravenci okruh a stopa se obnoví podle $tau_(i j)(t + n) = rho dot tau_(i j)(t) + Delta tau_(i j)$. Kratší okruhy přidají víc feromonu. Cyklus se opakuje po stanovený počet iterací, nebo dokud všichni mravenci nenajdou stejnou cestu. Doporučené hodnoty jsou $alpha = 1$, $beta = 5$ a $rho = 0","5$.

= Ekonomické modely

#q(14, [Vysvětlete pojem tragédie obecní pastviny, uveďte analogické situace z reálného života.], [P8, s.~39–42])

Agenti sdílejí omezený společný zdroj a každý ho využívá ve vlastním zájmu. Pastevec, který přidá další kus dobytka, získá celý zisk sám, ale škodu z přetížení pastviny nesou všichni. Každému pastevci se proto vyplatí stádo zvětšovat a pastvina se nakonec zničí. Říká se tomu socializace nákladů a privatizace zisků. Pojem rozšířil Garrett Hardin (1968).

Příklad: pastvina uživí 100 ovcí, takže 20 rodin může mít po 5 ovcích. Když má každá rodina 10 ovcí, pastvina se zničí. Jednotlivý farmář ví, že jeho vliv je malý, a stádo proto nezmenší.

Řešení podle Hardina jsou privatizace zdroje, regulace (kvóty, povolenky), pokuty a regulace populace.

Analogické situace: rybolov v oceánech, znečišťování ovzduší a vody, kácení deštných pralesů, pytláctví, poškozování přírodních památek turisty a vesmírné smetí na oběžné dráze.

#q(15, [Vysvětlete pojem omezená racionalita.], [EK, s.~5])

Omezená racionalita (bounded rationality) znamená, že člověk nemůže najít optimální rozhodnutí. Omezuje ho nedostupnost informací, nedostatek času a omezené kognitivní schopnosti. Řeší proto zjednodušenou úlohu: používá heuristiky, hledá řešení, které je dost dobré, a rozhodují i emoce. Pojem zavedl Herbert Simon.

Příklad: řidič nehledá nejlepší parkovací místo ve městě a zaparkuje na prvním vhodném. V agentových modelech jsou omezeně racionální například hráči El Farol, kteří nemají úplné informace a učí se z minulých týdnů.

#q(16, [Popište nevýhody či nedostatky klasických ekonomických modelů.], [EK, s.~7–8, 16 a 19])

- Jsou rovnicové a hledají jeden rovnovážný stav. Vyhovují jen systémům s negativní zpětnou vazbou a jedním ekvilibriem.
- Nezvládnou systémy, ve kterých převládá pozitivní zpětná vazba, kde je víc rovnovážných stavů nebo kde nás zajímá nerovnovážný vývoj.
- Předpokládají homogenní a dokonale racionální agenty, kteří mají stejné informace, nechybují a neučí se.
- Agenti spolu interagují jen nepřímo přes trh. Modely nezachytí emergenci, spekulace, bubliny ani krachy.
- Teorie her selhává, když jedinec čelí mnoha agentům, nejistotě nebo omezeným informacím.

#q(17, [Vysvětlete pojem závislost na cestě a uveďte příklad situace, která tomuto konceptu odpovídá.], [EK, s.~10–14])

Závislost na cestě (path dependence) znamená, že současný stav systému závisí na sledu předchozích událostí. Malé rozdíly nebo náhody na začátku vedou k odlišným dlouhodobým výsledkům. Příčinou jsou rostoucí výnosy: čím víc lidí technologii používá, tím je výhodnější pro další uživatele.

Příklady: videokazety VHS a Betamax byly téměř stejné, ale trh ovládl VHS. Dalšími příklady jsou klávesnice QWERTY a Dvorak, Windows a OS/2 a dominantní sociální sítě. U technologií se síťovým efektem nemusí vyhrát nejlepší řešení, ale to, které získá náskok (EK, s.~14).

#q(18, [Vysvětlete pojem Pólyova urna.], [EK, s.~11–13])

V urně jsou černé a bílé kameny. Náhodně se vytáhne kámen, vrátí se a přidá se k němu další kámen stejné barvy. Pravděpodobnost barvy se rovná jejímu podílu v urně, takže každé vytažení tuto barvu zvýhodní.

#table(columns: 4,
  [*Tah*], [*Vytažený kámen*], [*Černé : bílé*], [*P(černý)*],
  [start], [–], [1 : 1], [1/2],
  [1], [černý], [2 : 1], [2/3],
  [2], [černý], [3 : 1], [3/4],
  [3], [bílý], [3 : 2], [3/5],
)

Podíl černých kamenů se ustálí, ale v každém běhu na jiné hodnotě. Rozhodne prvních několik tahů. Pólyova urna je proto jednoduchý model závislosti na cestě a rostoucích výnosů.

#q(19, [Vysvětlete pojmy ekonomie komplexity, umělá společnost, syntetická populace.], [EK, s.~18–27])

#term[Ekonomie komplexity][Obor, který chápe ekonomiku jako otevřený, nelineární a dynamický systém, který nikdy není v rovnováze. Agenti jsou heterogenní, omezeně racionální, chybují a učí se. Makrovzorce, například ceny nebo krize, emergují z jejich interakcí. Metodou jsou agentové výpočetní ekonomiky (ACE).]

#term[Umělá společnost][Agentový model, ve kterém lokální interakce autonomních a heterogenních agentů vytvářejí zadané chování celé společnosti. Platí Epsteinova věta „Pokud to neumíme vypěstovat, neumíme to vysvětlit.“ Příklady jsou Sugarscape a Artificial Anasazi.]

#term[Syntetická populace][Umělá populace domácností, firem nebo lidí, která se generuje statistickými metodami tak, aby odpovídala skutečné populaci. Používá se, když skutečná data chybějí nebo jsou chráněná (GDPR). Příklady jsou Artificial Anasazi a umělé město Peking s 19 miliony agentů.]

= Jazykové modely

#q(20, [Uveďte, jakým způsobem lze využít velké jazykové modely při tvorbě nebo používání agentových simulací.], [EK, s.~29–37])

- *LLM jako mozek agenta.* LLM agent místo pevných pravidel rozhoduje pomocí jazykového modelu. Má prompt s rolí a cílem, krátkodobou a dlouhodobou paměť, plánování, znalosti a nástroje (EK, s.~30). Agenti reagují podobně jako lidé, plánují a komunikují s ostatními v přirozeném jazyce. Příkladem je Smallville, kde LLM agenti plánují den, sdílejí novinky a navazují vztahy.
- *LLM jako pomocník při programování.* ChatLogo v NetLogu umožňuje psát příkazy v přirozeném jazyce a vysvětluje chyby v kódu (EK, s.~35–37).
- *Přínosy:* realističtější a heterogenní agenti, méně subjektivity v návrhu modelu a kalibrace i při velkém počtu parametrů (EK, s.~33).

Nevýhodou je, že volání LLM pro každého agenta je pomalé a drahé a výsledky se špatně reprodukují.

= Modely z Models Library

#model("M1", [Ants], [ML Biology/Ants; P1, s.~44–45],
  [Ukázat stigmergii: kolonie najde a sesbírá potravu bez řízení.],
  [Mravenci hledají potravu náhodně. S potravou se vracejí do mraveniště a kladou feromon. Ostatní jdou za nejsilnějším feromonem. Feromon se rozptyluje a vyprchává.],
  [`population` (125), `diffusion-rate` (50), `evaporation-rate` (10).],
  [Graf Food in each pile a vizualizace stop.],
  [Doba sběru potravy podle počtu mravenců: 100 mravenců potřebovalo průměrně 1440 kroků a 500 mravenců 571 kroků.],
)

#model("M2", [BeeSmart Hive Finding], [ML Biology/BeeSmart Hive Finding; P8, s.~29],
  [Ukázat, jak roj včel vybere nejlepší místo pro úl bez centrálního řízení.],
  [Průzkumnice hledají místa a tancem je propagují. Lepší místo znamená delší tanec a víc následovnic. Když je na místě kvórum včel, začnou vydávat signál (piping) a roj odletí.],
  [`hive-number` (10), `initial-percentage` (12), `initial-explore-time` (200), `quorum` (33).],
  [Grafy committed, on-site, watching vs. working a piping-scouts.],
  [Vliv `quorum` na dobu rozhodnutí a na kvalitu vybraného místa.],
)

#model("M3", [Flocking], [ML Biology/Flocking; P3, s.~17],
  [Ukázat, že hejno vzniká bez vůdce.],
  [Každý pták se řídí třemi pravidly: natočí se jako sousedé (alignment), vyhne se příliš blízkému ptákovi (separation) a míří k sousedům (cohesion).],
  [`population` (300), `vision` (5), `minimum-separation` (1), `max-align-turn`, `max-cohere-turn`, `max-separate-turn`.],
  [Vizualizace pohybu hejn.],
  [Vliv `vision` na počet a velikost hejn.],
)

#model("M4", [Termites], [ML Biology/Termites; P8, s.~27],
  [Ukázat decentralizované shromáždění materiálu.],
  [Termit náhodně chodí. Najde třísku a zvedne ji. Když najde další třísku, položí svou vedle ní. Hromad ubývá, až zůstane jedna.],
  [`number` (400), `density` (20~%).],
  [Vizualizace třísek a termitů.],
  [Počet hromad po zvoleném počtu kroků podle počtu termitů.],
)

#model("M5", [Wolf Sheep Predation], [ML Biology/Wolf Sheep Predation; P8, s.~36–38; CV1],
  [Zkoumat stabilitu ekosystému predátor–kořist.],
  [Vlci žerou ovce a ovce trávu. Pohyb stojí energii, bez energie zvíře zemře a s danou pravděpodobností se rozmnoží. Ve verzi s trávou populace cyklicky kolísají.],
  [`model-version`, `initial-number-sheep` (100), `initial-number-wolves` (50), `sheep-gain-from-food` (4), `wolf-gain-from-food` (20), `sheep-reproduce` (4~%), `wolf-reproduce` (5~%), `grass-regrowth-time` (30).],
  [Graf populations a monitory sheep, wolves a grass.],
  [Podíl běhů, ve kterých přežijí obě populace, podle `grass-regrowth-time`. Nebo vliv adaptivního pohybu zvířat na kolísání populací.],
)

#model("M6", [Game of Life], [ML Computer Science/Cellular Automata/Life; P2, s.~23; CV3],
  [Ukázat, že jednoduchá pravidla buněčného automatu vytvářejí složité struktury.],
  [Buňka je živá, nebo mrtvá a má 8 sousedů. S méně než 2 živými sousedy zemře, se 2 se nemění, se 3 ožije a s více než 3 zemře. Vznikají stabilní útvary, oscilátory a kluzáky.],
  [`initial-density` (35~%) nebo kreslení myší.],
  [Vizualizace a monitor current density.],
  [Výsledná hustota živých buněk podle počáteční hustoty.],
)

#model("M7", [Segregation], [ML Social Science/Segregation; P3, s.~24–29],
  [Ukázat, že mírná preference sousedů stejné barvy vede k výrazné segregaci (Schelling).],
  [Agent je nespokojený, když má méně stejných sousedů, než chce, a přestěhuje se. Simulace skončí, když jsou všichni spokojení.],
  [`density` (95~%), `%-similar-wanted` (30~%).],
  [Monitory % similar a % unhappy, grafy Percent Similar a Number-unhappy.],
  [Výsledné % similar podle `%-similar-wanted`.],
)

#model("M8", [Virus], [ML Biology/Virus; P7, s.~17],
  [Zjistit, co rozhoduje o tom, zda virus v populaci přežije.],
  [Lidé se pohybují a na stejném poli se nakazí s pravděpodobností `infectiousness`. Po době `duration` se vyléčí a získají imunitu, nebo zemřou. Lidé stárnou a rodí se noví.],
  [`number-people` (150), `infectiousness` (65~%), `chance-recover` (75~%), `duration` (20 týdnů).],
  [Graf Populations, monitory % infected a % immune.],
  [Podíl běhů, ve kterých virus vymizí, podle `infectiousness` a `duration`.],
)

#model("M9", [Virus on a Network], [ML Networks/Virus on a Network; P7, s.~21; CV6],
  [Ukázat šíření viru v síti (síťový SIR).],
  [Nakažený uzel nakazí souseda s pravděpodobností `virus-spread-chance`. Pak se s danou pravděpodobností vyléčí nebo získá rezistenci.],
  [`number-of-nodes` (150), `average-node-degree` (6), `initial-outbreak-size` (3), `virus-spread-chance` (2,5~%), `recovery-chance` (5~%), `gain-resistance-chance` (5~%).],
  [Graf Network Status s počty náchylných, nakažených a rezistentních uzlů.],
  [Podíl nakažených uzlů podle `average-node-degree`.],
)

#model("M10", [Vants], [ML Computer Science/Vants; P3, s.~20–22],
  [Ukázat, že jednoduchá deterministická pravidla vytvářejí složité chování a že jsou časově vratná.],
  [Na bílém poli vant pole přebarví na černé a otočí se vpravo. Na černém poli ho přebarví na bílé a otočí se vlevo. Po asi 10~000 krocích chaosu začne stavět opakující se „dálnici“.],
  [`num-vants` (1), tlačítka forward a reverse.],
  [Vizualizace vzoru.],
  [Počet kroků do začátku stavby dálnice podle počtu vantů.],
)

#model("M11", [El Farol], [ML IABM Textbook/chapter 3/El Farol; P3, s.~41–49; CV9],
  [Ukázat samoorganizaci omezeně racionálních agentů.],
  [100 hráčů má každý několik strategií předpovědi návštěvnosti a používá tu s nejmenší minulou chybou. Hráč jde do baru, když předpoví volný bar.],
  [`memory-size` (5), `number-strategies` (10), `overcrowding-threshold` (60).],
  [Graf Bar Attendance.],
  [Vliv `memory-size` a `number-strategies` na kolísání návštěvnosti.],
)

#model("M12", [Prisoner's Dilemma Two Person Iterated], [ML Social Science/Prisoner's Dilemma; P5, s.~16; CV7],
  [Porovnat strategie opakovaného vězňova dilematu dvou hráčů.],
  [Hráči volí spolupráci, nebo zradu. Výplaty jsou 3 a 3 při spolupráci, 1 a 1 při zradě a 5 a 0 pro zrádce a podvedeného. Strategie jsou například cooperate, defect, tit-for-tat a unforgiving.],
  [`human-strategy`, `computer-strategy`.],
  [Skóre hráčů a graf Average Score.],
  [Průměrné skóre všech dvojic strategií po 100 kolech.],
)

#model("M13", [Prisoner's Dilemma N-Person Iterated], [ML Social Science/Prisoner's Dilemma; P5, s.~17],
  [Zjistit, jak si strategie vedou v populaci mnoha hráčů.],
  [Hráči se náhodně potkávají, hrají kolo vězňova dilematu a pamatují si poslední interakci s každým hráčem.],
  [Počty hráčů jednotlivých strategií (`n-cooperate`, `n-defect`, `n-tit-for-tat` a další).],
  [Graf Average Payoff.],
  [Nejlepší strategie podle složení populace.],
)

#model("M14", [Prisoner's Dilemma Basic Evolutionary], [ML Social Science/Prisoner's Dilemma; P5, s.~18–20; CV7],
  [Zkoumat vývoj kooperace na mřížce.],
  [Každé pole hraje s 8 sousedy a v dalším kole převezme strategii nejúspěšnějšího souseda.],
  [`initial-cooperation` (66,6~%), `defection-award` (1,59).],
  [Barevná mřížka a graf Cooperation/Defection Frequency.],
  [Podíl kooperujících hráčů podle `defection-award`.],
)

#model("M15", [Artificial Anasazi], [ML Social Science/Unverified/Artificial Anasazi; EK, s.~22–26],
  [Ověřit, zda obyvatelé opustili údolí Long House Valley kvůli změně prostředí.],
  [Agent je domácnost, která pěstuje kukuřici podle úrodnosti z historických dat. Když úroda nestačí, přestěhuje se nebo zanikne. Starší domácnosti zakládají nové. Populace po roce 1300 klesá, ale nevymizí, a změna prostředí proto nebyla jedinou příčinou.],
  [`harvest-adjustment` (0,54), `harvest-variance` (0,4), `death-age` (38), `fertility-ends-age` (34), `fertility` (0,155).],
  [Graf Population se simulací a historickými daty, mapy zón, vody, výnosu a sídel.],
  [Kalibrace `harvest-adjustment` a `fertility` tak, aby simulace odpovídala historickým datům.],
)
