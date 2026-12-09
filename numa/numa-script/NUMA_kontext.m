% NUMA_KONTEXT: kontext pro MATLAB Copilot k souboru NUMA_Script.m
% Celý obsah tohoto souboru vložte do okna Copilota a pod něj zadání příkladu nebo chybu.
% Soubor obsahuje jen komentáře, takže jeho spuštění nic neudělá.
%
% ÚKOL PRO COPILOTA
%   1) Při zadání příkladu napiš proměnné pro skript NUMA_Script.m. Příklad sám neřeš,
%      nepiš vlastní výpočet a nepočítej čísla. Výpočet, postup i kontrolu udělá skript.
%      Používej jen jména proměnných z tabulek níže. Blok začni řádkem clear; a ukonči
%      řádkem NUMA_Script. Odpověz jen kódem MATLABu.
%   2) Při chybě, hlášce POZOR nebo neočekávaném výstupu stručně uveď příčinu a dej
%      opravený blok vstupu (nebo cílenou opravu v NUMA_Script.m, když o ni uživatel
%      výslovně požádá).
%
% PRAVIDLA ZÁPISU
%   NUMA_Script.m musí ležet v aktuální složce MATLABu nebo na MATLAB path.
%   Funkce piš jako @(x) s operátory * / ^ bez teček: f = @(x) x^3 - sin(x);
%   Přirozený logaritmus je log(x) místo ln(x), dekadický log10(x).
%   Tangens je tan(x) místo tg(x), kotangens cot(x), arcsin asin(x), arctg atan(x),
%   absolutní hodnota abs(x), odmocnina sqrt(x). Konstanta e je exp(1) a číslo pí je pi.
%   Desetinná čísla piš vždy s tečkou (2.5). Zápis a = 0,5; v MATLABu nevyhodí chybu a
%   uloží do a nulu.
%   Rovnici přepiš na tvar f(x) = 0 jako levá strana - pravá strana. Nikdy nepiš ==.
%   Pomocnou konstantu pro funkci f zapiš nad řádek s f a nepoužívej vyhrazená jména
%   vstupu (hlavně g, n, a, b, df, d2f, d4f, dg).
%   „S přesností na p desetinných míst“ znamená tol = 0.5*10^(-p).
%   „S přesností eps = 10^-6“ znamená tol = 1e-6.
%   Vektory piš v hranatých závorkách: x_uzly = [-1 0 2 3];
%
% JAK SKRIPT POZNÁ ÚLOHU
%   x_uzly nebo y_uzly znamenají interpolaci. Se stupen nebo baze znamenají metodu
%   nejmenších čtverců.
%   f s metodou integrálu znamená integrál. Bez metoda pozná skript integrál podle n nebo
%   d4f, když není zadána žádná proměnná rovnice (df, g, dg, x0, hledat_interval).
%   Integrál piš vždy s metoda (u obdelnik, lichobeznik a simpson také s n).
%   Každé jiné zadání s f je nelineární rovnice. Úlohu lze určit ručně řádkem uloha = 1 až 4.
%
% ÚLOHA 1: INTEGRÁL
%   f, a, b     integrovaná funkce, dolní a horní mez (musí platit a < b)
%   metoda      'obdelnik' (výchozí, složené obdélníkové pravidlo se středy), 'lichobeznik',
%               'simpson', 'zdvojovani' (lichoběžník se zdvojnásobováním počtu kroků),
%               'zdvojovani_obdelnik' (obdélník se zdvojnásobováním) nebo 'romberg'
%   n           počet podintervalů (výchozí 10). U 'simpson' musí být sudé. Metody
%               'zdvojovani', 'zdvojovani_obdelnik' a 'romberg' n nepoužívají a počítají do tol.
%   tol         přesnost pro odhad potřebného n nebo pro zdvojnásobování a Romberga (1e-6)
%   d2f, d4f    druhá a čtvrtá derivace f. Potřeba jen bez Symbolic Math Toolboxu.
%
% ÚLOHA 2: INTERPOLACE
%   x_uzly, y_uzly  uzly (bez opakování) a hodnoty. Místo y_uzly lze zadat funkci f.
%   x_cil           nepovinný bod pro výpočet hodnoty. Musí být jedno číslo. Pro další bod
%                   spusť skript znovu. Bez x_cil vypíše jen polynom nebo splajn.
%   metoda          'auto' (výchozí), 'vandermonde', 'lagrange', 'newton', 'splajn'
%                   (přirozený kubický splajn) nebo 'linearni'
%   pribude_uzel    true, když zadání později přidá uzel (výchozí false)
%
% ÚLOHA 3: NELINEÁRNÍ ROVNICE f(x) = 0
%   f, a, b     levá strana - pravá strana a interval <a, b> s jedním kořenem (a < b;
%               mimo 'iterace' musí platit f(a)*f(b) < 0)
%   tol         přesnost (výchozí 1e-6)
%   metoda      'auto' (výchozí), 'puleni', 'newton', 'iterace' (prostá iterace) nebo 'regula'
%   x0          počáteční aproximace. Bez ní ji skript zvolí sám.
%   g, dg       tvar x = g(x) a derivace g pro prostou iteraci. Bez nich skript g sestrojí,
%               když f' na intervalu nemění znaménko.
%   df, d2f     první a druhá derivace f. Potřeba jen bez Symbolic Math Toolboxu.
%   hledat_interval = true   když zadání interval nedává (výchozí false). Skript vypíše
%               tabulku znamének f od hledat_od (-3) do hledat_do (3) s krokem
%               hledat_krok (0.5), nakreslí graf a skončí. Interval pak zapiš do a a b
%               a řádek hledat_interval smaž.
%
% ÚLOHA 4: METODA NEJMENŠÍCH ČTVERCŮ
%   x_uzly, y_uzly  naměřené body. Hodnoty x_uzly se smí opakovat.
%   stupen          stupeň polynomu (celé číslo >= 0): 1 přímka, 2 parabola
%   baze            funkce modelu místo stupen, např. baze = {@(x) 1, @(x) exp(x)};
%                   Zadej buď stupen, nebo baze, nikdy obojí najednou.
%   x_cil           nepovinný bod pro výpočet hodnoty. Musí být jedno číslo.
%   POZOR: Skript čísluje koeficienty od 1: y = a_1 + a_2*x. Zadání y = a1*x + a0 má tedy
%   a0 = a_1 a a1 = a_2.
%
% SPOLEČNÉ NASTAVENÍ
%   mist = 6;            počet desetinných míst ve výpisu (výchozí 6, nejvýš 15)
%   graf = false;        bez grafu (výchozí true)
%   radku = 6;           nejvýš tolik řádků tabulky (výchozí Inf, jen úloha 1 a 3)
%   pouzit_syms = false; vypne Symbolic Math Toolbox (výchozí true)
%
% CO SKRIPT VYPÍŠE
%   VÝSLEDKY   odpovědi na zadání. Patří na papír.
%   POSTUP     očíslované kroky s dosazenými čísly. Patří na papír.
%   POZOR      řádek s problémem v datech a s radou, co udělat. Vždy si ho přečti.
%   KONTROLA   srovnání s funkcí MATLABu. Na papír nepatří.
%   SKRIPT DO WORKSHEETU   samostatný skript bez NUMA_Script.m pro vlastní soubor.
%   Čísla do odpovědi se opisují z výpisu skriptu, ne z odpovědi Copilota.
%
% LADĚNÍ CHYB A HLÁŠEK POZOR
%   Unrecognized function or variable 'NUMA_Script'
%     Přepni aktuální složku MATLABu do složky s NUMA_Script.m (nebo ji přidej na path).
%   Chyba u příkazu sym nebo chybí Symbolic Math Toolbox
%     Přidej pouzit_syms = false; a doplň d2f/d4f (úloha 1) nebo df/d2f (úloha 3), případně
%     zvol metodu bez derivací ('puleni', 'regula', 'zdvojovani', 'romberg').
%   Funkce v úloze 1 nemá v krajním bodě konečnou reálnou hodnotu
%     Použij 'obdelnik' nebo 'zdvojovani_obdelnik', které počítají jen ve středech.
%   Integrál se vyřešil jako rovnice nebo skript zvolil špatnou úlohu
%     U integrálu doplň metoda. Případně nastav uloha = 1 až 4 (u úlohy 4 smaž uloha = 2).
%   f(a) a f(b) nemají opačná znaménka, pól v intervalu nebo metoda nedokonverguje
%     Najdi menší interval pomocí hledat_interval = true (uprav hledat_od, hledat_do,
%     hledat_krok) nebo přepni metoda na 'puleni'.
%   Špatná podmíněnost (letopočty, velké uzly u Vandermonda, splajnu nebo nejmenších čtverců)
%     U interpolace zvol metoda = 'newton' nebo posuň uzly odečtením prvního uzlu x_uzly(1).
%   POZOR o zaokrouhlení (mist je menší než tol nebo zaokrouhluje vstup)
%     Zvyš mist (nejvýš na 15).
%   POZOR o nepoužité proměnné nebo kolize vyhrazeného jména (např. g = 9.81)
%     Oprav překlep v názvu proměnné nebo přejmenuj pomocnou konstantu.
%   x_cil musí být jedno číslo
%     Zadej jeden skalár a pro další bod spusť blok znovu s novým x_cil.
%   Podezřelý výsledek bez chyby u desetinného čísla
%     Zkontroluj desetinnou čárku: zápis a = 0,5; uloží do a nulu.
%
% ORIENTACE V NUMA_Script.m (JEN PŘI LADĚNÍ SAMOTNÉHO SKRIPTU)
%   Vstup a rozřazení: vezmi_vstup, jmena_uloh, ohlas_preklepy, zkontroluj_vstup, vyres_numa.
%   Řešiče úloh: vyres_integral, vyres_interpolace, vyres_rovnice, vyres_mnc.
%   Pomocné výpočty a výpis: gauss_s_postupem, cislo, platne, pozor_zadani, skript_*.
%   vezmi_vstup čte proměnné ze seznamu jmena_uloh z pracovního prostoru volajícího a před
%   výpočtem je smaže. Proměnné V, W a P sbírají bloky VÝSLEDKY, POZOR a POSTUP.
%   Záměrné chování (neopravuj jako chybu): kořen rovnice se vypíše na víc míst než mist,
%   když to vyžaduje tol; auto vybere prostou iteraci jen při max |g'| <= 0.5 (pokud je
%   g' někde kladné); počty kroků počítají každou vypočtenou aproximaci.
%   Po úpravě NUMA_Script.m ověř příklady ve složce priklady/ a zkopíruj stejný soubor
%   i do priklady/NUMA_Script.m.
%
% VZOROVÉ ZADÁNÍ A ODPOVĚĎ
%
% Zadání: I = integrál od 0 do 1 z exp(-x^2). Složené obdélníkové pravidlo, n = 10,
% odhad chyby s M2, n pro přesnost 1e-6.
% clear;
% f = @(x) exp(-x^2);
% a = 0;
% b = 1;
% metoda = 'obdelnik';
% n = 10;
% tol = 1e-6;
% NUMA_Script
%
% Zadání: uzly x = -1, 0, 2, 3, hodnoty y = 3, 1, 2,5, 5. Vandermondova matice, p(1,5).
% clear;
% x_uzly = [-1 0 2 3];
% y_uzly = [3 1 2.5 5];
% x_cil = 1.5;
% metoda = 'vandermonde';
% NUMA_Script
%
% Zadání: větší kladný kořen rovnice 5x - 8 ln x - 8 = 0 Newtonovou metodou, eps = 10^-6.
% Nejdřív hledání intervalu:
% clear;
% f = @(x) 5*x - 8*log(x) - 8;
% hledat_interval = true;
% hledat_od = 0.5;
% hledat_do = 5;
% NUMA_Script
% Potom výpočet na nalezeném intervalu:
% clear;
% f = @(x) 5*x - 8*log(x) - 8;
% a = 3;
% b = 4;
% tol = 1e-6;
% metoda = 'newton';
% NUMA_Script
%
% Zadání: body x = 0, 1, 2, 3, 4, y = 2,1, 3,0, 3,8, 5,1, 6,2. Přímka metodou nejmenších
% čtverců, hodnota v bodě 2,5.
% clear;
% x_uzly = [0 1 2 3 4];
% y_uzly = [2.1 3.0 3.8 5.1 6.2];
% stupen = 1;
% x_cil = 2.5;
% NUMA_Script
