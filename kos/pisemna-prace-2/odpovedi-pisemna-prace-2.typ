#set document(title: "Komplexní systémy – odpovědi k druhé písemné práci")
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
#text(font: sans, size: 13pt)[Odpovědi k druhé písemné práci: 20 otázek a 15 modelů z NetLogu]

Písemná práce obsahuje 3 otázky z tohoto seznamu a jednu otázku na model z Models Library v NetLogu. Otázka na model má vždy stejné znění: Popište zadaný model (tj. jeho princip a účel, jaké má vstupy a výstupy) a uveďte příklad možného experimentu s modelem.

#block(inset: (left: 9pt, y: 3pt), stroke: (left: 1.5pt + luma(140)))[
  #set text(size: 9pt)
  #set par(spacing: 0.6em)
  Odkaz „P7, s.~15“ znamená slajd 15 v souboru přednášky KOS-p7. Odkaz „EK, s.~11“ znamená slajd 11 v souboru KOS-ekonomicke-modely. Odkaz „CV9“ znamená zadání 9. cvičení. Odkaz „ML“ znamená Info záložku modelu v Models Library NetLoga 7.0.4.

  P1 Informace o předmětu a Úvod do problematiky komplexních systémů, P2 Buněčné automaty, P3 Agentové modely, P4 Komplexní sítě, P5 Sociální dynamika, P6 Simulace jako metoda a Modely pohybu davu, P7 Modely epidemií, P8 Adaptivita v komplexních systémech. Soubor EK obsahuje dvě přednášky: Ekonomika jako komplexní systém (s.~1–27) a Generativní umělá inteligence a agentové modely (s.~28–37).

  Otázky 7–14 vycházejí z přednášky P8 a otázky 15–20 z přednášky EK. Text označený „Nad rámec přednášky“ ve slajdech není. Pochází z Info záložek modelů, z obecné znalosti oboru a z webového vyhledávání ve shrnutích zdrojů. Jména a roky v literatuře na konci byla ověřena webovým vyhledáváním a původní články otevřené nebyly. Text označený „Neověřeno“ se nepodařilo ověřit v žádném zdroji. Poznámka „Rozpor ve slajdech“ upozorňuje na chybu ve slajdu.
]

= Modely epidemií (otázky 1–6)

#q(1, [Jmenujte alespoň tři otázky, na které lze hledat odpovědi prostřednictvím modelů epidemií.], [P7, s.~4–6, 15, 22, 26 a 31])

Přednáška uvádí šest otázek (P7, s.~6):

+ Proč mají různé epidemie různou dynamiku, například ustálený stav, oscilace nebo nepravidelné velké epidemie?
+ Jaká je nejmenší velikost populace, ve které se nemoc dlouhodobě udrží? S tím souvisí otázka, zda lze nemoc vymýtit.
+ Existuje ostrá mez (práh) infekčnosti, jejíž překročení znamená vypuknutí epidemie?
+ Jak dynamiku epidemie ovlivňuje struktura kontaktů v populaci, tedy typ sítě?
+ Jaká preventivní opatření zabrání vzniku epidemie?
+ Jak cílit imunizaci, aby se epidemie nešířila?

Přednáška ukazuje, jak modely na tyto otázky odpovídají:

- Práh vypuknutí: v modelu SIR nastává epidemie při $R_0 > 1$ (otázka 5). V bezškálové síti kritická hranice neexistuje a i málo nakažlivý virus se šíří přes uzly vysokého stupně (P7, s.~22).
- Struktura kontaktů: Keeling a Eames porovnali průběh epidemie SIR v pěti typech sítí (otázka 4).
- Cílení imunizace: v bezškálové síti je velmi účinné cílené očkování uzlů vysokého stupně (P7, s.~22). Při stoprocentní účinnosti vakcíny je třeba očkovat podíl $1 - 1 slash R_0$ populace (P7, s.~15).
- Preventivní opatření: podle modelu COVID-19 ve Wu-chanu by lockdown zavedený o 10 dní dřív posunul vrchol nákazy o 7 dní dříve a snížil celkový počet nakažených o 40,35~% (P7, s.~31).
- Udržení nemoci: bez porodnosti a úmrtnosti každá nemoc odezní, protože nepřibývají noví náchylní jedinci (P7, s.~26).

Stejné otázky se kladou i u jiných procesů šíření. Modely epidemií popisují také počítačové viry, informace, fámy, fake news, módní trendy a inovace (P7, s.~4).

Epidemie je proces v komplexním systému (P7, s.~5). Šíření je nelineární, protože dvojnásobný počet nakažených nevede nutně k dvojnásobnému počtu nových případů. Proces má zpětnou vazbu, protože lidé při epidemii omezují kontakty a zavádějí se opatření. Globální vlny epidemie a prahové hodnoty, například práh kolektivní imunity, emergují z lokálních interakcí jedinců. Průběh je stochastický a závisí na rozdílech mezi lidmi ve zdravotním stavu, v sociálních sítích a v chování.

#q(2, [Popište hlavní metody matematické a výpočetní epidemiologie.], [P7, s.~2 a 7–9; P4, s.~38])

Přednáška jmenuje čtyři skupiny metod (P7, s.~9):

+ *Statistické metody.* Tradiční přístup, který zpracovává historická data. Příkladem je rekonstrukce šíření moru v Evropě v letech 1347–1351 (P7, s.~2).
+ *Dynamické modely.* Modely hostitele a patogenu a modely šíření nemoci zapsané diferenciálními rovnicemi. Patří sem kompartmentové modely SIS, SIR, SIRS a SEIR (otázka 3).
+ *Pravděpodobnostní modely.* Stochastické procesy, perkolace a Markovovy řetězce. Hranice vypuknutí epidemie v síti odpovídá perkolačnímu prahu (P4, s.~38).
+ *Diskrétní matematika, teoretická informatika a síťové modely.* Zkoumá se šíření sociálními sítěmi, například trasování kontaktů (contact tracing).

Výpočetní modely se řadí podle složitosti (P7, s.~8):

#table(columns: (auto, 1fr),
  [*Typ modelu*], [*Předpoklad*],
  [homogenní míšení (homogeneous mixing)], [uzavřená populace, každý jedinec potká kohokoliv jiného se stejnou pravděpodobností],
  [sociální struktura], [populace je rozdělena do překrývajících se skupin, například rodin, pracovišť a zájmových skupin],
  [model kontaktní sítě], [uzly sítě jsou lidé a hrany jsou jejich kontakty],
  [víceúrovňový model (multi-scale)], [spojuje lokální šíření v malých komunitách s migrací a přenosem mezi regiony],
  [agentový model], [každý člověk je samostatný agent; nejpropracovanější přístup a nejvěrnější simulace reality, dovoluje testovat dopady konkrétních opatření, například omezení mobility],
)

Výpočetní model nemoci má dvě části (P7, s.~7). Přenos mezi hostiteli závisí na dynamice přenosu nemoci, na společnosti, dopravě a prostředí a na chování agenta. Progrese uvnitř hostitele závisí na chování agenta a na dynamice vývoje nemoci.

#q(3, [Vyjmenujte a stručně popište základní deterministické modely šíření epidemií.], [P7, s.~10–14])

Populace se dělí do tříd (stavů, kompartmentů) podle zdravotního stavu. Rovnice popisují přechody mezi stavy. Deterministické modely neodpovídají na všechny otázky z otázky 1 (P7, s.~10).

#term[SIS (susceptible – infected – susceptible)][Nejjednodušší varianta. Jedinec onemocní, uzdraví se a může onemocnět znovu. Příklady: chlamydie, lidský papilomavirus, chřipka.]

#term[SIR (susceptible – infected – recovered/resistant/removed)][Jedinec onemocní nejvýš jednou a potom už není náchylný. Důvodem může být imunita, izolace nebo smrt. Příklady: pandemie chřipky, SARS, ebola. Rovnice modelu jsou v otázce 5.]

#term[SIRS][Po vyléčení je jedinec nějakou dobu imunní a potom je znovu náchylný.]

#term[SEIR][Model s inkubační dobou, například pro COVID-19. Přibývá stav E (exposed): jedinec je nakažený, ale ještě není infekční (P7, s.~11).]

#table(columns: (auto, auto, 1fr),
  [*Model*], [*Přechody*], [*Parametry přechodů (P7, s.~11 a~13)*],
  [SIS], [S → I → S], [S → I: infekčnost a míra kontaktu; I → S: míra uzdravení],
  [SIR], [S → I → R], [S → I: infekčnost a míra kontaktu; I → R: míra uzdravení],
  [SIRS], [S → I → R → S], [jako SIR a také R → S: míra ztráty odolnosti],
  [SEIR], [S → E → I → R], [S → E: $lambda(I)$; E → I: $sigma$; I → R: $gamma$; narození $mu N$ a úmrtí $mu$],
)

Rovnice modelu SEIR (P7, s.~11):

$ (dif S)/(dif t) = mu N - lambda(I) S - mu S, quad (dif E)/(dif t) = lambda(I) S - (sigma + mu) E, quad (dif I)/(dif t) = sigma E - (gamma + mu) I, quad (dif R)/(dif t) = gamma I - mu R $

Graf na slajdu P7, s.~12 ukazuje typický průběh modelu SEIR. Podíl S klesá, podíly E a I dosáhnou vrcholu a podíl R roste téměř k 1. Opatření proti epidemii vrchol I sníží a oddálí, aby počet nemocných nepřekročil kapacitu nemocnic („flattening the curve“).

#note[Nad rámec přednášky][Slajd P7, s.~11 symboly nevysvětluje. Obvyklý význam je tento: $mu$ je porodnost a úmrtnost, $lambda(I)$ je síla infekce, která roste s počtem infekčních, $1 slash sigma$ je průměrná inkubační doba a $gamma$ je míra uzdravení.]

#q(4, [Vysvětlete rozdíly mezi matematickým, agentovým a síťovým SIR modelem.], [P7, s.~14 a 16–23; P4, s.~38–40])

Všechny tři modely dělí populaci do stavů S, I a R. Liší se tím, co je jednotkou modelu a jak se jedinci potkávají.

#table(columns: (auto, 1fr, 1fr, 1fr),
  [], [*Matematický*], [*Agentový*], [*Síťový*],
  [jednotka], [celkové počty S, I, R], [jednotlivý agent], [uzel sítě],
  [kontakty], [homogenní prostředí, míra kontaktu závisí jen na součinu $S dot I$], [agenti se náhodně pohybují v prostoru a nakazí se od infekčního souseda], [nákaza se šíří jen po hranách sítě kontaktů],
  [heterogenita], [žádná, populace je velká a homogenní], [populace může být heterogenní, například věkem nebo domácnostmi], [uzly se liší stupněm a polohou v síti],
  [náhoda], [deterministický], [stochastický, model se spouští opakovaně], [stochastický, model se spouští opakovaně],
  [výsledek], [plynulé křivky a analytický vztah $R_0 = beta slash gamma$], [průběh v čase, lze testovat konkrétní opatření], [průběh závisí na typu sítě],
  [NetLogo], [–], [Virus, HIV, epiDEM Basic, epiDEM Travel and Control], [Virus on a Network],
)

*Matematický model* (Kermack a McKendrick) popisuje celkové počty zdravých, nemocných a vyléčených diferenciálními rovnicemi (otázka 5). Předpokládá velkou populaci bez inkubační doby a homogenní prostředí, ve kterém každý může potkat každého. Předpoklady jsou nerealistické, protože model nezohledňuje síť kontaktů, na které šíření závisí (P4, s.~38).

*Agentový model* reprezentuje každého jedince jako agenta (P7, s.~16). Populace může být heterogenní. Agenti se náhodně pohybují v prostoru a zdravý agent se může nakazit od infekčního souseda. Infekční agent může s určitou pravděpodobností zemřít. Variantou jsou modely domácností (household models). Model epiDEM Basic je agentová verze Kermack-McKendrickova modelu, ve které se agent nakazí od jedince na stejném poli nebo v 8-okolí (P7, s.~19).

*Síťový model* reprezentuje kontakty sítí, například náhodnou nebo bezškálovou (P7, s.~21). Zdravý uzel se od infekčního souseda nakazí s danou pravděpodobností. Infekční uzel může zemřít a je pak ze sítě odstraněn i se svými hranami. Výsledek závisí na struktuře sítě:

- V bezškálové síti neexistuje kritická hranice pro vznik epidemie a cílené očkování uzlů vysokého stupně je velmi účinné (P7, s.~22).
- Keeling a Eames (2005) simulovali epidemii SIR v pěti typech sítí se 100 uzly a každý běh opakovali 100krát (P7, s.~23). Podle grafů na slajdu byla v náhodné síti v době vrcholu infekční zhruba 70~% populace. V prostorové a v bezškálové síti to bylo zhruba 45–50~%. V mřížce a v síti malého světa vrchol nepřesáhl zhruba 10~% a přišel mnohem později.

#note[Nad rámec přednášky][Hodnoty jsou odečtené z grafů přibližně. V mřížce a v síti malého světa jsou kontakty lokální a shlukované. Nakažení sousedé mají společné náchylné sousedy, a proto se nákaza šíří pomaleji a zasáhne méně lidí.]

#q(5, [Popište model SIR, vysvětlete pojem základní reprodukční číslo.], [P7, s.~10, 14–15, 19 a 38])

Model SIR dělí populaci do tří skupin:

- S (susceptible), náchylní: nemoc nemají, ale mohou se nakazit,
- I (infected), infekční: nemoc mají a mohou ji šířit,
- R (recovered, resistant, removed): vyléčení a imunní, případně izolovaní nebo zemřelí.

Jedinec prochází stavy v pořadí S → I → R a onemocní nejvýš jednou. Příklady jsou pandemie chřipky, SARS a ebola.

Matematický model SIR (Kermack a McKendrick) předpokládá velkou populaci s jedním výchozím stavem, bez inkubační doby a homogenní prostředí. Míra kontaktu zdravých a nemocných závisí jen na velikostech skupin S a I. Model tvoří diferenciální rovnice (P7, s.~14):

$ (dif S)/(dif t) = -beta (S I)/N, quad (dif I)/(dif t) = beta (S I)/N - gamma I, quad (dif R)/(dif t) = gamma I, quad N = S + I + R = "konst.", quad beta > 0, gamma > 0 $

Parametr $beta$ je infekčnost (contact rate, transmission rate). Udává průměrný počet nových případů, které jeden případ vyvolá za jednotku času. Parametr $gamma$ je míra uzdravení (recovery rate). Slajd ho označuje také jako úmrtnost, protože do R přecházejí vyléčení i zemřelí. Průměrné trvání infekční periody je $1 slash gamma$.

*Základní reprodukční číslo* $R_0$ (basic reproduction number) je průměrný počet lidí, které nakazí jeden nemocný během celé své infekční periody v plně náchylné populaci. Je to součin počtu nových případů za jednotku času a délky infekční periody:

$ R_0 = beta dot 1/gamma = beta / gamma $

- Epidemie nastává při $R_0 > 1$. Čím je hodnota vyšší, tím hůř se šíření kontroluje.
- Při stoprocentní účinnosti vakcíny je třeba očkovat podíl populace $1 - 1 slash R_0$. Pro spalničky s $R_0 = 15$ je to $1 - 1 slash 15 approx 0","93$, tedy přibližně 93~% populace.
- Hodnoty $R_0$ ze slajdu: spalničky 12–18, neštovice 6–7, obrna 5–7, zarděnky 5–7, SARS 2–5, HIV 2–5, ebola 1,5–2,5.

Práh 1 plyne z rovnic. Na začátku epidemie je téměř celá populace náchylná, $S approx N$. Rovnice pro I pak zní $(dif I) slash (dif t) approx (beta - gamma) I$. Počet infekčních roste, když $beta > gamma$, tedy když $R_0 > 1$.

V průběhu epidemie se sleduje efektivní reprodukční číslo $R_e$. Model eboly v Sierra Leone odhadl $R_e approx 0","77$ pro období od prosince 2014 do února 2015, kdy epidemie ustupovala. Od února do dubna 2015 vzrostlo $R_e$ na přibližně 1,98 a epidemie se znovu šířila (P7, s.~38).

#note[Nad rámec přednášky][Odvození prahu 1 z rovnic na slajdu není. $R_0$ platí pro začátek epidemie v plně náchylné populaci. $R_e$ zohledňuje, že část populace už je imunní nebo že platí opatření. Slajd P7, s.~14 uvádí u Kermacka a McKendricka rok 1972. Jejich původní práce vyšla v roce 1927.]

#note[Rozpor ve slajdech][Slajd P7, s.~19 uvádí pro model epiDEM Basic odhad $R_0 = N ln(S(0) slash S(t)) slash (N - S(t))$ a označuje $S(0)$ jako výchozí počet nakažených. Ve vzorci jde o počet náchylných. Výraz $N - S(t)$ je počet lidí, kteří se do času $t$ nakazili.]

#q(6, [Popište alespoň tři možnosti, jak lze výpočetní epidemiologické modely rozšiřovat (zdokonalovat, udělat realističtější).], [P7, s.~24–45])

+ *Podrobnější populační model* (P7, s.~24). Agenti mají věk, například nejnižší a nejvyšší věk, kdy mohou onemocnět, nebo náchylnost, která se s věkem mění. Mají imunitu a u informací a technologií také schopnost je šířit. Liší se množstvím a typy kontaktů.
+ *Modelování kontaktů* (P7, s.~25). Od nejjednoduššího po nejpodrobnější:
  - homogenní populace, kde míra kontaktu závisí na počtech nemocných a zdravých,
  - subpopulace s častými kontakty uvnitř a s méně kontakty navenek, například sociální skupiny nebo fyzicky oddělená místa,
  - abstraktní model společenského života, kde agent denně absolvuje trasu a setkává se na ní s dalšími agenty,
  - statická sociální síť, ve které mohou mít kontakty různé váhy,
  - konkrétní model společenského života postavený na geografických a demografických datech.
+ *Populační dynamika a čas* (P7, s.~26). Porodnost a úmrtnost jsou nutné u nemocí, po kterých jedinci získávají trvalou imunitu. Bez populační dynamiky každá nemoc odezní, protože nepřibývají další možné oběti. Časové hledisko zahrnuje i roční období.
+ *Zásahy proti epidemii* (P7, s.~26). U nemocí je cílem šíření omezit, u technologií ho naopak urychlit, například reklamou. Šíření nemoci omezují fyzické bariéry, které snižují množství kontaktů, a vakcinace. Vakcinace může být preventivní nebo až po vypuknutí, plošná, cílená nebo náhodná. Dalším zásahem je vybití nemocných, případně i zdravých jedinců. V modelu se zásah projeví změnou parametru infekčnosti.
+ *Mutace nemoci* (P7, s.~27). U chřipky se objevují nové varianty. Koevoluce populace a viru udržuje diverzitu populace. Modelovat lze i koevoluci léku a viru.

Příklady rozšířených modelů z přednášky:

- Sezónní chřipka (P7, s.~28): klasický model SIR se kombinuje s daty o počasí a o mobilitě. Sezónnost ovlivňuje klima, shromažďování lidí v budovách a imunita populace.
- COVID-19 ve Wu-chanu (P7, s.~31–35): agentem je čtvrť, sociální vztahy tvoří síť malého světa a parametry každé fáze epidemie se určily proložením modelu SEIR skutečnými daty. Model porovnával scénáře uzavření města.
- Ebola v Sierra Leone (P7, s.~37–38): agentový model se 6 miliony agentů na síti malého světa zahrnuje vliv pohřebních rituálů na přenos a hodnotí izolaci nakažených.
- Umělé město Peking (P7, s.~39–45): 19 milionů agentů a 8 milionů lokací. Agenti mají pravidelné kontakty v rodině, s přáteli a s kolegy a náhodné kontakty v dopravě. Problémem bylo získání dat a příprava syntetické populace. Nejvíc nákaz bylo ve věkové skupině 10–20 let a nejčastějším místem šíření byla domácnost.

= Adaptivita a emergence (otázky 7–9)

#q(7, [Vysvětlete vztah mezi adaptivitou a emergencí v komplexním systému.], [P8, s.~2–5 a 36–38; P1, s.~24–25; EK, s.~4; P3, s.~50; P7, s.~5 a 30; CV11])

*Adaptivita* (přizpůsobování) je vlastnost komplexního systému. Je to schopnost systému měnit chování podle vnějších podnětů. Na úrovni agenta to znamená, že jednotlivé prvky mění chování na základě zkušeností, zpětné vazby nebo změn prostředí (P8, s.~2). Úvodní přednáška uvádí mezi vlastnostmi komplexních systémů dynamiku a adaptabilitu. V systému neustále dochází ke změnám a k přizpůsobování okolnostem, ostatním entitám a zkušenostem (P1, s.~25).

*Emergence* jsou projevy na makroúrovni, které nemají ekvivalent na mikroúrovni, tedy u jedinců (P1, s.~25). Souvisí se samoorganizací, tedy s vyvstáváním řádu „zdola“ bez centrálního vedení. Při samoorganizaci vzniká chování, které není zakotvené v pravidlech, jimiž se řídí jednotlivci (P1, s.~24).

Vztah mezi adaptivitou a emergencí podle přednášky P8 (s.~2):

- Adaptivita vytváří podmínky pro emergenci. Když se agenti učí a přizpůsobují, jejich interakce mohou vést k neočekávaným kolektivním projevům, například k samoorganizaci, kolektivní inteligenci nebo stabilním vzorcům chování. Vznikají nové vlastnosti nebo nové chování celku.
- Bez schopnosti přizpůsobení by systém zůstal statický a nevykazoval by nové kolektivní vlastnosti. K emergenci by tedy nedocházelo.

Vazba působí i opačným směrem. Agenti v adaptivním modelu reagují na změny, které vznikají na úrovni celého systému. Přednáška tomu říká zpětnovazební smyčky (P8, s.~3). Emergentní vzorec je pro agenty novým prostředím. Agenti se mu přizpůsobí a svým přizpůsobením ho dál mění.

Adaptivita je také příčinou heterogenity. Jedinci mají odlišné zkušenosti, přizpůsobují se jim, a proto se od ostatních liší (P1, s.~25). Různí agenti se přizpůsobují odlišně a výsledky celku jsou proto pestré (P8, s.~3).

Komplexní adaptivní systém je dynamicky se měnící síť agentů, kteří trvale a paralelně vnímají, konají a reagují na sebe navzájem. Celkové chování systému vyvstává z obrovského množství rozhodnutí jednotlivců. Systém se dokáže adaptovat a učit ze zkušeností. Příklady jsou mraveniště, imunitní systém, mozek, biosféra, politická strana, ekonomika a kapitálový trh (EK, s.~4).

Příklady z předmětu:

- Mraveniště: mravenci se řídí jednoduchými pravidly, sledují feromony a hledají potravu. Adaptivita na lokální podněty vede k organizaci kolonie (P8, s.~5).
- Predátor a kořist: v pozitivní (posilující) smyčce znamená víc ovcí víc potravy pro vlky a populace vlků roste. V negativní (regulující) smyčce víc vlků víc loví, ovcí ubývá a nedostatek potravy pak reguluje populaci vlků. Stavy obou populací cyklicky kolísají (P8, s.~4).
- Wolf Sheep Predation s adaptivním chováním: vlci se nasměrují k místu s nejvyšší hustotou ovcí a ovce k místu s nejnižší hustotou vlků (CV11). V experimentu na P8, s.~36–38 se s adaptivním chováním obou druhů zmenšila amplituda i směrodatná odchylka obou populací (model M5).
- Epidemie: šíření viru mění chování lidí, lidé omezují kontakty a zavádějí se opatření. Tyto změny ovlivňují další průběh epidemie (P7, s.~5). Proto má být i simulace epidemie adaptivní (P7, s.~30).

Přednáška P3 uvádí adaptivitu jako jeden z důvodů pro agentový model. Agent mění chování a proměnlivost sama je předmětem zkoumání, nikoli vstupem modelu. Agenti tvoří komunity, které se adaptují a učí, a z minulého chování proto nelze usuzovat na budoucí (P3, s.~50).

#note[Nad rámec přednášky][Tvrzení ze slajdu P8, s.~2, že bez adaptivity k emergenci nedochází, platí pro adaptivitu v širokém smyslu, kdy agent mění chování podle lokálních podnětů. V tomto smyslu přednáška počítá mezi adaptivní i mravence, kteří se řídí jednoduchými pravidly (P8, s.~5). Když se adaptivitou myslí jen změna pravidel učením nebo evolucí, emergence vzniká i bez ní. Hra Life a virtuální mravenci mají pevná deterministická pravidla, a přesto v nich vznikají složité struktury (P2, s.~14; P3, s.~20–22).]

#q(8, [Uveďte, jaké výpočetní přístupy či algoritmy lze použít k implementaci adaptivních agentů nebo adaptivních populací.], [P8, s.~3, 7–8, 28 a 30–35; P3, s.~44–47; P5, s.~18; CV9; CV11])

Přednáška uvádí čtyři mechanismy a algoritmy adaptivity (P8, s.~7):

+ *Rojová (swarm) inteligence*: kolektivní adaptace, například optimalizace mravenčí kolonií.
+ *Adaptace založená na pravidlech*: agenti se řídí podmíněnými pravidly typu IF-ELSE.
+ *Učení posilováním*: agenti aktualizují strategie na základě odměn, například algoritmem #box[Q-learning].
+ *Genetické algoritmy*: populace se vyvíjejí mutacemi a křížením.

Jednotlivý agent se adaptuje učením, tedy v průběhu času zdokonaluje své strategie, například učením posilováním. Celá populace se adaptuje evolucí, tedy selekcí a mutací (P8, s.~3).

*Rojová inteligence* je souhrnný pojem pro kolektivní chování systémů, které se skládají z velkého počtu jednoduchých agentů interagujících navzájem a s prostředím (P8, s.~8). Má čtyři principy:

- decentralizace: neexistuje centrální řídicí prvek a každý agent jedná jen podle svých lokálních informací,
- samoorganizace: globální chování systému, například nalezení nejkratší cesty nebo stavba hnízda, emerguje z jednoduchých interakcí agentů,
- lokální interakce: agenti komunikují přímo, například fyzickým kontaktem nebo zrakem, nebo nepřímo stigmergií,
- stigmergie: komunikace skrze stopy zanechané v prostředí (otázka 10).

Příklady jsou mravenčí algoritmy (otázky 11–13) a heuristiky inspirované chováním včel (P8, s.~28). Včelí algoritmus (Bees Algorithm) dělí včely na průzkumníky a čekatele. Z řešení, která našli průzkumníci, se vybere $X$ nejlepších, z toho $E$ elitních. Čekatelé se k nim připojí, přednostně k elitním, a prohledávají jejich okolí. Do další generace pokračuje $X$ nejlepších řešení a $N - X$ nových průzkumníků. Při optimalizaci včelím rojem (Bee Colony Optimization) včely střídavě hledají vlastní řešení a vracejí se do úlu, kde si řešení vymění. Včela buď získá pro své řešení následovníky, nebo své řešení nahradí cizím.

*Adaptace založená na pravidlech* je průběžná úprava rozhodovacích pravidel agentů v reakci na proměnlivé podmínky prostředí (P8, s.~30). Na úrovni agentů se měří:

- míra učení: změna užitku nebo fitness agenta v čase,
- změna pravidel: počet a velikost aktualizací rozhodovacích pravidel,
- strategická diverzita: entropie rozložení strategií v populaci,
- úspěšnost adaptace: podíl agentů, kteří po změně prostředí dosáhnou cílového užitku.

Na úrovni systému se měří stabilita makrovzorců a resilience s adaptací. Resilience je plocha pod křivkou výkonu v běžném stavu a po šoku. Menší propad výkonu po šoku znamená lepší adaptaci. Příklady z předmětu: hráč v El Farol používá ze své sady prediktorů ten, který by v minulých týdnech fungoval nejlépe (P3, s.~44–47; CV9). Agent v modelu Segregation po delší frustraci sníží požadovaný podíl podobných sousedů (CV11).

*Učení posilováním* (reinforcement learning, RL) je učení metodou pokus–omyl s odměnami za provedené akce. Cílem agenta je maximalizovat kumulativní odměnu v čase (P8, s.~31). Používá tyto pojmy: stav (popis aktuální situace prostředí), akce (rozhodnutí agenta, co udělat), odměna (číselné ohodnocení výsledku akce), politika $pi$ (strategie, podle které agent vybírá akce) a hodnotící funkce (očekávaná kumulativní odměna).

Algoritmus Q-learning se učí odhadovat hodnotu akcí. Funkce $Q(s, a)$ říká, jak výhodné je provést akci $a$ ve stavu $s$ (P8, s.~32). Aktualizace probíhá podle vzorce

$ Q(s, a) <- Q(s, a) + alpha (r + gamma max_(a') Q(s', a') - Q(s, a)) $

kde $alpha$ je míra učení (learning rate), tedy jak rychle se agent učí, $gamma$ je diskontní faktor (discount factor), tedy jak moc agent zohledňuje budoucí odměny, $r$ je okamžitá odměna a $s'$ je nový stav po akci. Výraz v závorce za $alpha$ je chyba časové diference (TD error).

Testovací úloha je Cliff Walking (P8, s.~33–34). Agent jde po mřížce 4 × 12 z levého dolního rohu do pravého dolního rohu a vyhýbá se útesu podél spodního okraje. Každý tah má odměnu −1. Vstup na útes má odměnu obvykle −100 a buď ukončí epizodu, nebo vrátí agenta na start. V NetLogu se úloha řeší rozšířením q-learning.

*Genetický algoritmus*: populace se vyvíjí mutacemi a křížením (P8, s.~7). Podrobnosti přednáška neuvádí.

Další přístupy z předmětu:

- Imitace: hráč převezme strategii nejúspěšnějšího souseda (model Prisoner's Dilemma Basic Evolutionary, P5, s.~18).
- Reakce na vnímané okolí: vlk se nasměruje k místu s nejvyšší hustotou ovcí (CV11).
- Velký jazykový model jako rozhodovací mechanismus agenta (otázka 20).

Adaptivitu lze měřit indikátory, jako je rychlost konvergence, variabilita chování a schopnost zotavení z mimořádné události. Experimenty simulují změnu prostředí a sledují reakci agentů. Výsledky se zobrazují grafy, histogramy a časovými řadami (P8, s.~35).

#note[Nad rámec přednášky][Genetický algoritmus obvykle kóduje strategii agenta jako řetězec. Úspěšnější agenti se častěji rozmnožují a potomci vznikají křížením a mutací.]

#q(9, [Uveďte příklad komplexního systému s adaptivními agenty.], [P8, s.~4–6; EK, s.~4; P3, s.~41–43; CV9])

Přednáška P8 uvádí tyto příklady adaptace v komplexních systémech (s.~5):

- Mraveniště: mravenci se řídí jednoduchými pravidly, sledují feromony a hledají potravu. Adaptivita na lokální podněty vede k organizaci kolonie.
- Ekosystémy: populace predátorů a kořisti se adaptují na změny prostředí, například na dostupnost potravy (P8, s.~4).
- Imunitní systém: buňky adaptivně reagují na patogeny a z jejich kolektivních interakcí vzniká obranný mechanismus celého organismu.
- Finanční trhy: investoři adaptují své strategie podle informací a trendů. Vznikají burzovní bubliny a krize, které nelze vysvětlit jen chováním jednotlivce.
- Dopravní systémy: řidiči adaptují rychlost a trasu podle hustoty provozu. Vznikají dopravní zácpy, nebo naopak plynulý provoz.
- Sociální sítě: uživatelé adaptují své interakce podle obsahu a reakcí ostatních. Vznikají virální jevy a trendy a utváří se kolektivní nálada.

Za komplexní adaptivní systémy považuje přednáška EK také mozek, biosféru, politickou stranu, ekonomiku a kapitálový trh (EK, s.~4). Přednáška P8 ukazuje jako modely v NetLogu Segregation, Sugarscape 2 Constant Growback, Prisoner's Dilemma Basic Evolutionary a El Farol (P8, s.~6).

*Podrobný příklad: problém El Farol* (W. Brian Arthur, 1994; P3, s.~41–43).

- Agenti: 100 hráčů, kteří se každý týden současně rozhodují, zda půjdou do baru El Farol, nebo zůstanou doma.
- Prostředí: bar s omezenou kapacitou. Hráči nejvíc chtějí jít do volného baru, méně být doma a nejméně jít do přeplněného baru.
- Adaptivita: každý hráč má několik prediktorů návštěvnosti a používá ten, který by v minulých týdnech předpověděl návštěvnost nejpřesněji. Hráči jsou omezeně racionální, nemají úplné informace a uvažují induktivně, tedy se učí z historických dat.
- Emergence: návštěvnost osciluje kolem kapacity baru, aniž by se hráči domlouvali. Vzniká samoorganizovaná kooperace (P3, s.~42–43).

Žádná čistá deterministická strategie nemůže fungovat, když ji používají všichni hráči. Když všichni čekají volný bar, přijdou všichni a bar je plný. Hráči proto musí mít různé prediktory a průběžně je měnit. Systém má heterogenitu, vývoj v čase a samoorganizaci (P3, s.~41–42).

= Stigmergie a mravenčí algoritmy (otázky 10–13)

#q(10, [Vysvětlete pojem stigmergie.], [P8, s.~8–12, 17–18 a 25–27; P1, s.~9; ML Ants, Termites])

Stigmergie je komunikace skrze stopy zanechané v prostředí (P8, s.~8). Pojem zavedl entomolog Pierre-Paul Grassé (1959). Zjistil, že termiti dovedou reagovat na nově vzniklé podněty a že jejich reakce se stává novým podnětem (P8, s.~12).

Definice podle přednášky: stigmergie je druh reaktivní komunikace, kdy stopa zanechaná v prostředí jedním agentem stimuluje příští akci stejného nebo jiného agenta. Výsledek akce se stává novým stimulem a akce se mohou řetězit (P8, s.~12).

Stigmergie se od jiných způsobů komunikace liší tím, že je (P8, s.~12):

- nepřímá,
- nesymbolická,
- zprostředkovaná prostředím, ve kterém se zprávy uchovávají,
- lokální, protože informaci lze získat jen na místě, kde je uložená.

U mravenců se stigmergie realizuje feromonem (P8, s.~11–12). Mravenci se řídí jednoduchými pravidly a chemickými signály a reagují na potřeby kolonie. Bez plánu a bez centrálního řízení tak vzniká složitý emergentní řád, například stavba mraveniště (P1, s.~9). Stigmergie je jeden ze čtyř principů rojové inteligence. Další tři jsou decentralizace, samoorganizace a lokální interakce (P8, s.~8).

Přednáška ukazuje stigmergii na mravencích, kteří hledají nejkratší cestu k potravě podle feromonové stopy (otázka 11, model Ants). Silnější stopa přiláká víc mravenců a ti ji dál posílí (pozitivní zpětná vazba). Stopa vyprchává, a proto mravence nezmatou stopy k vyčerpaným zdrojům (P8, s.~14 a 17).

Další jevy z přednášky P8 slajdy stigmergií výslovně nenazývají. Odpovídají ale její definici, protože podnětem pro další akci je změna prostředí:

- Termiti shromáždí třísky do jedné hromady. Termit zvedne třísku a položí ji, když najde další třísku. Podnětem pro jeho akci je tedy hromádka, kterou vytvořili jiní termiti (P8, s.~27; model M4).
- Mravenci třídí objekty v mraveništi. Objekt spíš zvednou, když si z okolí pamatují málo stejných objektů, a spíš ho položí, když si jich pamatují hodně. Z náhodného zvedání a pokládání vznikají skupiny stejných objektů (P8, s.~25–26).
- Termiti v Brazílii postavili systém kolonií starý 4000 let s 200 miliony nadzemních staveb na ploše 230 tisíc km², který je vidět z vesmíru (P8, s.~9). Přednáška ukazuje také stavbu vosího hnízda jako příklad algoritmu (P8, s.~10).

Ve výpočetní praxi se interakce agentů na bázi stigmergie využívá k řešení optimalizačních úloh v algoritmech ACO (P8, s.~18; otázka 12).

#note[Nad rámec přednášky][Název je složen z řeckých slov stigma (značka) a ergon (práce). Literatura rozlišuje stigmergii, při které agent zanechá zvláštní signál, například feromon (anglicky marker-based nebo sign-based stigmergy), a stigmergii, při které je podnětem samotný výsledek práce, například hromádka třísek (sematectonic stigmergy). Další příklady jsou vyšlapané cestičky v trávníku (model Paths v Models Library) a úpravy článků na Wikipedii. Rozdělení na dva druhy pochází z obecné znalosti a české názvy obou druhů se nepodařilo ověřit.]

#q(11, [Popište mravenčí algoritmus hledání nejkratší cesty.], [P8, s.~13–17; P1, s.~9–10; ML Ants])

*Pokus s dvojitým mostem* (P8, s.~13). Deneubourg a kol. (1983) studovali kolektivní chování argentinských mravenců druhu _Linepithema humile_. Mraveniště spojili se zdrojem potravy dvěma stejně dlouhými lávkami. Mravenci se zpočátku pohybují náhodně a obě lávky používají stejně často. Když najdou zdroj potravy, vyznačí si cestu. Na jedné lávce vznikne silnější koncentrace stopy. Ta přiláká víc mravenců a ti stopu dál posilují (pozitivní zpětná vazba). Časem celá kolonie používá jen jednu lávku. Při opakování pokusu je každá lávka vybrána v 50~% případů. Výsledek lze využít v úlohách, které hledají nejkratší cestu.

*Lávky nestejné délky* (P8, s.~14). Goss a kol. (1989) použili dvě nestejně dlouhé lávky. Na kratší lávce se dřív vytvoří silnější stopa, protože se tudy mravenci rychleji vracejí. Formální model volby lávky:

$ p_1 = (m_1 + k)^h / ((m_1 + k)^h + (m_2 + k)^h), quad p_2 = 1 - p_1 $

kde $m_1$ a $m_2$ jsou počty mravenců, kteří si vybrali první a druhou lávku, a $p_1$ je pravděpodobnost výběru první lávky. Parametry $k$ a $h$ závisí na experimentálních datech, $k approx 20$ a $h approx 2$. Chování mravenců ovlivňuje pozitivní zpětná vazba (působení silnější stopy) a negativní zpětná vazba (na delší cestě je stopa slabší). Mravenec se tak dá modelovat jako výpočetní agent, který se rozhoduje podle pravidel, tedy výpočtů podle vzorce. Podle přednášky jsou takoví agenti schopni vyřešit problém minimální kostry grafu.

*Příklad* (P8, s.~15). Graf má vrcholy A, B, C, D, E a F. Z bodu B do bodu D vedou dvě cesty: kratší přes C (dvě hrany délky 0,5) a delší přes F (dvě hrany délky 1). Na začátku není na hranách žádná stopa a v bodech B a D je po 30 mravencích. Mravenci se náhodně rozejdou, 15 na každou stranu. V dalším kroku má stopa na hranách přes C intenzitu 30 a na hranách přes F intenzitu 15. Z bodu A přijde 30 nových mravenců. V bodě B zaznamenají stopu intenzity 30 směrem k C a stopu intenzity 15 směrem k F. Směr do C je pro ně dvakrát pravděpodobnější, a proto jich 20 jde přes C a 10 přes F.

*Pravidla mravence* (P8, s.~16). Mravenci si konstruují trasy mezi zdroji potravy a mraveništěm. Podle přednášky jde o minimální kostru grafu, ke které je vede snaha spotřebovat minimum energie. Každý mravenec se řídí pěti pravidly:

+ Vyhýbá se překážkám, tedy do ničeho bezcílně nevráží.
+ Náhodně bloudí. Když nevnímá stopu, volí směr náhodně se stejnými pravděpodobnostmi. Když stopu vnímá, volí s vyšší pravděpodobností směr, ve kterém je stopa silnější.
+ Když nese potravu, zanechává stopu a buď se pohybuje náhodně, nebo sleduje jinou stopu k mraveništi.
+ Když najde zdroj potravy, část potravy sebere.
+ Když dojde zpět do mraveniště, potravu uloží.

*Vlastnosti* (P8, s.~17):

- Když je vzdálenost zdroje a mraveniště vzhledem k akčnímu rádiu mravence dost malá, stačí k nalezení zdroje náhodné bloudění.
- Zdroje se většinou nacházejí jen v jednom směru od mraveniště a část mravenců cestou zahyne nebo ji chytí predátor. Mravenců proto musí být dostatečný počet.
- Stopu zanechávají jen mravenci, kteří nesou potravu. Proto všechny stopy vedou ke zdrojům.
- Od chvíle, kdy první mravenec donese potravu do mraveniště, je vyznačená i zpáteční cesta.
- Stopa vyprchává, a proto mravence nezmatou stopy vedoucí k vyčerpaným zdrojům.
- Sklon bloudit dovoluje mravencům najít zkratky a trasu optimalizovat.

Nejkratší cesta je emergentní vlastnost kolonie a žádný jednotlivý mravenec ji nezná. Model Ants v NetLogu ukazuje stejný mechanismus na třech hromádkách potravy (P1, s.~9–10; model M1). Kolonie vybírá potravu od nejbližší hromádky, protože stopa k ní je krátká a vyprchá méně, než ji další mravenci obnoví.

#note[Neověřeno][Slajd P8, s.~13 uvádí pro pokus s dvojitým mostem rok 1983. Webové vyhledávání k pokusu s dvojitým mostem a argentinskými mravenci dohledalo článek Deneubourg, Aron, Goss a Pasteels (1990), The Self-Organizing Exploratory Pattern of the Argentine Ant. Zda tento článek popisuje stejně dlouhé lávky a zda existuje práce z roku 1983 se stejným pokusem, se nepodařilo ověřit.]

#note[Nad rámec přednášky][Slajd P8, s.~15 neuvádí, proč má stopa přes C intenzitu 30. Mravenci přes C projdou celou kratší cestu za stejný čas, za který mravenci přes F ujdou jen polovinu delší cesty. Na hranách přes C proto zanechali stopu mravenci z B i mravenci z D. Goss a kol. (1989) podle sekundárních zdrojů také zjistili, že když se kratší lávka přidala až poté, co vznikla stopa na delší, většina mravenců zůstala na delší lávce. Skutečný feromon totiž vyprchává pomalu. Proto umělé mravenčí algoritmy nastavují vyprchávání rychlejší než v přírodě.]

#q(12, [Vysvětlete princip ACO algoritmů.], [P8, s.~7 a 18–24])

ACO (Ant Colony Optimization, optimalizace mravenčí kolonií) vychází ze samoorganizované činnosti mravenců. Interakci agentů na bázi stigmergie lze využít k řešení optimalizačních úloh (P8, s.~18). ACO patří mezi metody rojové inteligence (P8, s.~7).

*Mravenčí model ACO* (P8, s.~20):

- Počet mravenců je konečný a komunikace je nepřímá.
- Nejkratší cesta z místa A do místa B se hledá na základě posloupností tahů, tedy řešení lokálních situací.
- Výhodnější cesta se pozná podle intenzivnější feromonové stopy. Stopa funguje jako pozitivní zpětná vazba, která posiluje žádoucí chování.
- Mravenec se rozhoduje podle lokální informace. Veřejná informace je intenzita feromonové stopy a soukromá informace je jeho interní stav.
- Podle konkrétní úlohy lze mravencům nadefinovat další schopnosti. Umělý mravenec se od přírodního liší tím, že má paměť, není slepý k vlastnostem prostředí a žije v diskrétním čase.

*Princip algoritmu* (P8, s.~21–23, vzorce v otázce 13):

+ Na všech hranách grafu se nastaví počáteční intenzita stopy a mravenci se rozmístí do vrcholů.
+ Každý mravenec staví řešení krok po kroku. Další vrchol volí náhodně s pravděpodobností, která roste s intenzitou stopy na hraně a s viditelností vrcholu. Viditelnost je převrácená hodnota vzdálenosti, takže bližší vrchol se volí přednostně. Navštívené vrcholy si mravenec pamatuje v tabu-listu a znovu je volit nemůže.
+ Když mravenci dokončí svá řešení, část stopy na hranách vyprchá a každý mravenec umístí feromon na hrany svého řešení.
+ Kroky 2 a 3 se opakují po stanovený počet opakování, nebo dokud všichni mravenci nenajdou stejnou cestu. Výsledkem je nejlepší nalezené řešení.

Parametry $alpha$ a $beta$ určují poměr mezi významem stopy a významem viditelnosti. Při $alpha = 0$ stopa nemá vliv (P8, s.~22–23).

*Výhody ACO* (P8, s.~18):

+ škálovatelnost: postup je vhodný pro celou třídu úloh,
+ odolnost řešení vůči šumu (na slajdu „robustnost řešení“),
+ adaptabilita: algoritmus může reagovat na změny zadání nebo prostředí, například na vznik nové překážky.

*Aplikace* (P8, s.~19):

- Statické kombinatorické optimalizační úlohy:
  - problém obchodního cestujícího (otázka 13),
  - přiřazovací problémy, například rozmístění $M$ zařízení v $N$ lokalitách s co nejnižšími náklady,
  - rozvrhování, například rozdělení výroby mezi stroje tak, aby každý stroj v každém okamžiku prováděl nejvýš jednu úlohu a celkový čas byl co nejkratší,
  - rozvážení zboží zákazníkům: každého zákazníka navštíví jen jedno vozidlo a jen jednou, kapacita vozidla a délka jeho trasy jsou omezené a všechna vozidla vyjíždějí ze stejného depa a vracejí se do něj,
  - barvení grafu minimálním počtem barev.
- Dynamické kombinatorické optimalizační úlohy: směrování v sítích, například propojování telefonních hovorů nebo optické sítě.

#note[Nad rámec přednášky][První algoritmus ACO, Ant System, navrhli Colorni, Dorigo a Maniezzo (1992) pro problém obchodního cestujícího. Pozdější varianty jsou Ant Colony System (Dorigo a Gambardella, 1997) a MAX-MIN Ant System (Stützle a Hoos), který omezuje množství feromonu shora i zdola. Vyprchávání stopy brání tomu, aby se kolonie příliš brzy soustředila na jedno řešení. Při $beta = 0$ rozhoduje jen stopa a kolonie se rychle soustředí na řešení, které nemusí být dobré. ACO najde dobré řešení, ale nezaručuje, že je optimální.]

#q(13, [Vysvětlete zadání problému obchodního cestujícího a jeho řešení použitím ACO algoritmu.], [P8, s.~19 a 21–24])

*Zadání* (P8, s.~21). Problém obchodního cestujícího (traveling salesman problem, TSP) má $n$ měst propojených cestami. Města a cesty tvoří graf. Hledá se nejkratší okružní cesta, která každým městem projde právě jednou. Vzdálenost měst $i$ a $j$ je $d_(i j)$, například eukleidovská vzdálenost $d_(i j) = sqrt((x_i - x_j)^2 + (y_i - y_j)^2)$.

*Mravenec jako agent* (P8, s.~21):

- Počet mravenců ve městě $i$ v čase $t$ je $b_i (t)$ a celkový počet mravenců je $m = sum_i b_i (t)$.
- Mravenec volí další město s pravděpodobností, která je funkcí vzdálenosti města a množství feromonu na cestě k němu.
- Již navštívené město si znovu vybrat nemůže. Navštívená města si pamatuje v tabu-listu, ze kterého se nakonec spočítá délka jeho cesty.
- Po dokončení okružní trasy umístí feromon na každou hranu své cesty.

*Pravděpodobnost přechodu* mravence $k$ z města $i$ do města $j$ (P8, s.~22):

$ p_(i j)^k (t) = cases(display(([tau_(i j)(t)]^alpha dot [eta_(i j)]^beta) / (sum_(l in J_k) [tau_(i l)(t)]^alpha dot [eta_(i l)]^beta)) quad & "pro" j in J_k, 0 & "jinak") $

kde $J_k$ je množina přípustných měst, tedy měst, která nejsou v tabu-listu mravence $k$. Intenzita stopy $tau_(i j)(t)$ na hraně $(i, j)$ informuje o mravencích, kteří hranou prošli. Viditelnost $eta_(i j) = 1 slash d_(i j)$ zvýhodňuje bližší města a na rozdíl od intenzity stopy se nemění. Parametry $alpha$ a $beta$ popisují vztah mezi viditelností vrcholu a důležitostí stopy. Při $alpha = 0$ stopa nemá vliv (P8, s.~21–23).

*Obnovení stopy* (P8, s.~21). Volbou dalšího města se mravenec přesune z času $t$ do času $t + 1$, takže okruh dokončí každý $n$-tý krok. Potom se stopa obnoví podle vzorce

$ tau_(i j)(t + n) = rho dot tau_(i j)(t) + Delta tau_(i j) $

kde $rho$ je podíl stopy, který mezi časy $t$ a $t + n$ zůstane, a $Delta tau_(i j)$ je změna množství feromonu, tedy feromon, který na hranu přidali mravenci.

*Algoritmus – mravenčí cyklus* (P8, s.~23):

+ Inicializace: mravenci se rozmístí do měst a nastaví se počáteční intenzity všech stop $tau_(i j)(0)$. Prvním prvkem v tabu-listu mravence je město, ve kterém začíná.
+ V každém kroku si mravenec zvolí další město s pravděpodobností $p_(i j)^k (t)$.
+ Po $n$ krocích všichni mravenci dokončí svou cestu. Spočítá se délka všech okruhů, uloží se nejkratší z nich a obnoví se stopy.
+ Hledání končí po stanoveném počtu opakování celého algoritmu, nebo když všichni mravenci najdou stejnou cestu.

Experimentálně nalezené optimální hodnoty parametrů jsou $alpha = 1$, $beta = 5$ a $rho = 0","5$ (P8, s.~23). Komunitní model AntSystem pro NetLogo má posuvníky num-of-nodes, num-of-ants, alpha, beta a rho, graf Best Tour Cost s délkou nejlepšího okruhu v čase a histogram Tour Cost Distribution s délkami okruhů všech mravenců (P8, s.~24).

*Příklad volby města.* Mravenec stojí ve městě A a může jít do B, C nebo D. Vzdálenosti jsou $d_(A B) = 2$, $d_(A C) = 4$ a $d_(A D) = 5$. Stopa je $tau_(A B) = 1$, $tau_(A C) = 1$ a $tau_(A D) = 2$. Při $alpha = beta = 1$ jsou váhy $1 dot 1/2 = 0","5$, $1 dot 1/4 = 0","25$ a $2 dot 1/5 = 0","4$ a jejich součet je 1,15. Mravenec půjde do B s pravděpodobností 0,43, do C s pravděpodobností 0,22 a do D s pravděpodobností 0,35. Město D je nejdál, ale silnější stopa ho zvýhodní před městem C. Při hodnotách ze slajdu $alpha = 1$ a $beta = 5$ rozhoduje hlavně vzdálenost. Mravenec pak půjde do B s pravděpodobností 0,95, do C s pravděpodobností 0,03 a do D s pravděpodobností 0,02.

Po mnoha iteracích se feromon soustředí na hrany krátkých okruhů a většina mravenců staví stejný nebo podobný okruh.

#note[Rozpor ve slajdech][Slajd P8, s.~21 píše, že „(ρ-1) je stupeň vyprchání stopy mezi t a t-n“. Ve vzorci vedle je $rho$ podíl stopy, který zůstane, a vyprchá tedy podíl $1 - rho$. Výraz $rho - 1$ je pro $rho = 0","5$ záporný. Vzorec popisuje období mezi časy $t$ a $t + n$.]

#note[Poznámka ke značení][Slajd P8, s.~22 používá písmeno $k$ pro mravence i pro sčítací index. Zde je sčítací index $l$ a množina přípustných měst $J_k$. Slajd P8, s.~21 označuje počet měst jednou $N$ a jindy $n$. Zde je to všude $n$.]

#note[Nad rámec přednášky][Slajd neuvádí vzorec pro $Delta tau_(i j)$. V původním algoritmu Ant System (Colorni, Dorigo a Maniezzo, 1992) přidá mravenec $k$ na každou hranu svého okruhu množství $Q slash L_k$, kde $L_k$ je délka jeho okruhu a $Q$ je konstanta. Kratší okruh tak dostane víc feromonu. Pozdější práce píšou obnovení stopy ve tvaru $tau_(i j) <- (1 - rho) dot tau_(i j) + Delta tau_(i j)$, kde $rho$ je podíl, který vyprchá. Problém obchodního cestujícího je NP-těžký. Symetrický problém má $(n - 1)! slash 2$ různých okruhů: pro 5 měst 12, pro 10 měst 181 440 a pro 20 měst přibližně $6 dot 10^16$. V praxi se ACO často kombinuje s lokálním vylepšováním okruhu, například s výměnou dvou hran (2-opt).]

= Ekonomické modely (otázky 14–19)

#q(14, [Vysvětlete pojem tragédie obecní pastviny, uveďte analogické situace z reálného života.], [P8, s.~39–43; EK, s.~9; P5, s.~8–12; ML Tragedy of the Commons HubNet])

Tragédie obecní pastviny (tragedy of the commons) nastává, když agenti sdílejí omezený společný zdroj a každý ho využívá ve vlastním zájmu. Zdroj se postupně vyčerpá a ztratí všichni.

Přednáška začíná historickým příkladem (P8, s.~39). V Anglii v 16. století existovaly volné plochy obecní půdy, kde mohli poddaní pást dobytek. S rostoucí velikostí stád se obecní půda postupně vyčerpala. Pojem rozšířil ekolog Garrett Hardin v eseji The Tragedy of the Commons (1968). Jeho hlavní teze je, že populační problém nemá technické řešení a vyžaduje rozšíření morálky.

*Agentový pohled* (P8, s.~39):

- Agenti jsou pastevci a sdílený zdroj je společná pastvina.
- Každý kus dobytka znamená pro pastevce výnos, a proto racionální pastevec zvětšuje stádo.
- Dodatečný kus dobytka zvyšuje výnos svého majitele, ale ztráty nesou všichni. Při menším množství pastvy strádá dobytek všech pastevců.
- Takové chování agentů se nazývá socializace nákladů (ztrát) a privatizace zisků (Double C – Double P Game, Commonize Costs – Privatize Profits).

*Příklad* (P8, s.~40). Pastvina dlouhodobě uživí 100 ovcí, protože pastva stačí dorůstat. Jeden vlastník by pásl 100 ovcí a maximalizoval by zisk. Obec s 20 rodinami by dosáhla dlouhodobého maximálního zisku s 5 ovcemi na rodinu. Stádo 200 ovcí by pastvinu nenávratně zničilo. Každý farmář tuší, že když bude mít každý 10 ovcí, pastvina se zničí. Ví ale také, že jeho individuální vliv je malý a situaci nezvrátí. Snaha všech aspoň dočasně maximalizovat zisk vede k tragédii obecní pastviny.

*Hardinova úvaha* (P8, s.~41):

- Problémy se dělí na technické, které řeší nová technologie, a netechnické, které vyžadují změny ve společnosti.
- Příčinou netechnických problémů je růst lidské populace a rostoucí spotřeba zdrojů. Ubývání zdrojů se promítá do nižší kvality života.
- Náklady a výnosy jsou rozdělené nerovně. Užitek z přidání dalšího kusu dobytka je pro pastevce kladný a pro skupinu záporný.
- Hardin navrhuje tato řešení:
  - privatizace zdroje: veřejný zdroj přejde do osobního vlastnictví a soukromník nese následky i náklady svých rozhodnutí. Teoreticky se pak chová zodpovědněji. Privatizovat ale nelze všechny zdroje.
  - regulace užívání společného zdroje: zdroj zůstane ve veřejném vlastnictví a uživatelé dostanou práva a omezení, například od státu, obce nebo družstva. Příklady jsou systémy povolenek pro rybáře a limity těžby surovin.
  - pokuty za znečišťování,
  - regulace populace: když populace roste exponenciálně a přírodní zdroje jsou omezené, příroda se nestačí obnovit.
- Hardin nesouhlasí s tím, že by k ochraně pastvin stačilo lidské svědomí. Sobečtí jednotlivci podle něj vydělávají víc než nesobečtí.

Jde o sociální dilema, tedy rozpor mezi individuální a kolektivní racionalitou. Struktura je stejná jako u vězňova dilematu pro $N$ hráčů (P5, s.~8–12). Pro jednotlivce je výhodnější přidat zvíře, ale když to udělají všichni, mají všichni méně, než kdyby spolupracovali. Přednáška EK uvádí tragédii obecní pastviny jako příklad zkoumání interakcí mezi civilizací a udržitelnou kapacitou prostředí planety (EK, s.~9).

*Analogické situace* podle přednášky (P8, s.~42):

- developerské projekty,
- rybolov v oceánech,
- poškozování přírodních památek, ke kterým mají návštěvníci neomezený přístup,
- znečišťování klimatu spalováním fosilních paliv,
- znečišťování vody vypouštěním škodlivin,
- vizuální a světelný smog,
- vymírání živočišných druhů kvůli pytláctví,
- kácení deštných pralesů,
- vesmírné smetí na oběžné dráze.

*Model Tragedy of the Commons HubNet* (P8, s.~43) je aktivita HubNet. Uživatelé se připojí jako klienti a vystupují v roli farmářů. Nakupují kozy, které se pasou na společné pastvině a produkují mléko. Vstupy jsou `init-num-goats/farmer` (5), `grazing-period` (34), `grass-growth-rate` (0,5) a `cost/goat` (893). Grafy Milk Supply, Average Revenue, Grass Supply a Goat Population ukazují produkci mléka, průměrný příjem, množství trávy a počet koz. S rostoucím počtem koz ubývá trávy a produkce mléka i průměrný příjem farmářů nejdřív rostou, dosáhnou vrcholu a potom klesají.

#note[Nad rámec přednášky][Příklad s pastvinou použil už ekonom William Forster Lloyd (1833). Elinor Ostrom ukázala, že komunity dokážou společný zdroj dlouhodobě spravovat vlastními pravidly, a v roce 2009 získala Nobelovu cenu za ekonomii. Hardin později připustil, že esej měla nést název tragédie neregulované obecní pastviny. Další analogické situace jsou nadužívání antibiotik, které vede k rezistenci bakterií, dopravní zácpy a společná kuchyňka na koleji, kterou nikdo neuklízí.]

#note[Rozpor ve slajdech][Slajd P8, s.~39 píše jméno „Garret Hardin“. Správně je Garrett Hardin. Oprava je ověřená webovým vyhledáváním.]

#q(15, [Vysvětlete pojem omezená racionalita.], [EK, s.~5–8, 16–17; P3, s.~7, 43 a 51; CV8; CV9])

Omezená racionalita (bounded rationality) znamená, že jedinec nemůže najít optimální rozhodnutí, protože ho omezuje (EK, s.~5):

+ nedostupnost informací,
+ nedostatek času na rozhodování,
+ nedostatky v kognitivních schopnostech.

Když nelze najít optimální rozhodnutí v původní úloze, jedinec použije svou racionalitu k řešení zjednodušeného zadání (EK, s.~5):

- používá heuristiky místo striktních pravidel,
- hledá vyhovující řešení, tedy maximalizuje spokojenost,
- v rozhodování hrají roli emoce.

Opakem jsou předpoklady klasické ekonomické analýzy. Agenti jsou racionální a dovedou udělat libovolně složitá logická odvození, všichni mají stejné informace a znají mechanismus vzniku ceny (EK, s.~16; otázka 16).

*Experiment* (EK, s.~6). Skupina respondentů si má myslet číslo od 1 do 4. Výsledky bývají vždy podobné: 50~% respondentů volí číslo 3, 30~% číslo 2 a čísla 1 a 4 volí shodně po 10~%. Respondenti mívají potřebu svou volbu zpětně zdůvodnit. Žádná studie ani teorie tento výsledek nevysvětluje. Je tu proto prostor pro modely a simulace chování lidí.

Omezená racionalita je jeden z důvodů, proč selhává teorie her. Ta dobře nefunguje, když jedinec čelí více agentům, nejistotě nebo omezeným informacím (EK, s.~8).

Omezená racionalita v agentových modelech:

- Výpočetní model trhu pracuje s heterogenními a omezeně racionálními agenty, kteří uvažují induktivně. Pozorují trh, učí se ze zkušeností a individuálně si tvoří hypotézy o dalším vývoji trhu. Podle nich stanovují svá očekávání a z nich se formuje poptávka. Rozhodování agenta popisují pravidla tvaru podmínka → odhad a úspěšnost pravidel se vyhodnocuje a pravidla se mění (EK, s.~17).
- Agent je podle přednášky P3 mimo jiné omezeně racionální (P3, s.~7). Možnost modelovat omezeně racionálního agenta je výhoda agentových modelů oproti rovnicovým (P3, s.~51).
- Hráči v El Farol jsou omezeně racionální, nemají dost informací a uvažují induktivně. Přesto vzniká samoorganizovaná kooperace (P3, s.~43; CV9).
- Omezení se v modelu zapisují například jako omezený dohled (vision v Sugarscape), omezená paměť (memory-size v El Farol), jen lokální informace (obchodník v modelu Hotelling's Law nezná strategie konkurentů, CV8) nebo práh spokojenosti (agent v modelu Segregation se přesune, jen když je nespokojený, a nehledá nejlepší místo).

#note[Nad rámec přednášky][Pojem zavedl Herbert A. Simon v článku A Behavioral Model of Rational Choice (1955). V roce 1978 získal Nobelovu cenu za ekonomii. Rozhodování, kdy člověk hledá řešení „dost dobré“ místo nejlepšího, nazval satisficing (ze slov satisfy a suffice). Příkladem je řidič, který nehledá nejlepší parkovací místo ve městě a zaparkuje na prvním místě, které je dost blízko cíle. Arthur publikoval problém El Farol v článku Inductive Reasoning and Bounded Rationality (1994).]

#q(16, [Popište nevýhody či nedostatky klasických ekonomických modelů.], [EK, s.~7–9, 16–17 a 19; P3, s.~6 a 42])

Klasické modely ekonomických systémů jsou jednoduché a rovnicové. Řešení se hledá analyticky a zpravidla je to rovnovážný bod neboli ekvilibrium (EK, s.~7). Modely vyhovují systémům s negativní zpětnou vazbou, ve kterých existuje právě jedno ekvilibrium. Negativní zpětná vazba udržuje rovnováhu, například mezi cenou a poptávkou. Pozitivní zpětná vazba vyvádí systém z rovnováhy, například u dluhů a úroků nebo u popularity a zájmu médií.

Klasické modely nepostačují, když (EK, s.~7):

- v systému dominuje pozitivní zpětná vazba,
- v systému existuje více rovnovážných bodů,
- zajímají nás i jiné než rovnovážné situace.

*Předpoklady klasické analýzy* teoretického modelu trhu (EK, s.~16):

#enum(numbering: "a)",
  [Agenti jsou homogenní. Všichni mají stejné informace o trhu a stejným způsobem je použijí.],
  [Agenti jsou racionální a dovedou udělat libovolně složitá logická odvození.],
  [Agenti znají mechanismus vzniku ceny.],
  [Každý agent ví, že všichni ostatní agenti vědí a), b) a c).],
)

Z rovnic lze pak odvodit očekávání agentů, nabídku, poptávku a cenu akcií. S ohledem na předpoklady je takový model vzdálený realitě (EK, s.~16). Výpočetní model s heterogenními, omezeně racionálními a induktivně uvažujícími agenty je realističtější a zachytí i spekulace, bubliny a krachy (EK, s.~17).

*Motivace pro alternativní metody* (EK, s.~8):

+ Klasické modely nezachytí heterogenní interagující agenty, jejich spolupráci, soupeření a sdílení zdrojů.
+ Nezachytí emergenci. Kolektivní chování populace jedinců vede k výsledkům, které nelze předpovídat z mikroekonomického pohledu.
+ Selhává teorie her. Empirické a experimentální výsledky nemusí odpovídat teoretickým výsledkům ani v jednoduchých situacích, například ve vězňově dilematu. Teorie her dobře nefunguje, když jedinec čelí více agentům, nejistotě nebo omezeným informacím (omezená racionalita, otázka 15).

*Klesající a rostoucí výnosy* (EK, s.~9). Přednáška se ptá, jak se změní výstup ekonomické aktivity, když se zvýší vstup, tedy jaké budou výnosy z rozsahu. Zákon klesajících výnosů ilustruje zemědělstvím, kde farmář musí postupně obhospodařovat vzdálenější a méně kvalitní půdu, a těžbou, která s růstem produkce přechází na horší naleziště s nákladnější těžbou. Zákon rostoucích výnosů ilustruje softwarem a farmacií, kde je nákladný výzkum a vývoj a další prodaný kus je levný, a službami, například telefony a sociálními sítěmi, kde má služba pro jednotlivce tím větší užitek, čím víc má uživatelů. Pólyova urna je podle přednášky model systému, který se řídí zákonem rostoucích výnosů, a zároveň model závislosti na cestě (EK, s.~10–11; otázky 17 a 18).

*Tradiční ekonomie* v porovnání s ekonomií komplexity (EK, s.~19, celá tabulka v otázce 19) pracuje s kolektivními modely a homogenními jedinci, kteří rozhodují složitými dedukcemi, nechybují, neučí se a neadaptují se. Předpokládá jen nepřímé interakce skrze mechanismy trhu. Mikro- a makroekonomie jsou v ní samostatné disciplíny. Neuvažuje změny ani růst systému, preference jsou dané předem a jedinec se chová sobecky. Vychází z fyziky 19. století, tedy z rovnováhy, stability a deterministických systémů.

Přednáška P3 srovnává matematické a výpočetní modely (P3, s.~6):

#table(columns: (auto, 1fr, 1fr),
  [], [*Matematické modely*], [*Výpočetní modely*],
  [předmět zájmu], [rovnováha], [dynamika],
  [přesnost výsledků], [vysoká], [nízká],
  [flexibilita modelů], [nízká], [vysoká],
  [počet částí], [1, 2, nekonečno], [středně velký],
  [struktura], [fixní], [proměnlivá],
  [heterogenita], [nízká], [vysoká],
  [centralizace], [vysoká], [nízká],
)

El Farol ukazuje aspekty ekonomických problémů, které klasický model nezachytí: neurčitost, kdy neexistuje racionální model pro deduktivní rozhodování všech hráčů, heterogenitu, vývoj v čase a samoorganizaci (P3, s.~42). Tyto nedostatky řeší ekonomie komplexity a agentové modely (otázka 19).

#q(17, [Vysvětlete pojem závislost na cestě a uveďte příklad situace, která tomuto konceptu odpovídá.], [EK, s.~9–14; ML Urban Suite – Path Dependence])

Závislost na cestě (path dependence) je závislost na trajektorii nebo na historii. Minulost formuje budoucnost. Současný stav systému závisí na sledu předchozích událostí a malé rozdíly nebo náhody na počátku mohou vést k odlišným dlouhodobým výsledkům (EK, s.~10). Přednáška ji označuje za „klíčový mechanismus vzniku emergentních struktur“. Jednoduchý model závislosti na cestě je Pólyova urna (otázka 18).

Pólyova urna je model systému, který se řídí zákonem rostoucích výnosů (EK, s.~11). U služeb, například telefonů a sociálních sítí, má služba pro jednotlivce tím větší užitek, čím víc má uživatelů (EK, s.~9).

*Příklady* (EK, s.~14). Ekonom W. Brian Arthur, autor modelu El Farol, používá princip Pólyovy urny k vysvětlení vzniku technologických standardů:

- Trh s videokazetami: VHS (JVC) a Betamax (Sony) byly téměř stejné, ale nekompatibilní výrobky. Náhoda rozhodla o tom, že trh ovládly kazety VHS.
- Klávesnice QWERTY a alternativní klávesnice, například Dvorak.
- Windows a OS/2.
- Dominantní sociální sítě.
- Platební systémy a platformy.

Závěr přednášky (EK, s.~14): u technologií se síťovým efektem, kdy hodnota pro uživatele roste s počtem dalších uživatelů, trh nemusí vybrat nejlepší řešení. Zvítězí řešení, které získá dostatečný náskok a potom těží z pozitivní zpětné vazby.

V Models Library je model Urban Suite – Path Dependence podle Arthurova článku o městských systémech. Firmy hledají místo, kde se usadí. Pravděpodobnost usazení závisí na kvalitě místa a na počtu firem, které tam už jsou. Poměr obou vlivů určuje posuvník `increasing-returns`. Když je vysoký, vítězné místo často nemá vysokou kvalitu. Když je nízký, vítězí téměř vždy kvalitní místo.

#note[Rozpor ve slajdech][Slajd EK, s.~14 uvádí u VHS výrobce „JVS“. Formát VHS vyvinula firma JVC. Oprava je ověřená webovým vyhledáváním.]

#note[Nad rámec přednášky][Stav, ze kterého se systém po vítězství jedné varianty těžko dostává, se anglicky nazývá lock-in. Arthur mechanismus popsal v článku Competing Technologies, Increasing Returns, and Lock-In by Historical Events (1989). Případ klávesnice QWERTY popsal Paul David (1985). Další příklady jsou rozchod kolejí, jízda vpravo nebo vlevo, umístění průmyslu, například v Silicon Valley, a vyšlapané cestičky v parku.]

#note[Neověřeno][Podle obecné znalosti Arthurova článku z roku 1989 mají procesy s rostoucími výnosy čtyři vlastnosti: nepředvídatelnost (z výchozích podmínek nelze určit výsledek), nepružnost (systém zvolený stav neopustí ani při změně podmínek), neergodičnost (drobné události v historii trvale ovlivní výsledek) a možnou neefektivnost (zvítězit může horší varianta). Článek sám se nepodařilo zkontrolovat.]

#q(18, [Vysvětlete pojem Pólyova urna.], [EK, s.~10–14])

Pólyova urna je jednoduchý model závislosti na cestě (EK, s.~10). G. Pólya navrhl model systému, který se řídí zákonem rostoucích výnosů (EK, s.~11):

+ V urně jsou černé a bílé kameny, které se postupně losují.
+ Vylosovaný kámen se vloží zpět a přidá se k němu další kámen téže barvy.
+ Sleduje se podíl černých kamenů v delším horizontu.

Pravděpodobnost vylosování černého kamene se rovná podílu černých kamenů v urně. Každé vylosování proto zvýší pravděpodobnost, že se tatáž barva vylosuje znovu. Jde o pozitivní zpětnou vazbu.

#table(columns: (auto, auto, auto, auto),
  [*Tah*], [*Vylosovaný kámen*], [*Obsah urny (černé : bílé)*], [*P(černý) v dalším tahu*],
  [start], [–], [1 : 1], [1/2],
  [1], [černý], [2 : 1], [2/3],
  [2], [černý], [3 : 1], [3/4],
  [3], [bílý], [3 : 2], [3/5],
)

Pravidla jsou jednoduchá a výsledky jsou překvapivé (EK, s.~11):

- Jakýkoli poměr má šanci „být zvolen“.
- Prvních několik tahů ustanoví poměr, kterého se systém potom drží.

*Simulace* (EK, s.~12–13). Simulace na webu success-equation.com začíná s 5 červenými a 5 černými kameny. Po 100 tazích skončily ukázané běhy například s poměrem červených a černých kamenů 50~:~60, 74~:~36 nebo 14~:~96. Graf na s.~13 ukazuje několik běhů, které začínají na 50~% černých kamenů. Po 100 tazích se každý běh drží jiného podílu, přibližně v rozmezí 10~% až 92~%. Podíl se nejvíc mění v prvních tazích a později už jeden kámen podíl téměř nezmění.

Ekonom W. Brian Arthur používá princip Pólyovy urny k vysvětlení vzniku technologických standardů, například vítězství VHS nad Betamaxem (EK, s.~14; otázka 17).

#note[Nad rámec přednášky][Model zavedli F. Eggenberger a George Pólya v roce 1923. Pro start s jedním kamenem každé barvy je limitní podíl rovnoměrně rozdělený mezi 0 a 1. U běžné urny, do které se kameny jen vracejí, zůstává pravděpodobnost stále 1/2 a podíl se ustálí na 1/2. Arthur a jeho spolupracovníci v 80. letech urnu zobecnili tak, že pravděpodobnost přidání barvy je nelineární funkcí jejího podílu. Podobný mechanismus má preferenční připojování v Barabási-Albertově modelu (P4), kde se nový uzel připojí k uzlu s pravděpodobností úměrnou jeho stupni.]

#q(19, [Vysvětlete pojmy ekonomie komplexity, umělá společnost, syntetická populace.], [EK, s.~4, 15–27; P3, s.~30 a 41–43; P7, s.~39–41; ML Artificial Anasazi])

#term[Ekonomie komplexity (complexity economics)][Nový obor, který aplikuje vědu o komplexitě na ekonomickou problematiku (EK, s.~18). Ekonomika je v něm otevřený, nelineární a dynamický systém, který se stále mění a nikdy není v rovnováze. Účastníci nemají dokonalé informace, nejsou racionální, přizpůsobují se a kumulují zkušenosti. Velký vliv mají organizace, instituce a kultura. Ekonomika je komplexní adaptivní systém (EK, s.~4). Přednáška porovnává ekonomii komplexity s tradiční ekonomií v tabulce (EK, s.~19).]

#table(columns: (auto, 1fr, 1fr),
  [], [*Ekonomie komplexity*], [*Tradiční ekonomie*],
  [agenti], [modelování jedinců; heterogenní jedinci; induktivní rozhodování; neúplné informace; možnost chybovat; možnost učit se a adaptovat], [kolektivní modely; homogenní jedinci; složité dedukce při rozhodování; nikdo nechybuje; nikdo se neučí a neadaptuje],
  [sítě], [explicitní modely dvoustranných interakcí mezi jednotlivci; sítě vztahů, které se v čase mění], [jen nepřímé interakce skrze mechanismy trhu],
  [emergence], [makrovzorce vyvstávají z chování na mikroúrovni], [mikro- a makroekonomie jsou samostatné disciplíny],
  [evoluce], [proces diferenciace a výběru vnáší do systému nové prvky a vzniká uspořádanost a komplexita], [neuvažují se změny ani růst systému],
  [preference], [formulace preferencí je ústřední otázkou; jedinci nemusí být sobečtí], [preference jsou dané předem; jedinec se chová sobecky],
  [spojitost s přírodními vědami], [biologie: struktury, vzorce, samoorganizace, životní cykly], [fyzika 19. století: rovnováha, stabilita, deterministické systémy],
)

Přednáška dále uvádí agentové výpočetní ekonomiky (Agent-based Computational Economics, ACE). Modelují a simulují ekonomiky jako vyvíjející se systémy složené z interagujících autonomních agentů a postupují zdola nahoru. Rozcestníkem oboru je webová stránka Leigh Tesfatsion (EK, s.~20). Příklady jsou výpočetní model trhu s induktivně uvažujícími agenty, který zachytí spekulace, bubliny a krachy (EK, s.~15 a 17), a problém El Farol (P3, s.~41–43).

#term[Umělá společnost (artificial society)][Modelování lokálních interakcí autonomních, heterogenních a omezeně racionálních agentů s cílem generovat zadané makroskopické chování (EK, s.~21). J.~Epstein to vyjádřil větou „Pokud to neumíme vypěstovat, neumíme to vysvětlit.“ Z tohoto přístupu vycházejí modely Sugarscape. Podle P3 je umělá společnost dvojice (E, A), kde E jsou pravidla chování prostředí a A jsou pravidla chování agentů (P3, s.~30). V Sugarscape agenti s různým dohledem a metabolismem hledají cukr na mřížce a emergují populační dynamika, migrace, rozdělení bohatství, konflikty a tvorba cen. Dalším příkladem je Artificial Anasazi (EK, s.~22–26; model M15).]

Přednáška upozorňuje, že Epsteinova věta je implikace (EK, s.~21). Když slovní vysvětlení nejde převést na generativní model, je vysvětlení nedostatečné. Když ale model chování systému reprodukuje, ještě to neznamená, že chování umíme vysvětlit. Dva modely s různými pravidly mohou generovat stejný výsledek.

#term[Syntetická populace][Umělá populace domácností, firem nebo jednotlivců, která se generuje statistickými metodami tak, aby byla realistická (EK, s.~27). Syntetická data jsou vstupem agentového modelu a nastavují realistickou populaci a prostředí při inicializaci simulace, když reálná mikrodata chybějí. Modely ekonomických a sociálních systémů předpokládají ke kalibraci detailní data, ale datasety ze sčítání obyvatel a další zdroje dat bývají kvůli GDPR nedostupné. Syntetická data mohou být také výstupem simulace. Agentový model pak funguje jako generátor dat pro scénáře „co když“ (what-if) a mluví se o generativních společenských vědách (EK, s.~27).]

Projekt Artificial Anasazi je jeden z prvních příkladů syntetické populace založené na empirických datech (EK, s.~22). Dalším příkladem je umělé město Peking s 19 miliony agentů a 8 miliony lokací. Získání dat a příprava syntetické populace byly u tohoto modelu hlavním problémem (P7, s.~41). Přednáška P3 popisuje prostředí modelů Sugarscape jako prostředí, ve kterém funguje syntetická populace (P3, s.~30).

= Jazykové modely v agentových simulacích (otázka 20)

#q(20, [Uveďte, jakým způsobem lze využít velké jazykové modely při tvorbě nebo používání agentových simulací.], [EK, s.~28–37; P6, s.~5])

Slajdy EK, s.~28–37 jsou přednáška Generativní umělá inteligence a agentové modely.

*LLM agent* je rámec pro řešení složitých úloh. Jeho hlavním prvkem je velký jazykový model (large language model, LLM) (EK, s.~29). LLM dává agentovi instrukce. Agent provádí akce v prostředí, dostává od prostředí zpětnou vazbu a popis situace předává zpět LLM.

*Komponenty LLM agenta* (EK, s.~30):

- LLM: výpočetní jádro agenta, velký jazykový model trénovaný na rozsáhlých datech.
- Prompt: pokyn, který dává LLM informace o cíli, chování a plánech. Výkon agenta závisí na kvalitě promptu. Obecný prompt vysvětluje roli a cíl agenta a nemění se. Specifický prompt se mění při každé změně úkolu.
- Paměť: krátkodobá paměť uchovává myšlenkový pochod agenta a dlouhodobá paměť obsahuje historii konverzace.
- Plánování: agent kombinuje dekompozici úkolu a otázky na menší části s reflexí, tedy s kritikou vygenerovaného plánu.
- Znalosti: jsou součástí LLM, nebo se extrahují z databází.
- Nástroje: spustitelné funkce, rozhraní API nebo jiné služby.

*Omezení tradičních agentových modelů*, tedy co v NetLogu postrádáme (EK, s.~31):

- Jednoduchá architektura nestačí k řešení složitých úloh. Pravidla nedovedou pokrýt složité situace a modely jsou pomalé, neefektivní a vyžadují předzpracování dat.
- Je obtížné vyvinout obecného agenta, který by fungoval v různých prostředích s různou dimenzí, složitostí, dynamikou a nejistotou. Agent funguje jen ve svém prostředí.
- Stávající metody nepodporují integrativní simulace. Všestranný model by měl současně zachycovat fungování za známých podmínek, vysvětlovat vzorce, předpovídat budoucí stavy a ověřovat hypotetické scénáře.

*Motivace* (EK, s.~32). LLM agent zvládá úkoly bez explicitního zadání instrukcí a může generovat nápady, cíle a řešení. Dokáže reagovat jako člověk a aktivně plánovat a rozvrhovat. Komunikuje s dalšími agenty i s uživateli. Umělá společnost vytvořená z LLM agentů může projevovat inteligenci hejna.

*Přínosy integrace LLM agentů v simulacích* (EK, s.~33):

+ hlubší vhled do chování na úrovni systému a realističtější chování agentů, kteří skutečně vnímají prostředí, zvládají složité rozhodování a projevují emoce,
+ možnost pracovat s heterogenními agenty,
+ odstranění subjektivity v návrhu modelu,
+ možnost kalibrovat model na reálných datech i při extrémně velkém počtu parametrů.

*Úkoly při tvorbě simulací s LLM agenty* (EK, s.~34):

- Konstrukce prostředí. Prostředí může být virtuální, například sociální systém nebo hra. Sandboxy se používají k testování principů. Příkladem je Smallville, kde LLM agenti plánují své dny, sdílejí novinky, navazují vztahy a koordinují skupinové aktivity. Prostředí může být i skutečné a zahrnovat reálný svět, například ekonomické aktivity v městském prostředí. LLM agenti v něm generují navigační, sociální, ekonomické a další typy lidského chování.
- Rozhraní agentů. Vstup a výstup prostředí tvoří texty, případně nástroje pro práci s jinými druhy dat. Agenti komunikují přímo, například textem, nebo nepřímo podle definovaných pravidel.

*LLM jako pomocník při programování modelu* (EK, s.~35–37). ChatLogo (2023) je webové inteligentní příkazové centrum pro NetLogo, které běží v prostředí Turtle Universe. Začínající programátor s ním může konverzovat v přirozeném jazyce v přívětivém rozhraní vedle hlavního okna. Ukázka na s.~37 ukazuje, že ChatLogo vypíše chybu v kódu a nabídne její opravu a vysvětlení. Autoři ho záměrně postavili na méně výkonném modelu gpt-3.5-turbo místo gpt-4, aby nebylo závislé na jediném poskytovateli LLM a fungovalo i s dalšími LLM (EK, s.~36).

#note[Nad rámec přednášky][LLM může pomáhat i v dalších fázích modelování (P6, s.~5): při návrhu modelu a sestavení popisu ODD, při generování a vysvětlování kódu, při hledání hodnot parametrů v literatuře a při shrnutí výstupů experimentů z BehaviorSpace. Prostředí Smallville pochází z článku Generative Agents (Park a kol., 2023), ve kterém 25 agentů s pamětí, reflexí a plánováním samo uspořádalo valentýnskou oslavu. Volání LLM pro každého agenta v každém kroku je pomalé a drahé. Výstupy LLM jsou nedeterministické, a proto se simulace špatně reprodukuje. Validace je obtížná a LLM přebírá předsudky z trénovacích dat. Proto se navrhují hybridní modely, ve kterých většinu chování řídí klasická pravidla a LLM rozhoduje jen ve vybraných situacích.]

= Modely z Models Library

Odpověď na otázku k modelu má tuto strukturu: účel modelu, princip a typ modelu, co reprezentují agenti, vstupy (posuvníky, přepínače, nabídky), výstupy (grafy, monitory, vizualizace) a příklad experimentu. Experiment má vždy nezávislou proměnnou, kterou se mění, a závislou proměnnou, která se měří, obvykle v BehaviorSpace s opakováním (CV3). Názvy vstupů jsou převzaté z modelů v NetLogu 7.0.4. Výchozí hodnoty jsou v závorce.

#model("M1", [Ants], [ML Sample Models/Biology/Ants; P1, s.~9–10 a 44–46; soubor Ants experiment-table.csv],
  [Ilustrovat stigmergii. Každý mravenec se řídí jednoduchými pravidly, ale kolonie jako celek hledá a sbírá potravu sofistikovaně.],
  [Agentový model. Agenti jsou mravenci, uprostřed je mraveniště a kolem jsou tři hromádky potravy v různé vzdálenosti. Mravenec hledá potravu náhodnou chůzí. Když ji najde, nese ji do mraveniště podle „pachu mraveniště“ a cestou klade feromon (v modelu „chemical“). Ostatní mravenci feromon cítí, čichají ve třech směrech a jdou za nejsilnější koncentrací. Čím víc mravenců nese potravu, tím silnější je stopa. Feromon se rozptyluje do okolí (difuze) a vypařuje se.],
  [`population` (125), `diffusion-rate` (50), `evaporation-rate` (10).],
  [Graf Food in each pile, který ukazuje množství potravy v každé hromádce v čase, a vizualizace stop. Kolonie typicky vybírá potravu postupně od nejbližší hromádky. Ke vzdálené potravě se stabilní stopa tvoří hůř, protože feromon stihne vyprchat. Vzdálená hromádka potřebuje větší „kritický počet“ mravenců.],
  [Jak souvisí doba potřebná na sesbírání potravy s počtem mravenců (P1, s.~44–45). V experimentu z přednášky (`evaporation-rate` 10, `diffusion-rate` 50, 10 opakování) trvalo sesbírání potravy průměrně 1440,2 kroku při 100 mravencích, 745,2 kroku při 200 mravencích a 571,1 kroku při 500 mravencích. Druhý experiment s 500 mravenci hledal nejrychlejší kombinaci vypařování a difuze (P1, s.~46). Nejrychlejší byla kombinace `evaporation-rate` 10 a `diffusion-rate` 10 (505,9 kroku) a nejpomalejší kombinace 50 a 50 (1030,7 kroku). Přednáška navrhuje i experiment se dvěma stejně vzdálenými zdroji A a B, který zjišťuje, s jakou pravděpodobností mravenci vysbírají rychleji zdroj A. Experiment uložený v souboru Ants experiment-table.csv měnil `diffusion-rate` a `evaporation-rate` od 0 do 80 po 10 při populaci 125, se 4 opakováními, a měřil počet kroků (ticks) do konce běhu. Nejméně kroků bylo při vypařování 10 (průměrně 955), nejvíc při vypařování 20 (průměrně 2590). S rostoucí difuzí počet kroků rostl.],
)

#model("M2", [BeeSmart Hive Finding], [ML Sample Models/Biology/BeeSmart Hive Finding; P8, s.~28–29],
  [Ukázat rojovou inteligenci včel při hledání nového úlu. Roj vybere nejlepší z několika možných míst samoorganizací a bez centrálního řízení. Model vychází z knihy Honeybee Democracy (Seeley, 2010). Přednáška ho uvádí u heuristik inspirovaných chováním včel, ze kterých vycházejí optimalizační techniky, například včelí algoritmus a optimalizace včelím rojem (P8, s.~28).],
  [Agentový model. Agenti jsou průzkumnice (scouts), tedy 100 včel uprostřed plochy. Ostatní včely roje model vynechává, protože jen následují průzkumnice na nové místo. Kolem roje jsou náhodně rozmístěná možná místa pro úl s různou kvalitou. Část průzkumnic vyletí a zkoumá okolí. Když průzkumnice najde místo, prohlédne ho, vrátí se k roji a propaguje ho tancem (waggle dance). Čím lepší místo, tím déle tančí a tím víc nečinných včel tanec sleduje a místo navštíví. Ty pak tančí také. Zájem o místo s každou další návštěvou klesá, a proto špatná místa postupně ztrácejí podporu. Když včely na jednom místě dosáhnou kvóra, vrátí se k roji a začnou vydávat zvukový signál (piping), který oznamuje rozhodnutí. Každá včela, která signál uslyší, ho začne vydávat také. Když signál vydávají všechny včely, roj odletí na vybrané místo a model se zastaví.],
  [`hive-number` (10), `initial-percentage` (12), `initial-explore-time` (200), `quorum` (33).],
  [Grafy committed (počet včel oddaných jednotlivým místům), on-site (počet včel na místech), watching vs. working (nečinné a pracující včely) a piping-scouts. Vizualizace tanců. Výsledkem je vybrané místo a doba do rozhodnutí.],
  [Vliv kvóra na dobu rozhodnutí a na to, jak často roj vybere nejkvalitnější místo. Měří se počet kroků do odletu a kvalita vybraného místa při mnoha opakováních pro různé hodnoty `quorum`. Podobně lze zkoumat vliv počtu míst nebo podílu počátečních průzkumnic.],
)

#model("M3", [Flocking], [ML Sample Models/Biology/Flocking; P1, s.~11–12; P3, s.~17–19],
  [Napodobit pohyb ptačího hejna nebo hejna ryb. Ukázat, že hejno vzniká bez vůdce z jednoduchých lokálních pravidel. Model vychází z modelu Boids (Craig Reynolds, 1987).],
  [Agentový model. Agenti jsou ptáci a každý se řídí třemi pravidly. Nasměrování (alignment): pták se natočí do průměrného směru sousedů. Oddálení (separation): pták se vyhne ptákovi, který je příliš blízko. Soudržnost (cohesion): pták směřuje k blízkým ptákům. Oddálení má přednost, dokud není dodržena minimální vzdálenost. Pravidla mění jen směr letu. V každém kroku se každý pták podle pravidel natočí a potom se posune o jedno pole dopředu. Všichni ptáci proto letí stejnou stálou rychlostí. Model používá náhodná čísla jen při počátečním rozmístění ptáků a pohyb hejna potom určují deterministická pravidla.],
  [`population` (300), `vision` (5), `minimum-separation` (1), `max-align-turn` (5), `max-cohere-turn` (3), `max-separate-turn` (1,5).],
  [Vizualizace pohybu: hejna se tvoří, dělí a spojují a po čase mají všichni ptáci přibližně stejný směr. Model nemá graf ani monitor. Měřit lze například průměrný počet sousedů v dohledu nebo počet hejn.],
  [Vliv dohledu `vision` na velikost a počet hejn. Nebo vypnutí jednoho pravidla nastavením jeho úhlu na 0 a zjištění, zda dvě pravidla stačí ke vzniku hejna.],
)

#model("M4", [Termites], [ML Sample Models/Biology/Termites; P8, s.~12 a 27],
  [Ukázat decentralizovanou strategii. Termiti shromáždí roztroušené třísky do hromady bez vůdce a bez předem určeného místa. Model odpovídá definici stigmergie z přednášky, protože podnětem pro další akci termita je hromádka třísek (otázka 10). Podle přednášky je model inspirovaný chováním hmyzu při sběru materiálu (P8, s.~27).],
  [Agentový model. Agenti jsou termiti, kteří chodí náhodně. Když termit narazí na třísku, zvedne ji a chodí dál. Když narazí na další třísku, najde poblíž volné místo a svou třísku položí. Hromady nejsou chráněné a termiti z nich třísky i berou. Nová hromada nemůže vzniknout od nuly, protože termit vždy pokládá třísku k jiné třísce. Počet hromad proto s časem klesá a nakonec jsou třísky v jedné hromadě.],
  [`number` (400 termitů), `density` (20~%, počáteční hustota třísek).],
  [Vizualizace: termiti jsou bílí, termiti s třískou oranžoví a třísky žluté. Model nemá graf. Doplnit lze počet hromad, jejich průměrnou velikost nebo počet termitů, kteří nesou třísku.],
  [Závislost počtu hromad po zvoleném počtu kroků na počtu termitů, například od 1 do 2000. Nebo zjištění, jak často ze dvou posledních hromad vyhraje ta větší.],
)

#model("M5", [Wolf Sheep Predation], [ML Sample Models/Biology/Wolf Sheep Predation; P3, s.~12; P8, s.~4 a 36–38; CV1; CV11],
  [Zkoumat stabilitu ekosystému predátor–kořist. Ekosystém je stabilní, když se populace udrží navzdory výkyvům, a nestabilní, když některý druh vymře.],
  [Agentový model ve 2D prostoru. Agenti jsou vlci a ovce, kteří se pohybují náhodně. Vlk sní ovci na svém poli a získá energii. Každý krok stojí vlka energii a bez energie zemře. Každé zvíře se v každém kroku rozmnoží s danou pravděpodobností a energii rozdělí s potomkem. Verze sheep-wolves má neomezenou trávu a je nestabilní. Ve verzi sheep-wolves-grass ovce ztrácejí energii pohybem a získávají ji spasením trávy, která dorůstá po pevné době. Tato verze je obvykle stabilní a blíží se oscilacím Lotka-Volterrových modelů. Křivka počtu predátorů se zpožděním kopíruje křivku počtu kořisti (P3, s.~12). Přednáška P8 to vysvětluje pozitivní a negativní zpětnovazební smyčkou mezi oběma populacemi (P8, s.~4, otázka 7).],
  [`model-version`, `initial-number-sheep` (100), `initial-number-wolves` (50), `sheep-gain-from-food` (4), `wolf-gain-from-food` (20), `sheep-reproduce` (4~%), `wolf-reproduce` (5~%), `grass-regrowth-time` (30), `show-energy?`. Starší verze z CV1 má místo nabídky `model-version` přepínač `grass?`.],
  [Graf populations (sheep, wolves, grass / 4) a monitory sheep, wolves a grass.],
  [Při jakých nastaveních ekosystém zůstane stabilní, například podíl běhů, ve kterých obě populace přežijí 1000 kroků, v závislosti na `grass-regrowth-time` (CV1).

  Druhý experiment porovnává kolísání populací s adaptivním chováním zvířat a bez něj (P8, s.~36–38; CV11). V upraveném modelu se vlci nasměrují k místu s nejvyšší hustotou ovcí a ovce k místu s nejnižší hustotou vlků. Přepínače `sheep-adaptive-behavior?` a `wolf-adaptive-behavior?` nabývají hodnot false a true. Každá kombinace běžela 10krát po 1000 kroků ve verzi sheep-wolves-grass. Měřila se amplituda (maximum minus minimum) a směrodatná odchylka velikosti obou populací. Průměry z přednášky:

  #table(columns: 6,
    [*ovce adaptivní*], [*vlci adaptivní*], [*amplituda ovcí*], [*amplituda vlků*], [*sm. odchylka ovcí*], [*sm. odchylka vlků*],
    [ne], [ne], [172,0], [93,1], [32,47], [18,18],
    [ne], [ano], [179,5], [71,9], [28,17], [13,57],
    [ano], [ne], [154,0], [56,6], [29,60], [10,49],
    [ano], [ano], [157,9], [57,1], [27,18], [9,76],
  )

  S adaptivním chováním obou druhů klesla amplituda populace vlků z 93,1 na 57,1 a směrodatná odchylka populace vlků z 18,18 na 9,76.],
)

#model("M6", [Game of Life], [ML Sample Models/Computer Science/Cellular Automata/Life; P2, s.~14 a~23–28; CV3],
  [Ukázat, že jednoduchá lokální pravidla dvourozměrného buněčného automatu vytvářejí složité chování a emergentní struktury. Pravidla navrhl John Conway (1970).],
  [Buněčný automat. Buňka mřížky je živá, nebo mrtvá a má 8 sousedů. Všechny buňky se obnovují současně. Buňka s méně než 2 živými sousedy zemře. Buňka se 2 živými sousedy stav nezmění. Buňka se 3 živými sousedy ožije. Buňka s více než 3 živými sousedy zemře. Vznikají stabilní útvary, oscilátory (blinker), kluzáky, které se každé 4 kroky posunou po diagonále, a kluzáková děla. Automat patří do Wolframovy třídy 4.],
  [`initial-density` (35~%), nebo vlastní obrazec nakreslený myší tlačítkem draw-cells.],
  [Vizualizace a monitor current density (aktuální hustota živých buněk).],
  [Závislost výsledné hustoty živých buněk na počáteční hustotě (5 až 100~%) a na počtu iterací (10, 50 a 100) při stejném `random-seed` (CV3). Nebo hledání kritické hustoty, při které se pohyb zastaví.],
)

#model("M7", [Segregation], [ML Sample Models/Social Science/Segregation; P3, s.~24–29; P8, s.~6; CV11],
  [Ukázat, jak i mírná individuální preference mít kolem sebe sousedy stejné skupiny vede k výrazné segregaci celé populace. Model vychází z práce ekonoma Thomase Schellinga (Micromotives and Macrobehavior, 1978).],
  [Agentový model na mřížce. Agenti dvou barev jsou náhodně rozmístění a část polí je volná. Agent je nespokojený, když podíl sousedů jeho barvy je menší než `%-similar-wanted`. Nespokojený agent se přesune na volné pole v okolí. Přesun jednoho agenta může vyvolat kaskádu přesunů dalších (tipping). Simulace skončí, když jsou všichni spokojení.],
  [`density` (95~%, obsazenost mřížky), `%-similar-wanted` (30~%).],
  [Monitory % similar (průměrný podíl stejných sousedů), % unhappy, num-unhappy a počet agentů. Grafy Percent Similar a Number-unhappy. Při 30~% se model ustálí přibližně po 15 krocích a agenti mají v průměru zhruba 70~% stejných sousedů. Při 90~% se simulace nezastaví (P3, s.~27).],
  [Závislost výsledného % similar a počtu kroků do ustálení na `%-similar-wanted` a na `density`. Nebo agenti, kteří po delší frustraci sníží nároky, a porovnání dynamiky s původním modelem (CV11).],
)

#model("M8", [Virus], [ML Sample Models/Biology/Virus; P7, s.~17],
  [Simulovat přenos a přetrvávání viru v lidské populaci. Zkoumat, které faktory rozhodují o tom, zda virus v populaci přežije: hustota populace, obměna populace, imunita, infekčnost a doba nemoci.],
  [Agentový model. Agenti jsou lidé, kteří se náhodně pohybují. Na začátku je 150 lidí a z nich 10 nakažených. Zdraví náchylní jsou zelení, nemocní infekční červení a zdraví imunní šedí. Náchylný člověk se na stejném poli jako nemocný nakazí s pravděpodobností `infectiousness`. Po uplynutí doby `duration` se nemocný vyléčí a získá imunitu, nebo zemře. Imunita trvá 52 týdnů. Lidé umírají stářím v 50 letech. Dokud populace nedosáhne úživné kapacity 300, zdraví lidé mají potomka s pravděpodobností 1~% v každém kroku. Jeden krok je jeden týden.],
  [`number-people` (150), `infectiousness` (65~%), `chance-recover` (75~%), `duration` (20 týdnů).],
  [Graf Populations (sick, immune, healthy, total) a monitory s procentem nakažených, procentem imunních a počtem let. Typicky nejdřív nastane prudký nárůst nákazy. Virus, který zpočátku nakazí skoro všechny, často vymře, protože mu dojdou náchylní hostitelé.],
  [Podíl běhů, ve kterých virus vymizí do 10 let, v závislosti na `infectiousness` a `duration`. Nebo porovnání viru s vlastnostmi eboly (krátká doba, vysoká infekčnost, malá šance na uzdravení) a HIV (velmi dlouhá doba, nízká infekčnost).],
)

#model("M9", [Virus on a Network], [ML Sample Models/Networks/Virus on a Network; P4, s.~40; P7, s.~21; CV6],
  [Ukázat šíření viru sítí, například počítačového viru v počítačové síti. Je to síťový model SIR.],
  [Síťový model. Uzly jsou rozmístěné v rovině a propojují se s nejbližšími uzly, dokud síť nemá zvolený průměrný stupeň. Uzel je náchylný (modrý), nakažený (červený), nebo rezistentní (šedý). Nakažený uzel se v každém kroku pokusí nakazit všechny sousedy. Náchylný soused se nakazí s pravděpodobností `virus-spread-chance`. Nakažený uzel zjistí nákazu jen jednou za `virus-check-frequency` kroků. Potom se s pravděpodobností `recovery-chance` vyléčí a s pravděpodobností `gain-resistance-chance` se stane rezistentním. Hrany rezistentního uzlu ztmavnou, protože nákazu už nepřenášejí. Model se zastaví, když virus vymizí.],
  [`number-of-nodes` (150), `average-node-degree` (6), `initial-outbreak-size` (3), `virus-spread-chance` (2,5~%), `virus-check-frequency` (1), `recovery-chance` (5~%), `gain-resistance-chance` (5~%).],
  [Graf Network Status s počty náchylných, nakažených a rezistentních uzlů v čase. Na konci běhu poměr rezistentních a náchylných uzlů.],
  [Vliv průměrného stupně uzlu na podíl uzlů, které se nakazily. Nebo porovnání šíření v síti s orientovanými a neorientovanými hranami při stejných parametrech (CV6).],
)

#note[Rozdíl mezi slajdem a modelem][Slajd P7, s.~21 popisuje síťový SIR model, ve kterém infekční uzel může zemřít a je odstraněn i s hranami. V modelu Virus on a Network uzel zůstane a stane se rezistentním. Výsledek je stejný, protože přes rezistentní uzel se nákaza nešíří.]

#model("M10", [Vants], [ML Sample Models/Computer Science/Vants; P3, s.~20–23],
  [Ukázat, že jednoduchá deterministická pravidla mohou vytvořit složitě vypadající chování a že časová reverzibilita je slučitelná s komplexitou. Virtuálního mravence (vant) navrhl Christopher Langton (1986).],
  [Agentový model na mřížce, která je na začátku celá bílá a má propojené okraje. Vant je natočený na sever, jih, východ nebo západ. V každém kroku se posune o jedno pole. Bílé pole přebarví na černé a otočí se vpravo o 90°. Černé pole přebarví na bílé a otočí se vlevo o 90°. Pravidla jsou časově reverzibilní, protože ke každému stavu existuje právě jeden předchozí stav.],
  [`num-vants` (1). Tlačítka forward (pohyb vpřed) a reverse (pohyb zpět v čase).],
  [Vizualizace vzoru. Vant nejdřív asi 200 až 300 kroků tvoří jednoduché symetrické vzory. Potom asi 10 000 kroků vzniká nepravidelný pseudonáhodný vzor. Nakonec vant začne stavět „dálnici“, vzor, který se opakuje po 104 krocích donekonečna (P3, s.~22).],
  [Počet kroků do začátku stavby dálnice v závislosti na počtu vantů. Nebo ověření reverzibility: po $N$ krocích vpřed a $N$ krocích zpět se mřížka vrátí do výchozího stavu.],
)

#model("M11", [El Farol], [ML IABM Textbook/chapter 3/El Farol Extensions/El Farol; P3, s.~41–49; P8, s.~6; EK, s.~14; CV9],
  [Ukázat ekonomický systém omezeně racionálních agentů, kteří uvažují induktivně. Ukázat, že samoorganizovaná kooperace je možná i bez úplných informací. Problém navrhl W. Brian Arthur (1994).],
  [Agentový model. 100 hráčů se každý týden současně rozhoduje, zda půjdou do baru. Bar je přeplněný, když přijde víc lidí než `overcrowding-threshold`. Každý hráč má několik strategií. Strategie je seznam vah z intervalu od −1 do 1 a predikce je vážený součet minulých návštěvností plus konstanta krát 100. Hráč používá strategii, která by v minulých týdnech měla nejmenší chybu. Když strategie předpoví, že návštěvnost bude menší než kapacita, hráč jde do baru.],
  [`memory-size` (5, kolik týdnů hráč pamatuje), `number-strategies` (10, kolik strategií má každý hráč), `overcrowding-threshold` (60).],
  [Graf Bar Attendance s návštěvností a kapacitou v čase. Domovy jsou zelené a bar modrý. Návštěvnost kolísá a její průměr se blíží kapacitě baru.],
  [Vliv `memory-size` a `number-strategies` na variabilitu návštěvnosti. Doplnit lze monitory průměrné návštěvnosti, podílu týdnů s přeplněným barem a odměny hráčů za správná rozhodnutí (CV9).],
)

#note[Umístění modelu][CV9 uvádí cestu Models Library – Social Science – El Farol. V instalaci NetLoga 7.0.4 ve složce Škola je model jen ve složce IABM Textbook, chapter 3. Posuvníky odpovídají zadání CV9.]

#model("M12", [Prisoner's Dilemma Two Person Iterated], [ML Sample Models/Social Science/Prisoner's Dilemma; P5, s.~16; CV7],
  [Zkoumat opakované vězňovo dilema dvou hráčů a úspěšnost různých strategií proti sobě.],
  [Hra dvou hráčů, uživatele a počítače. V každém kole oba současně zvolí spolupráci (C), nebo zradu (D). Výplaty: oba C 3 body, oba D 1 bod, zrádce proti spolupracujícímu 5 bodů a spolupracující 0 bodů. Model předpokládá, že první kolo už proběhlo jako vzájemná spolupráce. Strategie: act-randomly, cooperate, defect, tit-for-tat (začít spoluprací a opakovat poslední tah soupeře), tit-for-two-tats (zradit až po dvou zradách soupeře za sebou), unforgiving (po první zradě soupeře trvale zrazovat) a custom-strategy.],
  [`human-strategy`, `computer-strategy`, `select-computer-strategy?`, `display-history?`. Tlačítka Play Once a Play Repeatedly.],
  [Monitory human score a computer score a graf Average Score s průměrným skóre na kolo (nejvýš 5).],
  [Porovnání všech dvojic strategií v BehaviorSpace podle průměrného skóre po 100 kolech (CV7).],
)

#model("M13", [Prisoner's Dilemma N-Person Iterated], [ML Sample Models/Social Science/Prisoner's Dilemma; P5, s.~17],
  [Zkoumat, jak si strategie opakovaného vězňova dilematu vedou v populaci mnoha hráčů. Žádná strategie není nejlepší proti všem ostatním, a úspěch proto závisí na složení populace.],
  [Agentový model. Hráči se náhodně pohybují a s hráčem, kterého potkají, zahrají kolo vězňova dilematu se stejnými výplatami jako M12. Každý hráč si pamatuje poslední interakci s každým jiným hráčem. Strategie: random, cooperate, defect, tit-for-tat, unforgiving a unknown, kterou si uživatel naprogramuje sám (výchozí je tit-for-tat).],
  [`n-random`, `n-cooperate`, `n-defect`, `n-tit-for-tat`, `n-unforgiving`, `n-unknown` (každý 10), tedy počty hráčů s jednotlivými strategiemi.],
  [Graf Average Payoff s průměrnou výplatou každé strategie v čase.],
  [Která strategie má nejvyšší průměrnou výplatu po 1000 krocích v závislosti na složení populace. Například populace s mnoha hráči cooperate a defect proti populaci s mnoha hráči tit-for-tat a defect.],
)

#model("M14", [Prisoner's Dilemma Basic Evolutionary], [ML Sample Models/Social Science/Prisoner's Dilemma; P5, s.~18–20; P8, s.~6; CV7],
  [Zkoumat vývoj kooperace v prostorově strukturované populaci, kde hráči přebírají strategii úspěšných sousedů.],
  [Pole mřížky jsou hráči. Každé pole kooperuje, nebo zrazuje, a hraje se svými 8 sousedy. Kooperující hráč získá tolik bodů, kolik má kooperujících sousedů. Zrádce získá `defection-award` krát počet kooperujících sousedů. V dalším kole pole převezme strategii souseda s nejvyšším skóre. Barvy: modrá kooperuje v minulém i tomto kole, červená zrazuje v obou kolech, zelená přešla od kooperace ke zradě a žlutá od zrady ke kooperaci.],
  [`initial-cooperation` (66,6~%, počáteční podíl kooperujících), `defection-award` (1,59).],
  [Barevná mřížka a graf Cooperation/Defection Frequency s počty polí každé barvy.],
  [Podíl kooperujících hráčů v závislosti na `defection-award`. Ve cvičném modelu se stejnou výplatní maticí (PD-X-1-0-0, CV7) přetrvala kooperace při $X < 1$. Při $1 < X < 1","8$ kooperovalo 70 až 95~% hráčů, při $1","8 < X < 2$ asi 30~% a při $X > 2$ převládla zrada (P5, s.~20). Další experiment: jeden zrádce mezi samými kooperujícími (CV7).],
)

#note[Rozdíl mezi modely][Ve cvičném modelu PD-X-1-0-0 hraje hráč i sám se sebou a může si ponechat svou strategii (CV7). V modelu z Models Library hráč hraje jen se sousedy a vždy převezme strategii nejlepšího souseda. Prahové hodnoty $X$ se proto mohou lišit.]

#model("M15", [Artificial Anasazi], [ML Sample Models/Social Science/Unverified/Artificial Anasazi; EK, s.~22–26],
  [Ověřit hypotézu, zda obyvatelé opustili údolí Long House Valley v Arizoně kvůli změně prostředí (EK, s.~22). Údolí o rozloze 100 km² bylo osídlené v letech 800–1300 n. l. a potom ho obyvatelé kultury Anasazi opustili. Kdyby se hypotéza nepotvrdila, byl důvod jiný, například válka nebo epidemie. Model simuluje populační dynamiku v letech 800–1400. Podle přednášky po roce 1300 populace klesá, ale nevymizí, a změny prostředí proto nebyly jedinou příčinou (EK, s.~23). Info záložka uvádí, že samotná proměnlivost prostředí nevysvětlí kolaps populace kolem roku 1350. Je to replikace modelu, jehož autory jsou Dean, Gumerman, Epstein, Axtell a další. Do NetLoga ho převedl Marco Janssen.],
  [Agentový model, umělá společnost kalibrovaná na archeologická data: nálezy sídlišť, odhady počtu obyvatel, klimatická data, výnosy kukuřice a mapy půdy a vodních zdrojů (EK, s.~22). Je to jeden z prvních příkladů syntetické populace založené na empirických datech (otázka 19). Prostředí je 2D mřížka, jejíž atributy, například úrodnost a dostupnost vody, odpovídají reálným datům a mění se v čase. Buňka má 100 × 100 m a patří do jedné ze zón údolí. Úrodnost zón se mění podle historického indexu sucha (Palmer Drought Severity Index). Agent je domácnost o 5 osobách, která pěstuje a spotřebovává kukuřici. Produkce závisí na úrodnosti a spotřeba domácnosti je pevná (EK, s.~23). Na začátku je 14 domácností. Každý rok proběhnou tyto kroky (EK, s.~24):
  + Spočítá se sklizeň každé domácnosti.
  + Domácnost, které sklizeň a zásoba z minulého roku nepokryjí spotřebu nebo která je příliš stará, zanikne.
  + Domácnost odhadne sklizeň na příští rok podle stavu zásob a aktuální sklizně.
  + Domácnost, které hrozí neúspěch, najde nové pole a místo k bydlení poblíž vody.
  + Domácnost, jejíž věk překročí mez, s danou pravděpodobností založí novou domácnost. Děti založí novou rodinu, která získá podíl zásob.
  + Vodní zdroje se aktualizují ze vstupních souborů.
  + Věk domácností se zvýší o rok.],
  [`harvest-adjustment` (0,54, podíl sklizně, který zůstane po odečtení ztrát), `harvest-variance` (0,4, variabilita výnosů), `death-age` (38, maximální věk domácnosti), `fertility-ends-age` (34, věk, do kterého se může oddělit nová domácnost), `fertility` (0,155, roční pravděpodobnost oddělení nové domácnosti). Nabídka `map-view` a přepínač `historic-view?`, který zobrazí sídla podle historických dat (EK, s.~25).],
  [Graf Population, který srovnává simulovaný počet domácností s historickými daty. Mapy podle nabídky `map-view`: ZONES (typ krajiny), WATER SOURCES (zdroje vody, podle kterých domácnosti volí místo sídla), YIELD (vyšší výnos je světlejší) a OCCUPANCY (červená sídla a žlutá pole) (EK, s.~25).],
  [Kalibrace: hledání hodnot `harvest-adjustment` a `fertility`, při kterých simulovaná populace nejlépe odpovídá historickým datům, například podle nejmenšího součtu čtverců odchylek. Nebo vliv `harvest-variance` na velikost populace kolem roku 1350.],
)

#note[Rozdíl mezi slajdem a modelem][Slajd EK, s.~25 uvádí výchozí hodnotu harvest-adjustment 60~%. Posuvník v modelu i na snímku na s.~26 má hodnotu 0,54. Hodnota 60~% pochází z Info záložky, která píše „around 60%“. Slajd EK, s.~22 uvádí článek Janssen (2006), Understanding Artificial Anasazi, JASSS 12(4) 13. Info záložka uvádí u stejného článku rok 2009.]

= Literatura k poznámkám nad rámec přednášky

Na tyto práce odkazují poznámky a popisy modelů. Bibliografické údaje pocházejí z webového vyhledávání ve shrnutích zdrojů a z Info záložek modelů. Původní texty otevřené nebyly.

#set par(justify: false, hanging-indent: 1.2em)
#set text(size: 9.5pt)

Arthur, W. B. (1989). Competing Technologies, Increasing Returns, and Lock-In by Historical Events. The Economic Journal 99(394), 116–131.

Arthur, W. B. (1994). Inductive Reasoning and Bounded Rationality. The American Economic Review 84(2), 406–411.

Colorni, A., Dorigo, M., Maniezzo, V. (1992). Popis algoritmu Ant System ve sborníku konference ECAL 1991.

Deneubourg, J.-L., Aron, S., Goss, S., Pasteels, J. M. (1990). The Self-Organizing Exploratory Pattern of the Argentine Ant. Journal of Insect Behavior 3(2), 159–168.

Dorigo, M., Gambardella, L. M. (1997). Ant Colony System.

Eggenberger, F., Pólya, G. (1923). Über die Statistik verketteter Vorgänge. Zeitschrift für Angewandte Mathematik und Mechanik 3, 279–289.

Goss, S., Aron, S., Deneubourg, J.-L., Pasteels, J. M. (1989). Self-organized Shortcuts in the Argentine Ant. Naturwissenschaften 76, 579–581.

Janssen, M. A. (2009). Understanding Artificial Anasazi. Journal of Artificial Societies and Social Simulation 12(4) 13.

Park, J. S. a kol. (2023). Generative Agents: Interactive Simulacra of Human Behavior. UIST 2023. arXiv:2304.03442.

Seeley, T. D. (2010). Honeybee Democracy. Princeton University Press.

Simon, H. A. (1955). A Behavioral Model of Rational Choice.
