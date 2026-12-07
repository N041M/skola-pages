%% ========================================================================
%  NUMA_Script: ŘEŠIČ PRO 2. ZÁPOČTOVÝ TEST Z NUMA
%  ÚLOHA 1: Výpočet integrálu
%  ÚLOHA 2: Interpolace
%  ÚLOHA 3: Nelineární rovnice
%  ÚLOHA 4: Metoda nejmenších čtverců
% =========================================================================
% Jak se skriptem pracovat:
%   1. Ve svém souboru (např. untitled.m) ve stejné složce zapište proměnné zadání
%      a na konec bloku napište řádek: NUMA_Script
%   2. Spusťte sekci (Run Section) nebo celý soubor (Run).
%   3. Skript sám pozná typ úlohy, doplní výchozí hodnoty a po spuštění po sobě
%      uklidí vstupní proměnné, takže se jednotlivé příklady neovlivní.
% Jak skript pozná úlohu:
%   Proměnná x_uzly nebo y_uzly znamená interpolaci. Když je vedle nich stupen nebo baze,
%   znamenají metodu nejmenších čtverců.
%   Funkce f s metodou 'obdelnik', 'lichobeznik', 'simpson', 'zdvojovani',
%   'zdvojovani_obdelnik' nebo 'romberg' znamená integrál. Bez řádku metoda pozná skript integrál podle n nebo d4f, když
%   nezadáte nic, co patří jen rovnici (df, g, dg, x0, hledat_interval).
%   Každé jiné zadání s funkcí f je nelineární rovnice.
% POZOR: Integrál zadaný jen jako f, a, b a tol vyřeší skript jako rovnici. Napište k němu
% řádek metoda nebo n. Úlohu můžete určit i sami řádkem uloha = 1, 2, 3 nebo 4.
%
% Proměnné zadání. Hodnota v závorce je výchozí a platí, když řádek nenapíšete.
% Funkce pište s operátory * / ^ bez teček.
%   Integrál
%     f, a, b          integrovaná funkce, dolní mez a horní mez
%     metoda           'obdelnik', 'lichobeznik', 'simpson', 'zdvojovani',
%                      'zdvojovani_obdelnik' nebo 'romberg' ('obdelnik'). Metoda
%                      'zdvojovani' zdvojnásobuje počet kroků lichoběžníkové metody a
%                      'zdvojovani_obdelnik' obdélníkové metody.
%     n                počet podintervalů (10). Metody se zdvojnásobováním a metoda
%                      'romberg' ho nepoužívají a počítají, dokud nedosáhnou přesnosti tol.
%     tol              požadovaná přesnost (1e-6)
%     d2f, d4f         druhá a čtvrtá derivace f pro počítač bez Symbolic Math Toolboxu.
%                      Obdélníková a lichoběžníková metoda potřebují d2f, Simpsonova
%                      metoda d4f.
%   Interpolace
%     x_uzly, y_uzly   uzly a funkční hodnoty v uzlech. Místo y_uzly stačí funkce f a
%                      skript hodnoty v uzlech spočítá sám.
%     x_cil            bod, ve kterém zadání chce hodnotu. Bez něj skript vypíše jen
%                      polynom nebo splajn.
%     metoda           'auto', 'vandermonde', 'lagrange', 'newton', 'splajn' nebo
%                      'linearni' ('auto'). S 'auto' skript metodu vybere sám a ve
%                      výsledcích vypíše důvod.
%     pribude_uzel     true, když zadání k tabulce později přidá další uzel (false)
%   Nelineární rovnice
%     f, a, b          levá strana rovnice f(x) = 0 a krajní body intervalu s kořenem
%     tol              požadovaná přesnost (1e-6). Zadání „s přesností na p desetinných
%                      míst“ znamená ve cvičení tol = 0.5*10^(-p).
%     metoda           'auto', 'puleni', 'newton', 'iterace' nebo 'regula' ('auto')
%     x0               počáteční aproximace Newtonovy metody a prosté iterace. Bez ní ji
%                      skript zvolí sám.
%     g, dg            rovnice upravená na tvar x = g(x) a derivace g. Bez g skript
%                      sestrojí g(x) = x - λ*f(x), když f' na intervalu nemění znaménko.
%     df, d2f          první a druhá derivace f pro počítač bez Symbolic Math Toolboxu
%     hledat_interval  true, když interval s kořenem neznáte (false). Skript vypíše
%                      tabulku hodnot f(x) od hledat_od (-3) do hledat_do (3) s krokem
%                      hledat_krok (0.5) a intervaly, ve kterých f mění znaménko,
%                      nakreslí graf a skončí.
%   Metoda nejmenších čtverců
%     x_uzly, y_uzly   body x_1, ..., x_n a naměřené hodnoty y_1, ..., y_n. Bod x se smí
%                      opakovat.
%     stupen           stupeň polynomu y = a_1 + a_2*x + ... + a_m*x^(m-1): 1 je přímka,
%                      2 parabola
%     baze             místo stupen funkce modelu y = a_1*f_1(x) + ... + a_m*f_m(x),
%                      například baze = {@(x) 1, @(x) exp(x)}
%     x_cil            bod, ve kterém zadání chce hodnotu proložené funkce
%   Všechny úlohy
%     mist             počet desetinných míst ve výpisu (6). Kořen rovnice vypíše skript
%                      s více místy, když by ho zaokrouhlení na mist míst posunulo od
%                      kořene o víc, než dovoluje tol.
%     pouzit_syms      false, když výpočet skončí chybou u příkazu sym (true)
%     radku            největší počet řádků tabulky bodů a tabulky kroků ve výpisu (Inf).
%                      Z delší tabulky skript vypíše první a poslední řádky.
%     graf             false, když skript nemá kreslit graf (true)
% Proměnnou, jejíž jméno se od nezadaného jména proměnné úlohy liší jen velikostí písmen
% nebo podtržítkem, například Tol nebo xuzly, skript nepoužije a ohlásí to řádkem POZOR.
% Soubory sablona_integral.m, sablona_interpolace.m, sablona_rovnice.m a sablona_mnc.m
% mají všechny proměnné své úlohy připravené k přepsání.
%
% Řádek výpisu, který začíná slovem POZOR, říká, co je s vašimi daty v nepořádku a co
% s tím dělat. Blok KONTROLA na konci výpisu na papír nepatří.
% Skript nevolá žádný další soubor.

vyres_numa(vezmi_vstup());


%% ========================================================================
%  ROZŘAZENÍ ÚLOHY
% =========================================================================
function S = vezmi_vstup()
% VEZMI_VSTUP přečte proměnné zadání z pracovního prostoru, ve kterém skript běží, a smaže
% je tam. Maže je před výpočtem, aby v něm nezůstaly, ani když výpočet skončí chybou.
% Pole ostatni nese jména ostatních proměnných, mezi kterými se hledají překlepy.
J = jmena_uloh();
jmena = unique([{'uloha'}, J{:}]);
S = struct();
for k = 1:numel(jmena)
    if evalin('caller', sprintf('exist(''%s'', ''var'')', jmena{k}))
        S.(jmena{k}) = evalin('caller', jmena{k});
    end
end
S.ostatni = setdiff(evalin('caller', 'who'), jmena);
evalin('caller', ['clear ', strjoin(jmena, ' ')]);
end

function J = jmena_uloh()
% JMENA_ULOH vrátí jména proměnných zadání úloh 1 až 4.
J = {{'f', 'a', 'b', 'n', 'tol', 'mist', 'metoda', 'd2f', 'd4f', 'pouzit_syms', 'radku', 'graf'}, ...
    {'x_uzly', 'y_uzly', 'x_cil', 'mist', 'metoda', 'pribude_uzel', 'graf'}, ...
    {'f', 'a', 'b', 'tol', 'mist', 'metoda', 'x0', 'g', 'df', 'd2f', 'dg', 'pouzit_syms', ...
    'hledat_interval', 'hledat_od', 'hledat_do', 'hledat_krok', 'radku', 'graf'}, ...
    {'x_uzly', 'y_uzly', 'x_cil', 'stupen', 'baze', 'mist', 'graf'}};
end

function ohlas_preklepy(S, jmena)
% OHLAS_PREKLEPY vypíše řádek POZOR pro každou proměnnou, jejíž jméno se od nezadaného
% jména ze seznamu jmena liší jen velikostí písmen nebo podtržítkem. Taková proměnná je
% nejspíš překlep a skript ji nepoužije. Proměnnou, kterou používá některá zadaná funkce,
% nehlásí.
zjednodus = @(s) lower(strrep(s, '_', ''));
pole = struct2cell(S);
funkce = pole(cellfun(@(v) isa(v, 'function_handle'), pole));
predpisy = strjoin(cellfun(@func2str, funkce, 'UniformOutput', false), ' ');
for k = 1:numel(S.ostatni)
    shoda = strcmp(zjednodus(S.ostatni{k}), zjednodus(jmena)) & ~isfield(S, jmena);
    if any(shoda) && isempty(regexp(predpisy, ['\<', S.ostatni{k}, '\>'], 'once'))
        fprintf('POZOR: Proměnnou %s skript nepoužil. Nemá se jmenovat %s?\n', S.ostatni{k}, jmena{shoda});
    end
end
end

function S_vse = zkontroluj_vstup(S_vse, jmena)
% ZKONTROLUJ_VSTUP skončí chybou, když proměnná ze seznamu jmena nemá typ, se kterým
% skript počítá. Ostatní proměnné nekontroluje, protože patří jiné úloze.
% Jméno metody převede na malá písmena.
S = rmfield(S_vse, setdiff(fieldnames(S_vse), jmena));
for jm = {'f', 'g', 'df', 'd2f', 'd4f', 'dg'}
    if isfield(S, jm{1}) && ~isa(S.(jm{1}), 'function_handle') && (strcmp(jm{1}, 'f') || ~isempty(S.(jm{1})))
        if isnumeric(S.(jm{1}))
            error('NUMA_Script: %s musí být funkce zapsaná jako %s = @(x) výraz. Číslo pod jménem %s přejmenujte.', jm{1}, jm{1}, jm{1});
        end
        error('NUMA_Script: %s musí být funkce zapsaná jako %s = @(x) výraz.', jm{1}, jm{1});
    end
end
for jm = {'a', 'b', 'n', 'tol', 'mist', 'x0', 'hledat_od', 'hledat_do', 'hledat_krok'}
    if isfield(S, jm{1}) && ~(strcmp(jm{1}, 'x0') && isempty(S.x0))
        v = S.(jm{1});
        if ~(isnumeric(v) && isscalar(v) && isreal(v) && isfinite(v))
            error('NUMA_Script: %s musí být jedno číslo.', jm{1});
        end
    end
end
for jm = {'x_uzly', 'y_uzly'}
    if isfield(S, jm{1}) && ~(isnumeric(S.(jm{1})) && isreal(S.(jm{1})))
        error('NUMA_Script: %s musí být čísla v hranatých závorkách, například %s = [0 1 2].', jm{1}, jm{1});
    end
    if isfield(S, jm{1}) && ~(isvector(S.(jm{1})) || isempty(S.(jm{1})))
        error('NUMA_Script: %s musí být řádek nebo sloupec čísel, ne matice.', jm{1});
    end
end
for jm = {'x_uzly', 'y_uzly', 'x_cil'}
    if isfield(S, jm{1}) && isnumeric(S.(jm{1})) && ~all(isfinite(S.(jm{1})(:)))
        error('NUMA_Script: %s obsahuje hodnotu Inf nebo NaN. Zadejte konečná čísla.', jm{1});
    end
end
if isfield(S, 'stupen') && ~(isnumeric(S.stupen) && isscalar(S.stupen) && isreal(S.stupen) && S.stupen >= 0 && mod(S.stupen, 1) == 0)
    error('NUMA_Script: stupen musí být celé nezáporné číslo, například stupen = 1 pro přímku.');
end
if isfield(S, 'baze') && ~(iscell(S.baze) && ~isempty(S.baze) && all(cellfun(@(g) isa(g, 'function_handle'), S.baze)))
    error('NUMA_Script: baze musí být funkce ve složených závorkách, například baze = {@(x) 1, @(x) exp(x)}.');
end
if isfield(S, 'mist') && ~(S.mist >= 0 && mod(S.mist, 1) == 0)
    error('NUMA_Script: mist musí být celé nezáporné číslo.');
end
if isfield(S, 'mist') && S.mist > 15
    error('NUMA_Script: mist může být nejvýš 15, protože čísla v MATLABu mají asi 16 platných číslic.');
end
if isfield(S, 'radku') && ~(isnumeric(S.radku) && isscalar(S.radku) && isreal(S.radku) && S.radku >= 1 && (S.radku == Inf || mod(S.radku, 1) == 0))
    error('NUMA_Script: radku musí být celé kladné číslo nebo Inf.');
end
for jm = {'graf', 'pouzit_syms', 'pribude_uzel', 'hledat_interval'}
    if isfield(S, jm{1})
        v = S.(jm{1});
        if ~(isscalar(v) && (islogical(v) || (isnumeric(v) && any(v == [0 1]))))
            error('NUMA_Script: %s musí být true nebo false.', jm{1});
        end
    end
end
if isfield(S, 'metoda')
    if ~(ischar(S.metoda) || (isstring(S.metoda) && isscalar(S.metoda)))
        error('NUMA_Script: metoda musí být text v apostrofech, například metoda = ''simpson''.');
    end
    S_vse.metoda = lower(char(S.metoda));
end
% Hodnota v jednom bodě ukáže, jestli funkce vrací jedno číslo. Bez a je tím bodem 0.
bod = volba_nebo(S, 'a', 0);
jmena_funkci = {'f', 'g', 'df', 'd2f', 'd4f', 'dg'};
jmena_funkci = jmena_funkci(cellfun(@(jm) isfield(S, jm) && ~isempty(S.(jm)), jmena_funkci));
funkce = cellfun(@(jm) S.(jm), jmena_funkci, 'UniformOutput', false);
if isfield(S, 'baze')
    jmena_funkci = [jmena_funkci, arrayfun(@(j) sprintf('baze{%d}', j), 1:numel(S.baze), 'UniformOutput', false)];
    funkce = [funkce, S.baze(:).'];
end
for k = 1:numel(funkce)
    try
        v = funkce{k}(bod);
    catch chyba
        error('NUMA_Script: funkci %s nejde vyhodnotit: %s\nPřirozený logaritmus pište log(x), tangens tan(x), e^x jako exp(x). Konstantu, kterou funkce používá, zadejte nad řádkem s funkcí.', jmena_funkci{k}, chyba.message);
    end
    if strcmp(jmena_funkci{k}, 'f') && islogical(v)
        error('NUMA_Script: f vrací pravdivostní hodnotu. Rovnici pište jako f = @(x) levá strana - pravá strana, bez znaku ==.');
    elseif ~(isnumeric(v) && isscalar(v))
        error('NUMA_Script: %s(x) musí pro jedno číslo x vrátit jedno číslo.', jmena_funkci{k});
    end
end
end

function vyres_numa(S)
J = jmena_uloh();
S = zkontroluj_vstup(S, {'metoda'});
if isfield(S, 'uloha')
    uloha = S.uloha;
elseif isfield(S, 'x_uzly') || isfield(S, 'y_uzly')
    if isfield(S, 'stupen') || isfield(S, 'baze')
        uloha = 4;
    else
        uloha = 2;
    end
elseif isfield(S, 'f')
    metody_1 = {'obdelnik', 'lichobeznik', 'simpson', 'zdvojovani', 'zdvojovani_obdelnik', 'romberg'};
    metody_3 = {'auto', 'puleni', 'newton', 'iterace', 'regula'};
    je_1 = isfield(S, 'metoda') && any(strcmp(S.metoda, metody_1));
    % Proměnná n, kterou používá funkce f, je parametr funkce a ne počet podintervalů.
    n_ve_funkci = isa(S.f, 'function_handle') && ~isempty(regexp(func2str(S.f), '\<n\>', 'once'));
    je_3 = isfield(S, 'metoda') && any(strcmp(S.metoda, metody_3));
    if je_1
        uloha = 1;
    elseif je_3 || isfield(S, 'hledat_interval') || isfield(S, 'df') || isfield(S, 'g') || isfield(S, 'dg') || isfield(S, 'x0')
        uloha = 3;
    elseif (isfield(S, 'n') && ~n_ve_funkci) || isfield(S, 'd4f')
        uloha = 1;
    elseif isfield(S, 'metoda')
        error('NUMA_Script: neznámá metoda ''%s''. Metody integrálu jsou %s. Metody rovnice jsou %s.', S.metoda, strjoin(metody_1, ', '), strjoin(metody_3, ', '));
    else
        uloha = 3;
    end
else
    ohlas_preklepy(S, unique([J{:}, {'uloha'}]));
    fprintf('NUMA_Script: zadejte proměnné úlohy ve svém souboru a pak zavolejte NUMA_Script.\n');
    fprintf('  Integrál:    f = @(x) exp(x); a = 0; b = 1; n = 10; metoda = ''lichobeznik''; d2f = @(x) exp(x); NUMA_Script\n');
    fprintf('  Interpolace: x_uzly = [0 1 2 4]; y_uzly = [1 2 0 3]; x_cil = 1.5; NUMA_Script\n');
    fprintf('  Rovnice:     f = @(x) exp(x) - 3*x; a = 0; b = 1; NUMA_Script\n');
    fprintf('  Nejmenší čtverce: x_uzly = [0 1 2 3]; y_uzly = [1 3 2 5]; stupen = 1; NUMA_Script\n');
    return;
end

if ~(isnumeric(uloha) && isscalar(uloha) && any(uloha == 1:4))
    error('NUMA_Script: proměnná uloha musí být 1, 2, 3 nebo 4.');
end
% Interpolace bere z ostatních úloh jen funkci f, ze které počítá hodnoty v uzlech.
kontrolovana = J{uloha};
if uloha == 2
    kontrolovana = [kontrolovana, {'f'}];
end
S = zkontroluj_vstup(S, kontrolovana);
% U interpolace se hlásí i překlep ve jménech stupen a baze, protože bez nich skript řeší
% interpolaci místo metody nejmenších čtverců.
hledana = [J{uloha}, {'uloha'}];
if uloha == 2
    hledana = [hledana, {'stupen', 'baze'}];
    if isfield(S, 'stupen') || isfield(S, 'baze')
        fprintf('POZOR: S uloha = 2 skript nepoužije stupen ani baze. Smažte řádek uloha.\n');
    end
end
ohlas_preklepy(S, hledana);
resice = {@vyres_integral, @vyres_interpolace, @vyres_rovnice, @vyres_mnc};
resice{uloha}(S);
end


%% ========================================================================
%  ÚLOHA 1: VÝPOČET INTEGRÁLU
% =========================================================================
function vyres_integral(S)
if ~isfield(S, 'f') || ~isfield(S, 'a') || ~isfield(S, 'b')
    error('Úloha 1: zadejte alespoň f, a, b.');
end
f = S.f;
a = S.a;
b = S.b;
n = volba_nebo(S, 'n', 10);
tol = volba_nebo(S, 'tol', 1e-6);
mist = volba_nebo(S, 'mist', 6);
metoda = volba_nebo(S, 'metoda', 'obdelnik');
d2f = volba_nebo(S, 'd2f', []);
d4f = volba_nebo(S, 'd4f', []);
pouzit_syms = volba_nebo(S, 'pouzit_syms', true);
radku = volba_nebo(S, 'radku', Inf);
graf = volba_nebo(S, 'graf', true);

c = @(v) cislo(v, mist);
z = @(v) regexprep(cislo(v, mist), '^(-.*)$', '($1)');
% Činitel 1 - 4*eps brání tomu, aby se číslo jako 0.07, které je v počítači o zlomek
% větší, zaokrouhlilo o celou jednotku nahoru.
nahoru = @(v) ceil(v*10^mist*(1 - 4*eps))/10^mist;
sirka = mist + 6;
nazvy = struct('obdelnik', 'obdélníková metoda', ...
    'lichobeznik', 'lichoběžníková metoda', ...
    'simpson', 'Simpsonova metoda', ...
    'zdvojovani', 'lichoběžníková metoda se zdvojnásobováním počtu kroků', ...
    'zdvojovani_obdelnik', 'obdélníková metoda se zdvojnásobováním počtu kroků', ...
    'romberg', 'Rombergova metoda');
if ~isfield(nazvy, metoda)
    error('Úloha 1: neznámá metoda ''%s''. Zadejte ''obdelnik'', ''lichobeznik'', ''simpson'', ''zdvojovani'', ''zdvojovani_obdelnik'' nebo ''romberg''.', metoda);
end
if ~(a < b)
    error('Úloha 1: dolní mez a musí být menší než horní mez b.');
end
if ~(tol > 0)
    error('Úloha 1: přesnost tol musí být kladná. Desetinná čísla pište s tečkou, například 0.5e-4.');
end
kraje = [f(a), f(b)];
kraje_ok = all(isfinite(kraje) & imag(kraje) == 0);
if any(strcmp(metoda, {'lichobeznik', 'simpson', 'zdvojovani', 'romberg'})) && ~kraje_ok
    error('Úloha 1: funkce nemá v krajním bodě reálnou konečnou hodnotu. Zvolte metodu ''obdelnik''.');
end
s_formuli = any(strcmp(metoda, {'obdelnik', 'lichobeznik', 'simpson'}));
zdvojeni = any(strcmp(metoda, {'zdvojovani', 'zdvojovani_obdelnik'}));

% V sbírá řádky bloku VÝSLEDKY, W řádky POZOR a P řádky bloku POSTUP.
V = sprintf('  integrál od %s do %s z funkce f(x) = %s\n  metoda: %s\n', c(a), c(b), predpis(f), nazvy.(metoda));
W = pozor_zadani([a, b], mist);
if (zdvojeni || strcmp(metoda, 'romberg')) && tol*(1 + 1e-12) < 0.5*10^(-mist)
    W = [W, sprintf('  POZOR: Výpis s mist = %d zaokrouhluje hruběji, než je přesnost %g. Nastavte větší mist.\n', mist, tol)];
end
if tol >= 1
    W = [W, sprintf('  POZOR: Přesnost tol = %g je neobvykle velká. Přesnost na p desetinných míst se zadává jako tol = 0.5*10^(-p).\n', tol)];
end
P = '';
krok = 0;

if s_formuli
    if ~(n >= 1 && mod(n, 1) == 0)
        error('Úloha 1: počet podintervalů n musí být přirozené číslo.');
    end
    h = (b - a)/n;
    % Přednáška NUMA_07b a řešený příklad Integrace_01.pdf značí x_i body dělení a středy
    % podintervalů s_i = x_i + h/2.
    bod = 'x';
    switch metoda
        case 'obdelnik'
            x_i = a + h/2 + (0:n-1)*h;
            vahy = ones(1, n);
            nasobek = h;
            nasobek_text = 'h';
            bod = 's';
            body_text = 'středy podintervalů s_i = x_i + h/2 = a + (i + 1/2)*h pro i = 0, ..., n-1';
            vzorec = 'I ~ h*(f(s_0) + f(s_1) + ... + f(s_(n-1)))';
            rad = 2;
            konst = 24;
        case 'lichobeznik'
            x_i = a + (0:n)*h;
            vahy = [1/2, ones(1, n - 1), 1/2];
            nasobek = h;
            nasobek_text = 'h';
            body_text = 'krajní body podintervalů x_i = a + i*h pro i = 0, ..., n';
            vzorec = 'I ~ h*(f(x_0)/2 + f(x_1) + ... + f(x_(n-1)) + f(x_n)/2)';
            rad = 2;
            konst = 12;
        case 'simpson'
            if mod(n, 2) ~= 0
                error('Úloha 1: Simpsonova metoda potřebuje sudý počet podintervalů n.');
            end
            x_i = a + (0:n)*h;
            vahy = 2*ones(1, n + 1);
            vahy(2:2:end) = 4;
            vahy([1, end]) = 1;
            nasobek = h/3;
            nasobek_text = 'h/3';
            body_text = 'krajní body podintervalů x_i = a + i*h pro i = 0, ..., n';
            vzorec = 'I ~ h/3*(f(x_0) + 4*f(x_1) + 2*f(x_2) + ... + 4*f(x_(n-1)) + f(x_n))';
            rad = 4;
            konst = 180;
    end
    f_i = arrayfun(f, x_i);
    if ~all(isfinite(f_i) & imag(f_i) == 0)
        error('Úloha 1: funkce f nemá v některém z bodů reálnou konečnou hodnotu.');
    end
    soucet = sum(vahy.*f_i);
    I = nasobek*soucet;
    carky = repmat('''', 1, rad);
    V = [V, sprintf('  h = %s\n  I ~ %s\n', c(h), c(I))];

    krok = krok + 1;
    P = [P, sprintf('\n%d) Délka podintervalu\n     h = (b - a)/n = (%s - %s)/%d = %s\n', krok, c(b), z(a), n, c(h))];

    krok = krok + 1;
    pocet = numel(x_i);
    format_cisla = repmat([sirka; mist], 1, pocet);
    P = [P, sprintf('\n%d) Body a funkční hodnoty\n     Body jsou %s.\n', krok, body_text)];
    P = [P, sprintf('%8s %*s %*s %6s\n', 'i', sirka, [bod, '_i'], sirka, sprintf('f(%s_i)', bod), 'váha')];
    P = [P, zkrat(sprintf('%8d %*.*f %*.*f %6g\n', [0:pocet-1; format_cisla; x_i; format_cisla; f_i; vahy]), radku)];

    krok = krok + 1;
    P = [P, sprintf('\n%d) Přibližná hodnota integrálu\n     %s\n     součet hodnot f(%s_i) vynásobených vahami = %s\n     I ~ %s * součet = %s * %s = %s\n', ...
        krok, vzorec, bod, c(soucet),nasobek_text, strrep(nasobek_text, 'h', c(h)), z(soucet), c(I))];

    krok = krok + 1;
    P = [P, sprintf('\n%d) Derivace řádu %d a její maximum\n', krok, rad)];
    if pouzit_syms && ~isempty(ver('symbolic')) && license('test', 'Symbolic_Toolbox')
        xs = sym('x');
        radky = cell(1, rad);
        for k = 1:rad
            dkf_sym = simplify(diff(f(xs), xs, k));
            radky{k} = sprintf('     f%s(x) = %s\n', repmat('''', 1, k), char(dkf_sym));
        end
        P = [P, radky{:}];
        dkf = matlabFunction(dkf_sym, 'Vars', xs);
    else
        if rad == 2
            dkf = d2f;
            krok_d = 1e-3;
            diference = @(x, k) (f(x + k) - 2*f(x) + f(x - k))/k^2;
        else
            dkf = d4f;
            krok_d = 1e-2;
            diference = @(x, k) (f(x + 2*k) - 4*f(x + k) + 6*f(x) - 4*f(x - k) + f(x - 2*k))/k^4;
        end
        if isempty(dkf)
            error('Úloha 1: chybí derivace řádu %d. Zadejte ji jako d%df.', rad, rad);
        end
        P = [P, sprintf('     f%s(x) = %s\n', carky, predpis(dkf))];
    end
    x_sit = linspace(a, b, 2001);
    dkf_s = arrayfun(dkf, x_sit);
    if any(imag(dkf_s) ~= 0)
        M = NaN;
        kde = 1;
    else
        [M, kde] = max(abs(dkf_s), [], 'includenan');
    end
    % Maximum mezi body sítě najde fminbnd mezi sousedy největší hodnoty na síti.
    x_M = x_sit(kde);
    if isfinite(M)
        [t, minus_M] = zpresni(@(t) -abs(dkf(t)), x_sit, kde);
        if -minus_M > M
            M = -minus_M;
            x_M = round(t, mist);
        end
    end
    % Zadaný vzorec derivace se porovná s numerickou derivací, aby se odhalil překlep.
    % Numerická derivace má vlastní chybu. Chybu formule odhaduje rozdíl proti výpočtu
    % s dvojnásobným krokem a chybu ze zaokrouhlení člen 16*eps*max|f|/krok^rad.
    if exist('diference', 'var') && isfinite(M) && (b - a) > 8*krok_d
        x_k = linspace(a + 4*krok_d, b - 4*krok_d, 201);
        numericka = arrayfun(@(x) diference(x, krok_d), x_k);
        nejistota = 2*max(abs(numericka - arrayfun(@(x) diference(x, 2*krok_d), x_k))) + 16*eps*max(abs(arrayfun(f, x_k)))/krok_d^rad;
        odchylka = max(abs(arrayfun(dkf, x_k) - numericka));
        if odchylka > 1e-2*max(1, M) + nejistota
            W = [W, sprintf('  POZOR: Zadaná derivace se od numerické derivace liší až o %s. Zkontrolujte její vzorec.\n', c(odchylka))];
        end
    end

    if ~isfinite(M)
        V = [V, sprintf('  M%d není konečné\n', rad)];
        if kraje_ok
            W = [W, sprintf('  POZOR: Derivace nemá na intervalu konečné maximum, takže formuli pro chybu nelze použít. Zvolte metodu ''zdvojovani'' nebo ''zdvojovani_obdelnik''.\n')];
        else
            W = [W, sprintf('  POZOR: Derivace nemá na intervalu konečné maximum, takže formuli pro chybu nelze použít. Zvolte metodu ''zdvojovani_obdelnik'', která hodnoty v krajních bodech nepotřebuje.\n')];
        end
        P = [P, sprintf('     M%d = max |f%s(x)| na <%s, %s> není konečné.\n', rad, carky, c(a), c(b))];
    else
        % M a odhad chyby se zaokrouhlují nahoru, aby odhad zůstal horní mezí. Odhad
        % menší než 10^(-mist) se zaokrouhluje na tři platné číslice.
        M = nahoru(M);
        chyba = (b - a)/konst*M*h^rad;
        % Odhad od 10^(-mist) výš se vypisuje funkcí ci, protože zápis na mist míst by
        % ho mohl zaokrouhlit dolů.
        c_chyba = c;
        if chyba == 0
            ci = c;
        else
            jednotka = min(10^(-mist), 10^(floor(log10(chyba)) - 2));
            chyba = ceil(chyba/jednotka*(1 - 8*eps))*jednotka;
            ci = @(v) cislo(v, round(-log10(jednotka)));
            if chyba >= 10^(-mist)
                c_chyba = ci;
            end
        end
        n_presne = ((b - a)^(rad + 1)*M/(konst*tol))^(1/rad);
        if rad == 4
            n_tol = max(2, 2*ceil(n_presne/2));
            zaokrouhleni = 'zaokrouhleno nahoru na sudé číslo';
        else
            n_tol = max(1, ceil(n_presne));
            zaokrouhleni = 'zaokrouhleno nahoru';
        end
        V = [V, sprintf('  M%d = %s v bodě x = %s\n  |chyba| <= %s\n  I leží v intervalu <%s, %s>\n  n pro přesnost %g je %d\n', ...
            rad, c(M), c(x_M), c_chyba(chyba), ci(I - chyba), ci(I + chyba), tol, n_tol)];
        P = [P, sprintf('     M%d = max |f%s(x)| na <%s, %s> = %s v bodě x = %s (zaokrouhleno nahoru)\n', rad, carky, c(a), c(b), c(M), c(x_M))];

        krok = krok + 1;
        P = [P, sprintf('\n%d) Odhad chyby\n     |chyba| <= (b - a)/%d * M%d * h^%d\n              = (%s - %s)/%d * %s * %s^%d = %s (zaokrouhleno nahoru)\n     I = %s ± %s, tedy I leží v intervalu <%s, %s>.\n', ...
            krok, konst, rad, rad, c(b), z(a), konst, c(M), c(h), rad, c_chyba(chyba), ci(I), c_chyba(chyba), ci(I - chyba), ci(I + chyba))];

        krok = krok + 1;
        P = [P, sprintf('\n%d) Počet podintervalů pro přesnost %g\n     (b - a)/%d * M%d * ((b - a)/n)^%d <= %g\n     n >= ((b - a)^%d * M%d/(%d * %g))^(1/%d) = %s\n     n = %d (%s)\n', ...
            krok, tol, konst, rad, rad, tol, rad + 1, rad, konst, tol, rad, c(n_presne), n_tol, zaokrouhleni)];
    end

elseif zdvojeni
    % Obdélníková varianta je z ukázkového testu (D_zkouska/ukazka_NUMA.pdf, úloha 3c) a ze
    % cvičení cviceni_07b.m, které zdvojnásobuje počet kroků funkcí int_obd. Středy
    % hrubšího dělení nejsou středy jemnějšího dělení, proto se v každém kroku počítají
    % všechny znovu.
    obdelnik = strcmp(metoda, 'zdvojovani_obdelnik');
    if obdelnik
        znak = 'I';
        Q_k = (b - a)*f((a + b)/2);
    else
        znak = 'T';
        Q_k = (b - a)*(f(a) + f(b))/2;
    end
    rozdily = NaN;
    k = 0;
    rozdil = Inf;
    % Cyklus běží jako v algoritmu ze cvičení (Integrace_03.pdf), dokud je rozdíl dvou po
    % sobě jdoucích výsledků větší než tol.
    while rozdil > tol && k < 20
        k = k + 1;
        h_k = (b - a)/2^k;
        if obdelnik
            Q_k(k + 1) = h_k*sum(arrayfun(f, a + (1:2:2^(k+1)-1)*h_k/2));
        else
            Q_k(k + 1) = Q_k(k)/2 + h_k*sum(arrayfun(f, a + (1:2:2^k-1)*h_k));
        end
        rozdil = abs(Q_k(k + 1) - Q_k(k));
        rozdily(k + 1) = rozdil;
        if ~isfinite(rozdil)
            break;
        end
    end
    I = Q_k(end);
    V = [V, sprintf('  I ~ %s\n  počet zdvojnásobení k = %d, tedy %d podintervalů\n  |%s_%d - %s_%d| = %.2e\n', c(I), k, 2^k, znak, k, znak, k - 1, rozdil)];
    if ~(rozdil <= tol)
        W = [W, sprintf('  POZOR: Přesnost %g nebyla dosažena ani po %d zdvojnásobeních.\n', tol, k)];
    end

    krok = krok + 1;
    if obdelnik
        P = [P, sprintf('\n%d) Obdélníková metoda s jedním podintervalem\n     I_0 = (b - a)*f((a + b)/2) = (%s - %s)*%s = %s\n', ...
            krok, c(b), z(a), z(f((a + b)/2)), c(Q_k(1)))];
    else
        P = [P, sprintf('\n%d) Lichoběžníková metoda s jedním podintervalem\n     T_0 = (b - a)*(f(a) + f(b))/2 = (%s - %s)*(%s + %s)/2 = %s\n', ...
            krok, c(b), z(a), c(f(a)), z(f(b)), c(Q_k(1)))];
    end

    krok = krok + 1;
    format_cisla = repmat([sirka; mist], 1, k);
    if obdelnik
        P = [P, sprintf('\n%d) Zdvojnásobování počtu podintervalů\n     I_k = h_k*(součet f ve středech podintervalů), kde h_k = (b - a)/2^k\n     Středy jsou a + h_k/2, a + 3*h_k/2, a + 5*h_k/2 a tak dále.\n', krok)];
    else
        P = [P, sprintf('\n%d) Zdvojnásobování počtu podintervalů\n     T_k = T_(k-1)/2 + h_k*(součet f v nových bodech), kde h_k = (b - a)/2^k\n     Nové body jsou a + h_k, a + 3*h_k, a + 5*h_k a tak dále.\n', krok)];
    end
    P = [P, sprintf('%8s %13s %*s %*s %16s\n', 'k', 'podintervalů', sirka, 'h_k', sirka, [znak, '_k'], sprintf('|%s_k - %s_(k-1)|', znak, znak))];
    P = [P, zkrat([sprintf('%8d %13d %*.*f %*.*f\n', 0, 1, sirka, mist, b - a, sirka, mist, Q_k(1)), ...
        sprintf('%8d %13d %*.*f %*.*f %16.2e\n', [1:k; 2.^(1:k); format_cisla; (b - a)./2.^(1:k); format_cisla; Q_k(2:end); rozdily(2:end)])], radku)];

    krok = krok + 1;
    if rozdil <= tol
        P = [P, sprintf('\n%d) Výsledek\n     |%s_%d - %s_%d| = %.2e <= %g\n     I ~ %s_%d = %s\n     Rozdíl dvou po sobě jdoucích výsledků chybu jen odhaduje a nezaručuje ji.\n', ...
            krok, znak, k, znak, k - 1, rozdil, tol, znak, k, c(I))];
    else
        P = [P, sprintf('\n%d) Výsledek\n     Přesnost %g nebyla dosažena (|%s_%d - %s_%d| = %.2e).\n     Poslední přiblížení je %s_%d = %s.\n', ...
            krok, tol, znak, k, znak, k - 1, rozdil, znak, k, c(I))];
    end

else
    R = (b - a)*(f(a) + f(b))/2;
    i = 1;
    rozdil = Inf;
    while rozdil >= tol && i < 20
        i = i + 1;
        h_i = (b - a)/2^(i - 1);
        R(i, 1) = R(i - 1, 1)/2 + h_i*sum(arrayfun(f, a + (1:2:2^(i-1)-1)*h_i));
        for k = 2:i
            R(i, k) = R(i, k - 1) + (R(i, k - 1) - R(i - 1, k - 1))/(4^(k - 1) - 1);
        end
        rozdil = abs(R(i, i) - R(i - 1, i - 1));
        if ~isfinite(rozdil)
            break;
        end
    end
    I = R(i, i);
    V = [V, sprintf('  I ~ %s\n  počet řádků tabulky %d, tedy %d podintervalů\n  |R(%d, %d) - R(%d, %d)| = %.2e\n', c(I), i, 2^(i - 1), i, i, i - 1, i - 1, rozdil)];
    if ~(rozdil < tol)
        W = [W, sprintf('  POZOR: Přesnost %g nebyla dosažena ani po %d řádcích tabulky.\n', tol, i)];
    end

    krok = krok + 1;
    P = [P, sprintf('\n%d) První sloupec tabulky\n     R(i, 1) je lichoběžníková metoda s 2^(i-1) podintervaly.\n     R(1, 1) = (b - a)*(f(a) + f(b))/2 = (%s - %s)*(%s + %s)/2 = %s\n     R(i, 1) = R(i-1, 1)/2 + h_i*(součet f v nových bodech), kde h_i = (b - a)/2^(i-1)\n', ...
        krok, c(b), z(a), c(f(a)), z(f(b)), c(R(1, 1)))];

    krok = krok + 1;
    radky = arrayfun(@(r) [sprintf('%8d %13d', r, 2^(r - 1)), sprintf(' %*.*f', [repmat([sirka; mist], 1, r); R(r, 1:r)])], 1:i, 'UniformOutput', false);
    P = [P, sprintf('\n%d) Rombergova tabulka\n     R(i, k) = R(i, k-1) + (R(i, k-1) - R(i-1, k-1))/(4^(k-1) - 1)\n', krok)];
    P = [P, sprintf('%8s %13s   %s\n', 'i', 'podintervalů', 'R(i, 1), R(i, 2), ..., R(i, i)')];
    P = [P, zkrat(sprintf('%s\n', radky{:}), radku)];

    krok = krok + 1;
    if rozdil < tol
        P = [P, sprintf('\n%d) Výsledek\n     |R(%d, %d) - R(%d, %d)| = %.2e < %g\n     I ~ R(%d, %d) = %s\n', krok, i, i, i - 1, i - 1, rozdil, tol, i, i, c(I))];
    else
        P = [P, sprintf('\n%d) Výsledek\n     Přesnost %g nebyla dosažena (|R(%d, %d) - R(%d, %d)| = %.2e).\n     Poslední přiblížení je R(%d, %d) = %s.\n', krok, tol, i, i, i - 1, i - 1, rozdil, i, i, c(I))];
    end
end

fprintf('================ VÝSLEDKY ================\n%s', zalom([V, W]));
fprintf('==========================================\n');
fprintf('\n================ POSTUP ==================%s', P);
fprintf('\n================ KONTROLA, NA PAPÍR NEPATŘÍ ================\n');
I_matlab = integral(@(x) arrayfun(f, x), a, b, 'AbsTol', 1e-12, 'RelTol', 1e-12);
skutecna_chyba = abs(I - I_matlab);
fprintf('  Funkce MATLABu integral dává %s.\n', c(I_matlab));
fprintf('  Skutečná chyba |I - integral| je %.2e.\n', skutecna_chyba);
% Rozdíl na úrovni přesnosti funkce integral se za překročení odhadu nepočítá.
if s_formuli && isfinite(M) && skutecna_chyba > chyba + 1e-10*max(1, abs(I_matlab))
    fprintf('  POZOR: Skutečná chyba je větší než odhad chyby. Zkontrolujte derivaci a meze.\n');
end
if graf
    x_graf = linspace(a, b, 401);
    f_graf = arrayfun(f, x_graf);
    f_graf(imag(f_graf) ~= 0) = NaN;
    figure(1);
    plot(x_graf, real(f_graf), 'b-');
    if s_formuli
        hold on;
        plot(x_i, f_i, 'ro');
        hold off;
    end
    grid on;
    xlabel('x');
    ylabel('f(x)');
end
end


%% ========================================================================
%  ÚLOHA 2: INTERPOLACE
% =========================================================================
function vyres_interpolace(S)
% Prázdné y_uzly a prázdné x_cil znamenají totéž jako nezadané.
ma_y = isfield(S, 'y_uzly') && ~isempty(S.y_uzly);
if ~isfield(S, 'x_uzly') || ~(ma_y || isfield(S, 'f'))
    error('Úloha 2: zadejte alespoň x_uzly a y_uzly. Místo y_uzly stačí funkce f.');
end
x_uzly = S.x_uzly;
ma_cil = isfield(S, 'x_cil') && ~isempty(S.x_cil);
x_cil = volba_nebo(S, 'x_cil', []);
mist = volba_nebo(S, 'mist', 6);
metoda = volba_nebo(S, 'metoda', 'auto');
pribude_uzel = volba_nebo(S, 'pribude_uzel', false);
graf = volba_nebo(S, 'graf', true);

c = @(v) cislo(v, mist);
z = @(v) regexprep(cislo(v, mist), '^(-.*)$', '($1)');
klice = {'vandermonde', 'lagrange', 'newton', 'splajn', 'linearni'};
nazvy = struct('vandermonde', 'Vandermondova matice a Hornerovo schéma', ...
    'lagrange', 'Lagrangeův tvar', ...
    'newton', 'Newtonův tvar s poměrnými diferencemi', ...
    'splajn', 'přirozený kubický splajn', ...
    'linearni', 'lineární splajn');
if ~any(strcmp(metoda, [{'auto'}, klice]))
    error('Úloha 2: neznámá metoda ''%s''. Zadejte ''auto'', ''vandermonde'', ''lagrange'', ''newton'', ''splajn'' nebo ''linearni''.', metoda);
end
x_uzly = x_uzly(:).';
if ma_y
    y_uzly = S.y_uzly(:).';
else
    y_uzly = arrayfun(S.f, x_uzly, 'UniformOutput', false);
    if ~all(cellfun(@(v) isnumeric(v) && isscalar(v) && isreal(v) && isfinite(v), y_uzly))
        error('Úloha 2: funkce f nemá v některém uzlu reálnou konečnou hodnotu.');
    end
    y_uzly = [y_uzly{:}];
end
m = numel(x_uzly);
n = m - 1;
if m < 2
    error('Úloha 2: zadejte alespoň dva uzly.');
end
if numel(y_uzly) ~= m
    error('Úloha 2: uzlů je %d a funkčních hodnot %d. Počty se musí rovnat. Desetinná čísla pište s tečkou.', m, numel(y_uzly));
end
if numel(unique(x_uzly)) < m
    error('Úloha 2: některý uzel se opakuje. Každý uzel smí být v tabulce jednou.');
end
% Bez x_cil se v postupu hodnota v bodě nepočítá. Blok KONTROLA pak porovnává hodnotu ve
% středu uzlů.
if ~ma_cil
    x_cil = (min(x_uzly) + max(x_uzly))/2;
elseif ~(isnumeric(x_cil) && isscalar(x_cil) && isreal(x_cil))
    error('Úloha 2: x_cil musí být jedno číslo. Pro další bod spusťte skript znovu.');
end

% Tabulka poměrných diferencí má uspořádání z přednášky: D(i, k) je diference řádu k-1,
% která končí uzlem x_(i-1). Koeficienty Newtonova tvaru jsou na diagonále.
D = NaN(m, m);
D(:, 1) = y_uzly(:);
for k = 2:m
    for i = k:m
        D(i, k) = (D(i, k - 1) - D(i - 1, k - 1))/(x_uzly(i) - x_uzly(i - k + 1));
        % Poměrná diference je součet y_j dělených součiny rozdílů uzlů, takže její
        % chyba ze zaokrouhlení je řádu eps krát součet |y_j| dělených těmito součiny.
        % Menší diference je šum a nahradí se nulou. Na datech polynomů nižšího stupně
        % byl šum nejvýš 10krát eps krát tento součet, proto mez 32.
        uz = i - k + 1:i;
        if abs(D(i, k)) <= 32*eps*sum(arrayfun(@(j) abs(y_uzly(j)/prod(x_uzly(j) - x_uzly(setdiff(uz, j)))), uz))
            D(i, k) = 0;
        end
    end
end
c_newton = diag(D).';
x_sit = linspace(min(x_uzly), max(x_uzly), 1001);
% Newtonův tvar se vyčíslí na síti a v bodě x_cil.
p_sit = c_newton(m)*ones(1, numel(x_sit) + 1);
for k = m-1:-1:1
    p_sit = p_sit.*([x_sit, x_cil] - x_uzly(k)) + c_newton(k);
end
p_cil = p_sit(end);
p_sit(end) = [];
V_mat = x_uzly(:).^(0:n);
cond_V = cond(V_mat);
[x_serazene, poradi] = sort(x_uzly);
y_serazene = y_uzly(poradi);

% Platí první splněné pravidlo. Zdroje pravidel:
%   Přidaný uzel: přednáška NUMA_05a, poznámky 1.1 a 1.2.
%   Kmitání: cvičení cviceni_05.m interpoluje Rungeho funkci polynomem a potom přirozeným
%     splajnem. Skripta Z_texty/NUM.pdf (strany 45 až 49 souboru) polynomy vysokého
%     stupně nedoporučují a radí polynomy nižšího stupně na podintervalech. Mez, od které
%     skript kmitání hlásí (přesah o polovinu rozsahu dat), je úvaha autora skriptu.
%   Newtonův tvar jako výchozí volba: skripta Z_texty/NUM.pdf (strany 41 až 43 souboru)
%     uvádějí, že Lagrangeův tvar se hodí hlavně pro teorii a že Newtonův tvar odstraňuje
%     jeho nedostatky. Zdůvodnění číslem podmíněnosti je úvaha autora skriptu.
% Stupeň polynomu se pozná z poměrných diferencí, protože u uzlů daleko od nuly, například
% letopočtů, mají i významné koeficienty u vysokých mocnin velmi malou hodnotu.
stupen = 0;
for k = 1:n
    if c_newton(k + 1) ~= 0 && abs(c_newton(k + 1))*(max(x_uzly) - min(x_uzly))^k >= 1e-12*max(abs(y_uzly))
        stupen = k;
    end
end
rozsah_y = max(y_uzly) - min(y_uzly);
presah = max([max(p_sit) - max(y_uzly), min(y_uzly) - min(p_sit), 0]);
pravidla = {
    ~strcmp(metoda, 'auto'), metoda, ...
        'Metodu jmenuje zadání.'
    pribude_uzel, 'newton', ...
        'Po přidání uzlu zůstane tabulka poměrných diferencí i polynom a připíše se jeden řádek a jeden člen. Lagrangeův tvar by se musel počítat celý znovu.'
    rozsah_y > 0 && presah > rozsah_y/2, 'splajn', ...
        sprintf('Polynom stupně %d mezi uzly kmitá: nabývá hodnot od %s do %s, zatímco data leží mezi %s a %s. Splajn je po částech polynom stupně 3.', stupen, c(min(p_sit)), c(max(p_sit)), c(min(y_uzly)), c(max(y_uzly)))
    true, 'newton', ...
        sprintf('Poměrné diference se počítají bez řešení soustavy rovnic. Řešení soustavy s Vandermondovou maticí může zaokrouhlovací chybu zvětšit až cond(V) = %.4g krát.', cond_V)
    };
prvni = find([pravidla{:, 1}], 1);
volba = pravidla{prvni, 2};
duvod = pravidla{prvni, 3};
je = strcmp(volba, klice);
polynomem = any(je(1:3));

% Členy zápisu polynomu a_0 + a_1*x + ... + a_n*x^n.
mocniny = [{'', '*x'}, arrayfun(@(k) sprintf('*x^%d', k), 2:max(n, 3), 'UniformOutput', false)];
zapis = @(a) zapis_soucet(a, mocniny, c);
seznam = @(v) strjoin(arrayfun(c, v, 'UniformOutput', false), ', ');
% Koeficient a_k se nahradí nulou, když je jeho člen a_k*x^k na uzlech proti největšímu
% členu na úrovni zaokrouhlovací chyby, nebo když je k větší než stupeň polynomu.
vaha = max(abs(x_uzly)).^(0:n);
bez_sumu = @(a) a.*((0:n) <= stupen & abs(a).*vaha >= 1e-12*max(abs(a).*vaha));
% Koeficienty po roznásobení se pro Lagrangeův i Newtonův tvar počítají z Newtonova tvaru.
% Součet roznásobených bázových polynomů u uzlů daleko od nuly ztrácí přesnost.
% Diference nad stupněm polynomu se do roznásobení neberou, protože by svým šumem
% zkazily i nižší koeficienty.
c_stupen = c_newton.*((0:n) <= stupen);
a_newton = c_stupen(m);
for k = m-1:-1:1
    a_newton = conv(a_newton, [1, -x_uzly(k)]);
    a_newton(end) = a_newton(end) + c_stupen(k);
end
a_newton = bez_sumu(fliplr(a_newton));

% V sbírá řádky bloku VÝSLEDKY, W řádky POZOR a P řádky bloku POSTUP.
z_funkce = '';
if ~ma_y
    z_funkce = sprintf('  hodnoty y_i = f(x_i), kde f(x) = %s\n', predpis(S.f));
end
V = sprintf('  uzly x_0, ..., x_%d: %s\n%s  hodnoty y_0, ..., y_%d: %s\n  metoda: %s\n  důvod: %s\n', n, seznam(x_uzly), z_funkce, n, seznam(y_uzly), nazvy.(volba), duvod);
zadana = x_uzly;
if ma_y
    zadana = [zadana, y_uzly];
end
if ma_cil
    zadana = [zadana, x_cil];
end
W = pozor_zadani(zadana, mist);
P = '';
if x_cil < min(x_uzly) || x_cil > max(x_uzly)
    W = [W, sprintf('  POZOR: Bod %s leží mimo uzly. Jde o extrapolaci a výsledek je nespolehlivý.\n', c(x_cil))];
    veta_useku = @(u) sprintf('Bod leží mimo uzly, proto se dosadí do krajního úseku s_%d.', u - 1);
else
    veta_useku = @(u) sprintf('Bod leží v intervalu <%s, %s>, proto se dosadí do s_%d.', c(x_serazene(u)), c(x_serazene(u + 1)), u - 1);
end
% Splajny počítají s uzly seřazenými vzestupně a indexy v postupu patří seřazeným uzlům.
serazeni = '';
if ~issorted(x_uzly)
    serazeni = sprintf('     Uzly seřazené vzestupně jsou x_0, ..., x_%d = %s.\n', n, seznam(x_serazene));
end

if je(1)
    % Vyčištěné koeficienty se použijí, jen když polynom dál prochází zadanými body.
    % Řešení špatně podmíněné soustavy má velké členy, které se navzájem ruší, a čištění
    % by hodnotu polynomu zkazilo.
    a_pol = vyres_soustavu(V_mat, y_uzly(:)).';
    a_cisty = bez_sumu(a_pol);
    if max(abs(polyval(fliplr(a_cisty), x_uzly) - y_uzly)) <= 1e-9*max(abs(y_uzly))
        a_pol = a_cisty;
    end
    b_h = zeros(1, m);
    b_h(m) = a_pol(m);
    for k = m-1:-1:1
        b_h(k) = b_h(k + 1)*x_cil + a_pol(k);
    end
    hodnota = b_h(1);
    % Newtonův tvar dává hodnotu i koeficienty bez řešení soustavy. Když se od nich řešení
    % soustavy liší ve vypsaných místech, ztratilo přesnost.
    if rcond(V_mat) < eps || max(abs([hodnota - p_cil, a_pol - a_newton])) > 0.5*10^(-mist)
        W = [W, sprintf('  POZOR: Vandermondova matice je téměř singulární, cond(V) = %.4g, a koeficienty ztrácejí přesnost. Zvolte metodu ''newton''.\n', cond_V)];
    end

    P = [P, sprintf('\n1) Tvar polynomu\n     Uzlů je %d, polynom má stupeň nejvýše n = %d:\n     p(x) = a_0 + a_1*x + ... + a_n*x^n\n', m, n)];
    P = [P, sprintf('\n2) Vandermondova matice\n     Řádek i má prvky 1, x_i, x_i^2, ..., x_i^n. Soustava V*a = y, vpravo je sloupec y:\n%s', matice([V_mat, y_uzly(:)], c, '     '))];
    radky = arrayfun(@(k) sprintf('     a_%d = %s\n', k - 1, c(a_pol(k))), 1:m, 'UniformOutput', false);
    P = [P, sprintf('\n3) Řešení soustavy\n'), radky{:}, sprintf('     p(x) = %s\n     Číslo podmíněnosti cond(V) = %.4g.\n', zapis(a_pol), cond_V)];
    if ma_cil
        radky = arrayfun(@(k) sprintf('     b_%d = b_%d*x + a_%d = %s*%s + %s = %s\n', k - 1, k, k - 1, c(b_h(k + 1)), z(x_cil), z(a_pol(k)), c(b_h(k))), m-1:-1:1, 'UniformOutput', false);
        P = [P, sprintf('\n4) Hornerovo schéma pro x = %s\n     p(x) = (...((a_n*x + a_(n-1))*x + a_(n-2))*x + ...)*x + a_0\n     b_%d = a_%d = %s\n', c(x_cil), n, n, c(b_h(m))), radky{:}, sprintf('     p(%s) = b_0 = %s\n', c(x_cil), c(hodnota))];
    end

elseif je(2)
    ostatni = @(j) x_uzly([1:j-1, j+1:m]);
    jmenovatele = arrayfun(@(j) prod(x_uzly(j) - ostatni(j)), 1:m);
    l_cil = arrayfun(@(j) prod(x_cil - ostatni(j))/jmenovatele(j), 1:m);
    hodnota = sum(y_uzly.*l_cil);
    a_pol = a_newton;

    P = [P, sprintf('\n1) Tvar polynomu\n     p(x) = y_0*l_0(x) + y_1*l_1(x) + ... + y_n*l_n(x), kde n = %d\n     l_j(x) je součin zlomků (x - x_i)/(x_j - x_i) přes všechna i různá od j.\n', n)];
    radky = arrayfun(@(j) sprintf('     l_%d(x) = %s / (%s) = %s / %s\n     l_%d(%s) = %s\n', j - 1, ...
        strjoin(arrayfun(@(t) sprintf('(x - %s)', z(t)), ostatni(j), 'UniformOutput', false), '*'), ...
        strjoin(arrayfun(@(t) sprintf('(%s - %s)', c(x_uzly(j)), z(t)), ostatni(j), 'UniformOutput', false), '*'), ...
        strjoin(arrayfun(@(t) sprintf('(x - %s)', z(t)), ostatni(j), 'UniformOutput', false), '*'), z(jmenovatele(j)), ...
        j - 1, c(x_cil), c(l_cil(j))), 1:m, 'UniformOutput', false);
    if ma_cil
        P = [P, sprintf('\n2) Bázové polynomy a jejich hodnoty v bodě x = %s\n', c(x_cil)), radky{:}];
        P = [P, sprintf('\n3) Hodnota polynomu\n     p(%s) = y_0*l_0(%s) + ... + y_n*l_n(%s)\n          = %s\n          = %s\n', c(x_cil), c(x_cil), c(x_cil), ...
            strjoin(arrayfun(@(j) sprintf('%s*%s', z(y_uzly(j)), z(l_cil(j))), 1:m, 'UniformOutput', false), ' + '), c(hodnota))];
    else
        radky = regexprep(radky, '\n[^\n]*\n$', '\n');
        P = [P, sprintf('\n2) Bázové polynomy\n'), radky{:}];
    end
    P = [P, sprintf('\n%d) Koeficienty po roznásobení\n     p(x) = %s\n', 3 + ma_cil, zapis(a_pol))];

elseif je(3)
    a_pol = a_newton;
    b_h = zeros(1, m);
    b_h(m) = c_newton(m);
    for k = m-1:-1:1
        b_h(k) = b_h(k + 1)*(x_cil - x_uzly(k)) + c_newton(k);
    end
    hodnota = b_h(1);

    % Název diference, která začíná uzlem x_od a končí uzlem x_do.
    nazev = @(od, do) regexprep(sprintf('f[x_%d, ..., x_%d]', od, do), sprintf('x_%d, \\.\\.\\., x_%d\\]$', do - 1, do), sprintf('x_%d, x_%d]', do - 1, do));
    radky = cell(1, m*n/2);
    q = 0;
    for k = 2:m
        for i = k:m
            q = q + 1;
            radky{q} = sprintf('     %s = (%s - %s)/(%s - %s) = %s\n', nazev(i - k, i - 1), c(D(i, k - 1)), z(D(i - 1, k - 1)), c(x_uzly(i)), z(x_uzly(i - k + 1)), c(D(i, k)));
        end
    end
    P = [P, sprintf('\n1) Poměrné diference\n     řád 0: f[x_i] = y_i\n     řád 1: f[x_i, x_(i+1)] = (f[x_(i+1)] - f[x_i])/(x_(i+1) - x_i)\n     řád k: f[x_i, ..., x_(i+k)] = (f[x_(i+1), ..., x_(i+k)] - f[x_i, ..., x_(i+k-1)])/(x_(i+k) - x_i)\n'), radky{:}];
    P = [P, sprintf('\n2) Tabulka poměrných diferencí\n     Sloupce jsou x_i, f[x_i] a diference řádu 1 až %d.\n%s     Koeficienty Newtonova tvaru jsou na diagonále: %s\n', n, matice([x_uzly(:), D], c, '     '), seznam(c_newton))];
    zavorky = arrayfun(@(t) sprintf('*(x - %s)', z(t)), x_uzly(1:n), 'UniformOutput', false);
    cleny = arrayfun(@(k) [z(c_newton(k)), zavorky{1:k-1}], 1:m, 'UniformOutput', false);
    P = [P, sprintf('\n3) Newtonův tvar\n     p(x) = f[x_0] + f[x_0, x_1]*(x - x_0) + ... + f[x_0, ..., x_n]*(x - x_0)*...*(x - x_(n-1))\n     p(x) = %s\n', strjoin(cleny, ' + '))];
    if ma_cil
        radky = arrayfun(@(k) sprintf('     b_%d = b_%d*(x - x_%d) + c_%d = %s*(%s - %s) + %s = %s\n', k - 1, k, k - 1, k - 1, c(b_h(k + 1)), c(x_cil), z(x_uzly(k)), z(c_newton(k)), c(b_h(k))), m-1:-1:1, 'UniformOutput', false);
        P = [P, sprintf('\n4) Hodnota v bodě x = %s Hornerovým schématem\n     c_k je koeficient z diagonály tabulky.\n     b_%d = c_%d = %s\n', c(x_cil), n, n, c(b_h(m))), radky{:}, sprintf('     p(%s) = b_0 = %s\n', c(x_cil), c(hodnota))];
    end
    P = [P, sprintf('\n%d) Koeficienty po roznásobení\n     p(x) = %s\n', 4 + ma_cil, zapis(a_pol))];

elseif je(4)
    % Soustava má pro každý úsek j čtyři neznámé a_j, b_j, c_j, d_j, jako v příkladu 2.1
    % přednášky NUMA_05a.
    A_s = zeros(4*n);
    r_s = zeros(4*n, 1);
    popisy = cell(4*n, 1);
    radek = 0;
    for j = 1:n
        sloupce = 4*(j - 1) + (1:4);
        for t = [j, j + 1]
            radek = radek + 1;
            A_s(radek, sloupce) = x_serazene(t).^(0:3);
            r_s(radek) = y_serazene(t);
            popisy{radek} = sprintf('s_%d(%s) = %s', j - 1, c(x_serazene(t)), c(y_serazene(t)));
        end
    end
    for j = 2:n
        t = x_serazene(j);
        sloupce = 4*(j - 2) + (1:8);
        radek = radek + 1;
        A_s(radek, sloupce) = [0, 1, 2*t, 3*t^2, 0, -1, -2*t, -3*t^2];
        popisy{radek} = sprintf('s''_%d(%s) = s''_%d(%s)', j - 2, c(t), j - 1, c(t));
        radek = radek + 1;
        A_s(radek, sloupce) = [0, 0, 2, 6*t, 0, 0, -2, -6*t];
        popisy{radek} = sprintf('s''''_%d(%s) = s''''_%d(%s)', j - 2, c(t), j - 1, c(t));
    end
    A_s(radek + 1, 1:4) = [0, 0, 2, 6*x_serazene(1)];
    popisy{radek + 1} = sprintf('s''''_0(%s) = 0', c(x_serazene(1)));
    A_s(radek + 2, end-3:end) = [0, 0, 2, 6*x_serazene(m)];
    popisy{radek + 2} = sprintf('s''''_%d(%s) = 0', n - 1, c(x_serazene(m)));
    koef = reshape(vyres_soustavu(A_s, r_s), 4, n).';
    % Koeficient se nahradí nulou, když je jeho člen na úseku proti největšímu členu na
    % úrovni zaokrouhlovací chyby. U uzlů daleko od nuly mají významné koeficienty
    % u vysokých mocnin malou hodnotu.
    vahy = max(abs([x_serazene(1:n); x_serazene(2:m)])).'.^(0:3);
    koef = koef.*(abs(koef).*vahy >= 1e-12*max(abs(koef).*vahy, [], 2));
    usek = min(max(sum(x_serazene <= x_cil), 1), n);
    % Součet členů, které se navzájem zruší, je šum a ne hodnota splajnu.
    scitance = koef(usek, :).*x_cil.^(0:3);
    hodnota = sum(scitance);
    if abs(hodnota) <= 1e2*eps*sum(abs(scitance))
        hodnota = 0;
    end
    singularni = rcond(A_s) < eps;
    if singularni
        W = [W, sprintf('  POZOR: Soustava pro koeficienty splajnu je téměř singulární a koeficienty ztrácejí přesnost. Odečtěte od všech uzlů x_0 a počítejte s posunutými uzly.\n')];
    end

    % Rovnice se vypíšou se jmény neznámých, například 2*c_0 + 12*d_0 - 2*c_1 - 12*d_1 = 0.
    pismena = 'abcd';
    jmena = arrayfun(@(k) sprintf('%s_%d', pismena(mod(k - 1, 4) + 1), floor((k - 1)/4)), 1:4*n, 'UniformOutput', false);
    rovnice = arrayfun(@(i) strjoin(arrayfun(@(k) sprintf('%s*%s', c(A_s(i, k)), jmena{k}), find(A_s(i, :)), 'UniformOutput', false), ' + '), 1:4*n, 'UniformOutput', false);
    rovnice = regexprep(regexprep(rovnice, '\+ -', '- '), '(^|\s|-)1\*', '$1');
    radky = arrayfun(@(i) sprintf('     %-28s %s = %s\n', [popisy{i}, ':'], rovnice{i}, c(r_s(i))), 1:4*n, 'UniformOutput', false);
    useky = arrayfun(@(j) sprintf('     s_%d(x) = %s na <%s, %s>\n', j - 1, zapis(koef(j, :)), c(x_serazene(j)), c(x_serazene(j + 1))), 1:n, 'UniformOutput', false);
    P = [P, sprintf('\n1) Tvar splajnu\n%s     Na každém intervalu <x_j, x_(j+1)>, j = 0, ..., %d, je splajn polynom stupně 3:\n     s_j(x) = a_j + b_j*x + c_j*x^2 + d_j*x^3\n     Neznámých koeficientů je 4*%d = %d.\n', serazeni, n - 1, n, 4*n)];
    P = [P, sprintf('\n2) Podmínky\n     s_j(x_j) = y_j a s_j(x_(j+1)) = y_(j+1): splajn prochází zadanými body.\n     s''_(j-1)(x_j) = s''_j(x_j): první derivace je ve vnitřních uzlech spojitá.\n     s''''_(j-1)(x_j) = s''''_j(x_j): druhá derivace je ve vnitřních uzlech spojitá.\n     s''''_0(x_0) = 0 a s''''_(n-1)(x_n) = 0: přirozené podmínky.\n')];
    P = [P, sprintf('\n3) Soustava %d rovnic o %d neznámých\n', 4*n, 4*n), radky{:}];
    P = [P, sprintf('\n4) Řešení soustavy\n     Sloupce jsou j, a_j, b_j, c_j, d_j.\n%s', matice([(0:n-1).', koef], c, '     ')), useky{:}];
    if ma_cil
        P = [P, sprintf('\n5) Hodnota v bodě x = %s\n     %s\n     s_%d(%s) = %s\n', c(x_cil), veta_useku(usek), usek - 1, c(x_cil), c(hodnota))];
    end

else
    smernice = diff(y_serazene)./diff(x_serazene);
    % Absolutní člen úseku na úrovni zaokrouhlovací chyby se nahradí nulou.
    absolutni = y_serazene(1:n).' - smernice.'.*x_serazene(1:n).';
    absolutni(abs(absolutni) <= 1e3*eps*(abs(y_serazene(1:n).') + abs(smernice.'.*x_serazene(1:n).'))) = 0;
    koef = [absolutni, smernice.'];
    usek = min(max(sum(x_serazene <= x_cil), 1), n);
    scitance = koef(usek, :).*[1, x_cil];
    hodnota = sum(scitance);
    if abs(hodnota) <= 1e2*eps*sum(abs(scitance))
        hodnota = 0;
    end

    radky = arrayfun(@(j) sprintf('     s_%d(x) = %s + (%s - %s)/(%s - %s)*(x - %s) = %s na <%s, %s>\n', j - 1, c(y_serazene(j)), c(y_serazene(j + 1)), z(y_serazene(j)), ...
        c(x_serazene(j + 1)), z(x_serazene(j)), z(x_serazene(j)), zapis(koef(j, :)), c(x_serazene(j)), c(x_serazene(j + 1))), 1:n, 'UniformOutput', false);
    useky = radky;
    P = [P, sprintf('\n1) Tvar splajnu\n%s     Na každém intervalu <x_j, x_(j+1)> je splajn úsečka mezi sousedními body:\n     s_j(x) = y_j + (y_(j+1) - y_j)/(x_(j+1) - x_j)*(x - x_j)\n', serazeni)];
    P = [P, sprintf('\n2) Úseky\n'), radky{:}];
    if ma_cil
        P = [P, sprintf('\n3) Hodnota v bodě x = %s\n     %s\n     s_%d(%s) = %s\n', c(x_cil), veta_useku(usek), usek - 1, c(x_cil), c(hodnota))];
    end
end

% U uzlů daleko od nuly se velké členy polynomu navzájem ruší a velmi malé koeficienty
% mají ve výpisu málo platných číslic. Koeficienty zaokrouhlené na mist míst pak dávají
% jinou hodnotu, než skript vypíše. Rozdíl do tisíciny hodnoty, nejméně však do poloviny
% jednotky posledního vypsaného místa, skript nehlásí. Tato hranice je volba autora
% skriptu.
if polynomem
    vypsane = str2double(arrayfun(c, a_pol, 'UniformOutput', false));
    z_vypsanych = polyval(fliplr(vypsane), x_cil);
else
    vypsane = str2double(arrayfun(c, koef(usek, :), 'UniformOutput', false));
    z_vypsanych = sum(vypsane.*x_cil.^(0:numel(vypsane) - 1));
end
if ma_cil && abs(z_vypsanych - hodnota) > max(0.5*10^(-mist), 1e-3*max(1, abs(hodnota))) && ~(je(4) && singularni)
    rada = 'Na papír opište vypsanou hodnotu.';
    if x_serazene(1) ~= 0
        rada = 'Na papír opište vypsanou hodnotu. Koeficienty, které ji dávají, skript vypíše, když všechny uzly i x_cil posunete tak, aby první uzel byl 0.';
    end
    W = [W, sprintf('  POZOR: Vypsané koeficienty dávají v bodě x = %s hodnotu %s místo %s. %s\n', c(x_cil), c(z_vypsanych), c(hodnota), rada)];
end
if polynomem
    V = [V, sprintf('  p(x) = %s\n  koeficienty a_0, ..., a_%d: %s\n', zapis(a_pol), n, seznam(a_pol))];
    hodnota_text = sprintf('  p(%s) = %s\n', c(x_cil), c(hodnota));
    P = [P, sprintf('\n     Vandermondova matice, Lagrangeův tvar i Newtonův tvar dávají tentýž polynom,\n     protože %d různými uzly prochází právě jeden polynom stupně nejvýše %d.\n', m, n)];
else
    V = [V, regexprep([useky{:}], '(?m)^     ', '  ')];
    hodnota_text = sprintf('  s(%s) = %s\n', c(x_cil), c(hodnota));
end
if ma_cil
    V = [V, hodnota_text];
end

fprintf('================ VÝSLEDKY ================\n%s', zalom([V, W]));
fprintf('==========================================\n');
fprintf('\n================ POSTUP ==================%s', P);
fprintf('\n================ KONTROLA, NA PAPÍR NEPATŘÍ ================\n');
if ~ma_cil
    fprintf('  Zadání nemá x_cil, proto se porovnává hodnota ve středu uzlů x = %s.\n', c(x_cil));
end
if polynomem
    [p_matlab, ~, posun] = polyfit(x_uzly, y_uzly, n);
    kontrola = polyval(p_matlab, x_cil, [], posun);
    fprintf('  Funkce MATLABu polyfit a polyval dávají p(%s) = %s.\n', c(x_cil), c(kontrola));
    krivka = {x_sit, p_sit};
elseif je(4)
    % Stejný splajn se spočítá druhým způsobem, ze soustavy pro druhé derivace v uzlech.
    h_s = diff(x_serazene);
    A_m = eye(m);
    r_m = zeros(m, 1);
    for k = 2:n
        A_m(k, k-1:k+1) = [h_s(k - 1), 2*(h_s(k - 1) + h_s(k)), h_s(k)];
        r_m(k) = 6*((y_serazene(k + 1) - y_serazene(k))/h_s(k) - (y_serazene(k) - y_serazene(k - 1))/h_s(k - 1));
    end
    m_s = A_m\r_m;
    t_s = x_cil - x_serazene(usek);
    kontrola = y_serazene(usek) + ((y_serazene(usek + 1) - y_serazene(usek))/h_s(usek) - h_s(usek)*(2*m_s(usek) + m_s(usek + 1))/6)*t_s ...
        + m_s(usek)/2*t_s^2 + (m_s(usek + 1) - m_s(usek))/(6*h_s(usek))*t_s^3;
    fprintf('  Výpočet ze soustavy pro druhé derivace dává s(%s) = %s.\n', c(x_cil), c(kontrola));
    useky_sit = min(max(sum(x_serazene(:) <= x_sit, 1), 1), n);
    krivka = {x_sit, sum(koef(useky_sit, :).*(x_sit(:).^(0:3)), 2)};
else
    kontrola = interp1(x_serazene, y_serazene, x_cil, 'linear', 'extrap');
    fprintf('  Funkce MATLABu interp1 dává s(%s) = %s.\n', c(x_cil), c(kontrola));
    krivka = {x_serazene, y_serazene};
end
fprintf('  Rozdíl proti výsledku skriptu je %.2e.\n', abs(hodnota - kontrola));
if graf
    bod = {x_cil, hodnota};
    if ~ma_cil
        bod = {NaN, NaN};
    end
    figure(2);
    plot(x_uzly, y_uzly, 'ro', bod{:}, 'k*', krivka{:}, 'b-');
    grid on;
    xlabel('x');
    ylabel('y');
end
end


%% ========================================================================
%  ÚLOHA 3: NELINEÁRNÍ ROVNICE
% =========================================================================
function vyres_rovnice(S)
if ~isfield(S, 'f')
    error('Úloha 3: zadejte funkci f.');
end
f = S.f;
tol = volba_nebo(S, 'tol', 1e-6);
mist = volba_nebo(S, 'mist', 6);
metoda = volba_nebo(S, 'metoda', 'auto');
x0 = volba_nebo(S, 'x0', []);
g = volba_nebo(S, 'g', []);
df = volba_nebo(S, 'df', []);
d2f = volba_nebo(S, 'd2f', []);
dg = volba_nebo(S, 'dg', []);
pouzit_syms = volba_nebo(S, 'pouzit_syms', true);
radku = volba_nebo(S, 'radku', Inf);
graf = volba_nebo(S, 'graf', true);
hledat_interval = volba_nebo(S, 'hledat_interval', false);
hledat_od = volba_nebo(S, 'hledat_od', -3);
hledat_do = volba_nebo(S, 'hledat_do', 3);
hledat_krok = volba_nebo(S, 'hledat_krok', 0.5);

c = @(v) cislo(v, mist);
ano_ne = {'ne', 'ano'};
klice = {'puleni', 'newton', 'iterace', 'regula'};
nazvy = struct('puleni', 'metoda půlení intervalu', ...
    'newton', 'Newtonova metoda', ...
    'iterace', 'metoda prosté iterace', ...
    'regula', 'metoda regula falsi');
if ~any(strcmp(metoda, [{'auto'}, klice]))
    error('Úloha 3: neznámá metoda ''%s''. Zadejte ''auto'', ''puleni'', ''newton'', ''iterace'' nebo ''regula''.', metoda);
end

if isequal(hledat_interval, true)
    if ~(hledat_od < hledat_do) || ~(hledat_krok > 0)
        error('Úloha 3: pro hledání intervalu musí platit hledat_od < hledat_do a hledat_krok > 0.');
    end
    x_h = hledat_od:hledat_krok:hledat_do;
    if x_h(end) < hledat_do - 1e-9*hledat_krok
        x_h(end + 1) = hledat_do;
    end
    f_h = arrayfun(f, x_h);
    platne = imag(f_h) == 0 & isfinite(f_h);
    f_h_tab = real(f_h);
    f_h_tab(~platne) = NaN;
    zmeny = find(platne(1:end-1) & platne(2:end) & f_h_tab(1:end-1).*f_h_tab(2:end) < 0);
    radky = [arrayfun(@(k) sprintf('  Funkce mění znaménko v intervalu <%s, %s>.\n', c(x_h(k)), c(x_h(k + 1))), zmeny, 'UniformOutput', false), ...
        arrayfun(@(t) sprintf('  Bod x = %s je kořen, protože f(x) = 0.\n', c(t)), x_h(platne & f_h_tab == 0), 'UniformOutput', false)];
    fprintf('================ HLEDÁNÍ INTERVALU ================\n');
    fprintf('  Sloupce jsou x a f(x).\n%s', matice([x_h(:), f_h_tab(:)], c, '  '));
    if ~all(platne)
        fprintf('  V řádku s prázdným polem nemá f reálnou konečnou hodnotu. Změna znaménka přes takový bod se nepočítá.\n');
    end
    fprintf('%s', pozor_zadani(x_h, mist));
    fprintf('%s', radky{:});
    if isempty(radky) && all(platne)
        fprintf('  Funkce v tabulce nemění znaménko. Zmenšete hledat_krok nebo změňte hledat_od a hledat_do.\n');
    elseif isempty(radky)
        fprintf('  Mezi sousedními hodnotami v tabulce se znaménko nemění. Zmenšete hledat_krok nebo změňte hledat_od a hledat_do.\n');
    end
    fprintf('  Vyberte interval, zapište ho do a a b a smažte hledat_interval = true.\n');
    if graf
        x_graf = linspace(hledat_od, hledat_do, 601);
        f_graf = arrayfun(f, x_graf);
        f_graf(imag(f_graf) ~= 0) = NaN;
        figure(3);
        plot(x_graf, real(f_graf), 'b-', x_graf, 0*x_graf, 'k-');
        grid on;
        xlabel('x');
        ylabel('f(x)');
    end
    return;
end

if ~isfield(S, 'a') || ~isfield(S, 'b')
    error('Úloha 3: zadejte interval a, b (nebo nastavte hledat_interval = true).');
end
a = S.a;
b = S.b;
if ~(a < b)
    error('Úloha 3: levý krajní bod a musí být menší než pravý krajní bod b.');
end
if ~(tol > 0)
    error('Úloha 3: přesnost tol musí být kladná. Desetinná čísla pište s tečkou, například 0.5e-4.');
end

% W sbírá řádky POZOR. W_derivace sbírá řádky o zadaných derivacích, které se vypíšou,
% jen když výsledek není pól. U pólu numerická derivace neplatí.
W = '';
W_derivace = '';
if isempty(g)
    dg = [];
end
if pouzit_syms && ~isempty(ver('symbolic')) && license('test', 'Symbolic_Toolbox')
    xs = sym('x');
    df_sym = simplify(diff(f(xs), xs, 1));
    d2f_sym = simplify(diff(f(xs), xs, 2));
    df = matlabFunction(df_sym, 'Vars', xs);
    d2f = matlabFunction(d2f_sym, 'Vars', xs);
    df_text = char(df_sym);
    d2f_text = char(d2f_sym);
    if ~isempty(g)
        dg_sym = simplify(diff(g(xs), xs, 1));
        dg = matlabFunction(dg_sym, 'Vars', xs);
        dg_text = char(dg_sym);
    end
else
    % Zadaný vzorec derivace se porovná s numerickou derivací, aby se odhalil překlep.
    x_k = linspace(a + 2e-3, b - 2e-3, 101);
    kontroly = {'f''', df, @(x) (f(x + 1e-5) - f(x - 1e-5))/2e-5
        'f''''', d2f, @(x) (f(x + 1e-3) - 2*f(x) + f(x - 1e-3))/1e-6
        'g''', dg, @(x) (g(x + 1e-5) - g(x - 1e-5))/2e-5};
    texty = {'', '', ''};
    varovani = {'', '', ''};
    for r = find(~cellfun(@isempty, kontroly(:, 2))).'
        texty{r} = predpis(kontroly{r, 2});
        if (b - a) > 4e-3
            vzorec = arrayfun(kontroly{r, 2}, x_k);
            odchylka = max(abs(vzorec - arrayfun(kontroly{r, 3}, x_k)));
            if odchylka > 1e-2*max(1, max(abs(vzorec)))
                varovani{r} = sprintf('  POZOR: Zadaná derivace %s se od numerické derivace liší až o %s. Zkontrolujte její vzorec.\n', kontroly{r, 1}, c(odchylka));
            end
        end
    end
    [df_text, d2f_text, dg_text] = texty{:};
    W_derivace = [varovani{:}];
end

if tol*(1 + 1e-12) < 0.5*10^(-mist)
    W = [W, sprintf('  POZOR: Výpis s mist = %d zaokrouhluje hruběji, než je přesnost %g. Nastavte větší mist.\n', mist, tol)];
end
if tol >= 1
    W = [W, sprintf('  POZOR: Přesnost tol = %g je neobvykle velká. Přesnost na p desetinných míst se zadává jako tol = 0.5*10^(-p).\n', tol)];
end
W = [W, pozor_zadani([a, b, x0], mist)];
fa = f(a);
fb = f(b);
if ~all(isfinite([fa, fb]) & imag([fa, fb]) == 0)
    error('Úloha 3: funkce f nemá v krajním bodě intervalu reálnou konečnou hodnotu.');
end
if fa == 0 || fb == 0
    koren_kraj = a;
    if fb == 0
        koren_kraj = b;
    end
    error('Úloha 3: krajní bod x = %s je už přesným kořenem, protože f(%s) = 0.', c(koren_kraj), c(koren_kraj));
end
bolzano = fa*fb < 0;
x_sit = linspace(a, b, 2001);
f_sit = arrayfun(f, x_sit);
f_realna = all(isfinite(f_sit) & imag(f_sit) == 0);
if ~f_realna
    W = [W, sprintf('  POZOR: Funkce f nemá na <%s, %s> všude reálné konečné hodnoty. Není tam spojitá, takže Bolzanova věta neplatí. Zvolte jiný interval.\n', c(a), c(b))];
end
% Chybějící g se sestrojí podle řešeného příkladu ze cvičení (neliearni_rce.pdf, strana 5):
% pro 0 < m <= f'(x) <= M je g(x) = x - λ*f(x) s λ = 2/(m + M) kontrakce. Pro záporné f'
% vyjde λ záporné a odvození platí stejně.
g_text = '';
sestrojena = false;
if ~isempty(g)
    g_text = predpis(g);
elseif ~isempty(df)
    df_tmp = arrayfun(df, x_sit);
    if all(isfinite(df_tmp) & imag(df_tmp) == 0)
        df_tmp = dotyk_nuly(df, x_sit, df_tmp);
        m_df = min(df_tmp);
        M_df = max(df_tmp);
        if m_df*M_df > 0
            lambda = 2/(m_df + M_df);
            g = @(x) x - lambda*f(x);
            dg = @(x) 1 - lambda*df(x);
            g_text = sprintf('x - λ*f(x), kde λ = 2/(m + M) = %s', c(lambda));
            dg_text = '1 - λ*f''(x)';
            sestrojena = true;
        end
    end
end
ma_newton = ~isempty(df) && ~isempty(d2f);
ma_iteraci = ~isempty(g) && ~isempty(dg);

% Metoda půlení intervalu končí podle přednášky NUMA_09, když (b_i - a_i)/2 <= tol.
% Když střed splyne s krajním bodem, jsou a_i a b_i sousední čísla s pohyblivou řádovou
% čárkou a interval už půlit nejde.
% Mez tol_p má rezervu na zaokrouhlení, aby výpočet skončil i v kroku, ve kterém se
% (b_i - a_i)/2 rovná tol přesně.
tol_p = tol*(1 + 1e-12);
T_p = zeros(0, 6);
puleni_ok = false;
if bolzano
    a_i = a;
    b_i = b;
    i = 0;
    while true
        x_i = (a_i + b_i)/2;
        fx = f(x_i);
        T_p(i + 1, :) = [i, a_i, b_i, x_i, fx, (b_i - a_i)/2];
        puleni_ok = (b_i - a_i)/2 <= tol_p || fx == 0;
        if puleni_ok || x_i == a_i || x_i == b_i
            break;
        end
        if f(a_i)*fx < 0
            b_i = x_i;
        else
            a_i = x_i;
        end
        i = i + 1;
    end
end

% Metoda regula falsi končí, když se dvě po sobě jdoucí aproximace liší nejvýše o tol.
% Soubor regula.m ze cvičení hlídá délku intervalu b - a. Ta u této metody podle skript
% Z_texty/NUM.pdf (strana 84 souboru) k nule nekonverguje.
T_r = zeros(0, 6);
regula_ok = false;
if bolzano
    a_i = a;
    b_i = b;
    i = 0;
    x_minule = NaN;
    while i < 200
        x_i = (a_i*f(b_i) - b_i*f(a_i))/(f(b_i) - f(a_i));
        fx = f(x_i);
        T_r(i + 1, :) = [i, a_i, b_i, x_i, fx, abs(x_i - x_minule)];
        regula_ok = abs(x_i - x_minule) <= tol || fx == 0;
        if regula_ok
            break;
        end
        if f(a_i)*fx < 0
            b_i = x_i;
        else
            a_i = x_i;
        end
        x_minule = x_i;
        i = i + 1;
    end
end

% Newtonova metoda a prostá iterace končí jako funkce mynewton.m a myiterace.m ze
% cvičení, když se dvě po sobě jdoucí aproximace liší nejvýše o tol.
T_n = zeros(0, 5);
newton_ok = false;
fourier = false;
df_real = false;
d2f_real = false;
if ma_newton
    df_s = arrayfun(df, x_sit);
    d2f_s = arrayfun(d2f, x_sit);
    df_real = all(isfinite(df_s) & imag(df_s) == 0);
    d2f_real = all(isfinite(d2f_s) & imag(d2f_s) == 0);
    if df_real
        df_s = dotyk_nuly(df, x_sit, df_s);
    end
    df_ok = df_real && min(df_s)*max(df_s) > 0;
    d2f_ok = d2f_real && min(d2f_s)*max(d2f_s) >= 0;
    x0_n = x0;
    if isempty(x0_n)
        % Počáteční aproximace je krajní bod, ve kterém f(x_0)*f''(x_0) > 0.
        x0_n = b;
        d2fa = d2f(a);
        if isfinite(d2fa) && imag(d2fa) == 0 && fa*d2fa > 0
            x0_n = a;
        end
    end
    fx0 = f(x0_n);
    d2fx0 = d2f(x0_n);
    x0_ok = x0_n >= a && x0_n <= b && isfinite(fx0) && imag(fx0) == 0 && isfinite(d2fx0) && imag(d2fx0) == 0 && fx0*d2fx0 > 0;
    fourier = bolzano && df_ok && d2f_ok && x0_ok;
    x_i = x0_n;
    T_n(1, :) = [0, x_i, fx0, df(x_i), NaN];
    i = 0;
    rozdil = Inf;
    while rozdil > tol && i < 100
        fx = f(x_i);
        dfx = df(x_i);
        if ~isfinite(fx) || ~isfinite(dfx) || imag(fx) ~= 0 || imag(dfx) ~= 0 || dfx == 0
            break;
        end
        x_nove = x_i - fx/dfx;
        if ~isfinite(x_nove) || imag(x_nove) ~= 0
            break;
        end
        rozdil = abs(x_nove - x_i);
        x_i = x_nove;
        i = i + 1;
        T_n(i + 1, :) = [i, x_i, f(x_i), df(x_i), rozdil];
    end
    newton_ok = rozdil <= tol;
end

T_i = zeros(0, 3);
iterace_ok = false;
kontrakce = false;
g_real = false;
dg_real = false;
g_nesedi = false;
q = NaN;
g_klesa = false;
if ma_iteraci
    g_s = arrayfun(g, x_sit);
    dg_s = arrayfun(dg, x_sit);
    g_real = all(isfinite(g_s) & imag(g_s) == 0);
    dg_real = all(isfinite(dg_s) & imag(dg_s) == 0);
    if g_real && dg_real
        q = max(abs(dg_s));
        g_klesa = max(dg_s) <= 0;
        do_sebe = min(g_s) >= a && max(g_s) <= b;
    else
        q = NaN;
        do_sebe = false;
    end
    x0_i = x0;
    if isempty(x0_i)
        x0_i = (a + b)/2;
    end
    kontrakce = do_sebe && q < 1 && x0_i >= a && x0_i <= b;
    x_i = x0_i;
    T_i(1, :) = [0, x_i, NaN];
    i = 0;
    rozdil = Inf;
    while rozdil > tol && i < 500
        x_nove = g(x_i);
        if ~isfinite(x_nove) || imag(x_nove) ~= 0
            break;
        end
        rozdil = abs(x_nove - x_i);
        x_i = x_nove;
        i = i + 1;
        T_i(i + 1, :) = [i, x_i, rozdil];
    end
    % Zkontroluje, že uživatelem zadaná funkce g skutečně řeší rovnici f(x) = 0.
    f_meritko = max([1, max(abs(f_sit(isfinite(f_sit) & imag(f_sit) == 0)))]);
    if rozdil <= tol && ~sestrojena && (~isfinite(f(x_i)) || imag(f(x_i)) ~= 0 || abs(f(x_i)) > max(1e-3, 1e3*tol)*f_meritko)
        g_nesedi = true;
    else
        iterace_ok = rozdil <= tol;
    end
end

% Platí první splněné pravidlo. Věty o konvergenci jsou z přednášky NUMA_09. Pořadí
% pravidel se opírá o skripta Z_texty/NUM.pdf (strany 79 až 84 souboru): Newtonova metoda
% konverguje kvadraticky, metoda půlení intervalu pomalu a metoda regula falsi jen
% lineárně, proto ji 'auto' nevybírá.
% Pro q = max |g'(x)| a pevný bod s plyne z |x_i - s| <= q*|x_(i-1) - s| odhad
% |x_i - s| <= q/(1 - q)*|x_i - x_(i-1)|. Pravidlo |x_i - x_(i-1)| <= tol proto zaručí
% chybu nejvýš tol pro q <= 0.5. Při větším q volí 'auto' metodu půlení intervalu.
% Když je g'(x) <= 0 na celém intervalu, má x_i - s opačné znaménko než x_(i-1) - s, takže
% kořen leží mezi x_(i-1) a x_i a |x_i - s| <= |x_i - x_(i-1)| platí pro každé q < 1.
% Mez 0.5 se pak nepoužije. Odhad ani tato úvaha nejsou z podkladů předmětu a mez 0.5 je
% volba autora skriptu.
% Počet kroků je počet vypočtených aproximací, jak ho vracejí funkce ze cvičení puleni.m,
% regula.m, mynewton.m a myiterace.m. Metoda půlení intervalu a metoda regula falsi
% počítají už x_0, Newtonova metoda a prostá iterace začínají zadaným x_0.
pocty_kroku = [size(T_p, 1), size(T_n, 1) - 1, size(T_i, 1) - 1, size(T_r, 1)];
kroky_p = pocty_kroku(1);
pravidla = {
    ~strcmp(metoda, 'auto'), metoda, ...
        'Metodu jmenuje zadání.'
    fourier && newton_ok, 'newton', ...
        sprintf('Na <%s, %s> platí Fourierovy podmínky, takže Newtonova metoda konverguje. Počet kroků Newtonovy metody je %d, metody půlení intervalu %d.', c(a), c(b), pocty_kroku(2), kroky_p)
    kontrakce && iterace_ok && pocty_kroku(3) < kroky_p && q > 0.5 && ~g_klesa, 'puleni', ...
        sprintf('Fourierovy podmínky Newtonovy metody na <%s, %s> neplatí nebo chybí derivace. Metoda prosté iterace konverguje, ale max |g''(x)| = %s je větší než 0.5 a pravidlo |x_i - x_(i-1)| <= tol pak přesnost nezaručuje. Metoda půlení intervalu konverguje vždy, když je f na <a, b> spojitá a f(a)*f(b) < 0.', c(a), c(b), c(max(ceil(q*10^mist*(1 - 4*eps)), floor(0.5*10^mist) + 1)/10^mist))
    kontrakce && iterace_ok && pocty_kroku(3) < kroky_p, 'iterace', ...
        sprintf('Fourierovy podmínky Newtonovy metody na <%s, %s> neplatí nebo chybí derivace. Funkce g zobrazuje interval do sebe a max |g''(x)| < 1, takže metoda prosté iterace konverguje.%s Počet kroků metody prosté iterace je %d, metody půlení intervalu %d.', c(a), c(b), ...
            repmat(' Protože g''(x) <= 0, leží kořen mezi dvěma po sobě jdoucími aproximacemi a pravidlo |x_i - x_(i-1)| <= tol zaručuje chybu nejvýš tol.', 1, g_klesa && q > 0.5), pocty_kroku(3), kroky_p)
    true, 'puleni', ...
        sprintf('Fourierovy podmínky Newtonovy metody na <%s, %s> neplatí nebo chybí derivace. Metoda půlení intervalu konverguje vždy, když je f na <a, b> spojitá a f(a)*f(b) < 0.', c(a), c(b))
    };
prvni = find([pravidla{:, 1}], 1);
volba = pravidla{prvni, 2};
duvod = pravidla{prvni, 3};
je = strcmp(volba, klice);
if ~bolzano && ~je(3)
    error('Úloha 3: f(a) = %s a f(b) = %s nemají opačná znaménka. Zvolte jiný interval. S hledat_interval = true ho skript pomůže najít.', c(fa), c(fb));
end
if je(2) && ~ma_newton
    error('Úloha 3: Newtonova metoda potřebuje první a druhou derivaci f. Zadejte df a d2f.');
end
if je(3) && ~ma_iteraci
    error('Úloha 3: prostá iterace potřebuje funkci g a její derivaci. Zadejte g a dg. Bez g stačí první derivace f, která na intervalu nemění znaménko.');
end
tabulky = {T_p, T_n, T_i, T_r};
T = tabulky{je};
dosahly = [puleni_ok, newton_ok, iterace_ok, regula_ok];
hotovo = dosahly(je);
koren = T(end, 2 + 2*(je(1) || je(4)));
% U kořene spojité funkce je |f(x)| malé. K bodu, kde f mění znaménko skokem, konvergují
% metoda půlení intervalu i metoda regula falsi stejně jako ke kořeni.
fk = f(koren);
pol = hotovo && abs(fk) > max(abs(fa), abs(fb));
if ~pol
    W = [W_derivace, W];
end
% Výsledek se zapisuje jako v řešených příkladech ze cvičení (neliearni_rce.pdf).
% Zaokrouhlení výsledku se přičítá k poslednímu rozdílu metody, tedy k (b_i - a_i)/2 nebo
% |x_i - x_(i-1)|. Kořen se proto vypíše s tolika desetinnými místy, aby součet obou
% nepřekročil tol.
sloupec = [6, 5, 3, 6];
rozdil_metody = T(end, sloupec(je))*(fk ~= 0);
mist_x = mist;
while mist_x < 15 && abs(round(koren, mist_x) - koren) > tol_p - rozdil_metody
    mist_x = mist_x + 1;
end

% V sbírá řádky bloku VÝSLEDKY a P řádky bloku POSTUP.
V = sprintf('  rovnice f(x) = 0, kde f(x) = %s\n  interval <%s, %s>, přesnost %g\n  metoda: %s\n  důvod: %s\n', predpis(f), c(a), c(b), tol, nazvy.(volba), duvod);
P = sprintf('\n1) Existence kořene\n     f(a) = f(%s) = %s\n     f(b) = f(%s) = %s\n', c(a), c(fa), c(b), c(fb));
if bolzano && ~f_realna
    P = [P, sprintf('     f(a)*f(b) = %s < 0, ale funkce f nemá na <%s, %s> všude reálné konečné hodnoty.\n     Není tam spojitá, takže Bolzanova věta existenci kořene nezaručuje.\n', c(fa*fb), c(a), c(b))];
elseif bolzano && pol
    P = [P, sprintf('     f(a)*f(b) = %s < 0\n     V bodě %s je ale |f(x)| = %s, víc než v obou krajních bodech.\n     Funkce f tam nejspíš není spojitá, takže Bolzanovu větu nelze použít.\n', c(fa*fb), c(koren), c(abs(fk)))];
elseif bolzano
    P = [P, sprintf('     f(a)*f(b) = %s < 0\n     Funkce f je na <%s, %s> spojitá a v krajních bodech má opačná znaménka, takže podle\n     Bolzanovy věty leží v intervalu (%s, %s) kořen.\n', c(fa*fb), c(a), c(b), c(a), c(b))];
else
    P = [P, sprintf('     f(a)*f(b) = %s není záporné, takže Bolzanova věta existenci kořene nezaručuje.\n', c(fa*fb))];
end

if je(1)
    if ~hotovo
        W = [W, sprintf('  POZOR: Přesnost %g je menší než vzdálenost sousedních čísel s pohyblivou řádovou čárkou u kořene. Zvolte větší tol.\n', tol)];
    end
    predem = log2((b - a)/tol) - 1;
    P = [P, sprintf('\n2) Předpis metody půlení intervalu\n     x_i = (a_i + b_i)/2, a_0 = %s, b_0 = %s\n     Je-li f(x_i)*f(a_i) < 0, je a_(i+1) = a_i a b_(i+1) = x_i.\n     Je-li f(x_i)*f(b_i) < 0, je a_(i+1) = x_i a b_(i+1) = b_i.\n     Výpočet končí, když (b_i - a_i)/2 <= %g.\n', c(a), c(b), tol)];
    i_predem = max(ceil(log2((b - a)/tol_p) - 1), 0);
    P = [P, sprintf('\n3) Počet kroků předem\n     i >= log2((b_0 - a_0)/%g) - 1 = %s, tedy i = %d\n     Počet kroků je i + 1 = %d, protože první krok počítá x_0.\n', tol, c(predem), i_predem, i_predem + 1)];
    P = [P, sprintf('\n4) Tabulka kroků\n     Sloupce jsou i, a_i, b_i, x_i, f(x_i) a (b_i - a_i)/2.\n%s', zkrat(matice(T, c, '     '), radku))];
    if T(end, 5) == 0
        P = [P, sprintf('\n5) Výsledek\n     f(x_%d) = 0, kořen je přesný.\n     x = x_%d = %s\n', T(end, 1), T(end, 1), c(T(end, 4)))];
    elseif hotovo
        P = [P, sprintf('\n5) Výsledek\n     (b_%d - a_%d)/2 = %s <= %g\n     x ~ x_%d = %s\n', T(end, 1), T(end, 1), c(T(end, 6)), tol, T(end, 1), cislo(koren, mist_x))];
    else
        P = [P, sprintf('\n5) Výsledek\n     Přesnost %g nebyla dosažena, protože interval <a_%d, b_%d> už půlit nejde.\n     Poslední aproximace je x_%d = %s.\n', tol, T(end, 1), T(end, 1), T(end, 1), c(T(end, 4)))];
    end
elseif je(2)
    V = [V, sprintf('  počáteční aproximace x_0 = %s\n', c(x0_n))];
    if ~fourier
        W = [W, sprintf('  POZOR: Fourierovy podmínky na <%s, %s> neplatí, takže konvergence Newtonovy metody není zaručená. Zmenšete interval nebo zvolte jinou metodu.\n', c(a), c(b))];
    end
    P = [P, sprintf('\n2) Derivace\n     f''(x) = %s\n     f''''(x) = %s\n', df_text, d2f_text)];
    if df_real && d2f_real
        P = [P, sprintf('\n3) Fourierovy podmínky na <%s, %s>\n     f(a)*f(b) < 0: %s\n     f''(x) nabývá hodnot od %s do %s, je nenulová a nemění znaménko: %s\n     f''''(x) nabývá hodnot od %s do %s a nemění znaménko: %s\n     x_0 = %s leží v <%s, %s> a f(x_0)*f''''(x_0) = %s > 0: %s\n', ...
            c(a), c(b), ano_ne{bolzano + 1}, c(min(df_s)), c(max(df_s)), ano_ne{df_ok + 1}, c(min(d2f_s)), c(max(d2f_s)), ano_ne{d2f_ok + 1}, c(x0_n), c(a), c(b), c(fx0*d2fx0), ano_ne{x0_ok + 1})];
    else
        P = [P, sprintf('\n3) Fourierovy podmínky na <%s, %s>\n     Derivace f'' nebo f'''' není na celém intervalu reálná a konečná.\n', c(a), c(b))];
    end
    P = [P, sprintf('\n4) Předpis Newtonovy metody\n     x_(i+1) = x_i - f(x_i)/f''(x_i), x_0 = %s\n     Výpočet končí, když |x_(i+1) - x_i| <= %g.\n', c(x0_n), tol)];
    P = [P, sprintf('\n5) Tabulka kroků\n     Sloupce jsou i, x_i, f(x_i), f''(x_i) a |x_i - x_(i-1)|.\n%s', zkrat(matice(T, c, '     '), radku))];
    if hotovo
        P = [P, sprintf('\n6) Výsledek\n     |x_%d - x_%d| = %s <= %g\n     x ~ x_%d = %s\n', T(end, 1), T(end, 1) - 1, c(T(end, 5)), tol, T(end, 1), cislo(koren, mist_x))];
    else
        P = [P, sprintf('\n6) Výsledek\n     Přesnost %g nebyla dosažena.\n     Poslední aproximace je x_%d = %s.\n', tol, T(end, 1), c(T(end, 2)))];
    end
elseif je(3)
    V = [V, sprintf('  g(x) = %s\n  počáteční aproximace x_0 = %s\n', g_text, c(x0_i))];
    if ~kontrakce
        W = [W, sprintf('  POZOR: Podmínky konvergence prosté iterace na <%s, %s> neplatí. Zvolte jinou úpravu na tvar x = g(x), jiný interval nebo jinou metodu.\n', c(a), c(b))];
    end
    if ~(g_real && dg_real)
        W = [W, sprintf('  POZOR: Funkce g nebo g'' nemá na <%s, %s> reálné konečné hodnoty. Zkontrolujte úpravu rovnice na tvar x = g(x).\n', c(a), c(b))];
    end
    if g_nesedi
        W = [W, sprintf('  POZOR: Funkce g neřeší rovnici f(x) = 0 (v bodě %s je f(x) = %s). Pokud ji nepotřebujete, nastavte g = [].\n', c(T(end, 2)), c(f(T(end, 2))))];
    end
    P = [P, sprintf('\n2) Úprava rovnice na tvar x = g(x)\n')];
    if sestrojena
        P = [P, sprintf('     f''(x) = %s nabývá na <%s, %s> hodnot od m = %s do M = %s a nemění znaménko.\n', df_text, c(a), c(b), c(m_df), c(M_df))];
    end
    P = [P, sprintf('     g(x) = %s\n     g''(x) = %s\n', g_text, dg_text)];
    if g_real && dg_real
        P = [P, sprintf('\n3) Podmínky konvergence na <%s, %s>\n     g(x) nabývá hodnot od %s do %s, zobrazuje tedy interval do sebe: %s\n     max |g''(x)| = %s < 1: %s\n', c(a), c(b), c(min(g_s)), c(max(g_s)), ano_ne{do_sebe + 1}, c(q), ano_ne{(q < 1) + 1})];
        if x0_i < a || x0_i > b
            P = [P, sprintf('     x_0 = %s neleží v <%s, %s>, takže věta o konvergenci pro tuto počáteční aproximaci neplatí.\n', c(x0_i), c(a), c(b))];
        end
    else
        P = [P, sprintf('\n3) Podmínky konvergence na <%s, %s>\n     Funkce g nebo g'' není na celém intervalu reálná a konečná.\n', c(a), c(b))];
    end
    P = [P, sprintf('\n4) Předpis metody prosté iterace\n     x_(i+1) = g(x_i), x_0 = %s\n     Výpočet končí, když |x_(i+1) - x_i| <= %g.\n', c(x0_i), tol)];
    P = [P, sprintf('\n5) Tabulka kroků\n     Sloupce jsou i, x_i a |x_i - x_(i-1)|.\n%s', zkrat(matice(T, c, '     '), radku))];
    if hotovo
        P = [P, sprintf('\n6) Výsledek\n     |x_%d - x_%d| = %s <= %g\n     x ~ x_%d = %s\n', T(end, 1), T(end, 1) - 1, c(T(end, 3)), tol, T(end, 1), cislo(koren, mist_x))];
    elseif g_nesedi
        P = [P, sprintf('\n6) Výsledek\n     |x_%d - x_%d| = %s <= %g, ale f(x_%d) = %s.\n     Bod x_%d = %s rovnici f(x) = 0 neřeší.\n', T(end, 1), T(end, 1) - 1, c(T(end, 3)), tol, T(end, 1), c(f(T(end, 2))), T(end, 1), c(T(end, 2)))];
    else
        P = [P, sprintf('\n6) Výsledek\n     Přesnost %g nebyla dosažena.\n     Poslední aproximace je x_%d = %s.\n', tol, T(end, 1), c(T(end, 2)))];
    end
else
    P = [P, sprintf('\n2) Předpis metody regula falsi\n     x_i = (a_i*f(b_i) - b_i*f(a_i))/(f(b_i) - f(a_i)), a_0 = %s, b_0 = %s\n     Je-li f(x_i)*f(a_i) < 0, je a_(i+1) = a_i a b_(i+1) = x_i.\n     Je-li f(x_i)*f(b_i) < 0, je a_(i+1) = x_i a b_(i+1) = b_i.\n     Výpočet končí, když |x_i - x_(i-1)| <= %g.\n', c(a), c(b), tol)];
    P = [P, sprintf('\n3) Tabulka kroků\n     Sloupce jsou i, a_i, b_i, x_i, f(x_i) a |x_i - x_(i-1)|.\n%s', zkrat(matice(T, c, '     '), radku))];
    if T(end, 5) == 0
        P = [P, sprintf('\n4) Výsledek\n     f(x_%d) = 0, kořen je přesný.\n     x = x_%d = %s\n', T(end, 1), T(end, 1), c(T(end, 4)))];
    elseif hotovo
        P = [P, sprintf('\n4) Výsledek\n     |x_%d - x_%d| = %s <= %g\n     x ~ x_%d = %s\n', T(end, 1), T(end, 1) - 1, c(T(end, 6)), tol, T(end, 1), cislo(koren, mist_x))];
    else
        P = [P, sprintf('\n4) Výsledek\n     Přesnost %g nebyla dosažena.\n     Poslední aproximace je x_%d = %s.\n', tol, T(end, 1), c(T(end, 4)))];
    end
end
pocet = pocty_kroku(je);
if hotovo && ~pol
    V = [V, sprintf('  kořen x = %s ± %g\n', cislo(koren, mist_x), tol)];
    P = [P, sprintf('     x = %s ± %g\n', cislo(koren, mist_x), tol)];
else
    V = [V, sprintf('  poslední aproximace x = %s\n', c(koren))];
    if pol
        P = [P, sprintf('     Funkce f tam nejspíš není spojitá a bod není kořen.\n')];
    elseif ~(je(3) && g_nesedi)
        W = [W, sprintf('  POZOR: Přesnost %g nebyla dosažena ani po %d krocích.\n', tol, pocet)];
    end
end
if koren < a || koren > b
    W = [W, sprintf('  POZOR: Výsledek %s leží mimo interval <%s, %s>. Není to kořen, který zadání hledá.\n', c(koren), c(a), c(b))];
end
if pol
    W = [W, sprintf('  POZOR: V bodě %s je |f(x)| = %s, víc než v obou krajních bodech intervalu. Funkce f tam nejspíš není spojitá a bod není kořen. Zvolte jiný interval.\n', c(koren), c(abs(fk)))];
end
% Pravidlo |x_i - x_(i-1)| <= tol nezaručuje chybu nejvýš tol (Z_texty/NUM.pdf, strana 80
% souboru). Když f mezi x - tol a x + tol nemění znaménko a |f| je nejmenší na kraji
% tohoto okna, leží kořen mimo okno. Nejmenší |f| uvnitř okna znamená kořen sudé
% násobnosti, u kterého se znaménko nemění, a ten skript nehlásí. U takového kořene je
% ale |f| v okně malé. Když je |f| v celém okně aspoň tisícina menší z hodnot |f(a)|
% a |f(b)|, kořen v okně není. To se stane metodě regula falsi, když je v krajním bodě
% pól, například u x - tg x na <pi, 3*pi/2>.
% Okno má střed ve vypsaném zaokrouhleném výsledku a je o 1 % širší než tol. Kořen přesně
% na kraji okna, jako kořen 1 u výsledku 1.000001 ± 1e-06, tak leží uvnitř okna mezi
% body sítě.
if hotovo && ~pol && ~je(1) && isfinite(fk) && imag(fk) == 0
    f_okno = arrayfun(f, round(koren, mist_x) + (1.01*tol + 4*eps(koren))*linspace(-1, 1, 201));
    [~, k_min] = min(abs(f_okno));
    if all(isfinite(f_okno) & imag(f_okno) == 0) && (all(real(f_okno) > 0) || all(real(f_okno) < 0)) && (any(k_min == [1, 201]) || min(abs(f_okno)) >= 1e-3*min(abs([fa, fb])))
        W = [W, sprintf('  POZOR: Funkce f mezi x - tol a x + tol nemění znaménko, takže kořen leží od výsledku dál, než je přesnost %g. Pravidlo |x_i - x_(i-1)| <= tol takovou chybu nevylučuje. Zvolte menší tol nebo jinou metodu.\n', tol)];
    end
end
% Počty kroků ostatních metod se vypíšou, aby šlo volbu metody zdůvodnit.
% Metoda, která skončila v pólu nebo mimo interval, kořen ze zadání nenašla a do přehledu
% nepatří.
nasly = find(dosahly);
x_metod = arrayfun(@(k) tabulky{k}(end, 2 + 2*(k == 1 || k == 4)), nasly);
nasly = nasly(abs(arrayfun(f, x_metod)) <= max(abs(fa), abs(fb)) & x_metod >= a & x_metod <= b);
prehled = arrayfun(@(k) sprintf('%s %d', nazvy.(klice{k}), pocty_kroku(k)), nasly, 'UniformOutput', false);
if ~any(dosahly)
    prehled = {'přesnosti nedosáhla žádná metoda'};
elseif isempty(prehled)
    prehled = {sprintf('kořen v intervalu <%s, %s> nenašla žádná metoda', c(a), c(b))};
end
V = [V, sprintf('  počet kroků: %d\n  počty kroků všech metod: %s\n', pocet, strjoin(prehled, ', '))];

fprintf('================ VÝSLEDKY ================\n%s', zalom([V, W]));
fprintf('==========================================\n');
fprintf('\n================ POSTUP ==================%s', P);
fprintf('\n================ KONTROLA, NA PAPÍR NEPATŘÍ ================\n');
% Bez změny znaménka startuje fzero z nalezeného bodu a potřebuje tam reálnou konečnou
% hodnotu f.
if bolzano || (isfinite(koren) && isfinite(fk) && imag(fk) == 0)
    if bolzano
        kontrola = fzero(f, [a, b]);
    else
        kontrola = fzero(f, koren, optimset('Display', 'off'));
    end
    if isnan(kontrola)
        fprintf('  Funkce MATLABu fzero nenašla změnu znaménka funkce f, takže výsledek nemá s čím porovnat.\n');
    else
        fprintf('  Funkce MATLABu fzero dává x = %s.\n', c(kontrola));
        fprintf('  Rozdíl proti výsledku skriptu je %.2e.\n', abs(koren - kontrola));
    end
else
    fprintf('  Funkce MATLABu fzero se nespustila, protože f v nalezeném bodě nemá reálnou konečnou hodnotu.\n');
end
if imag(fk) ~= 0
    fprintf('  Hodnota f v nalezeném bodě je %s (není reálná).\n', c(fk));
    fk = NaN;
else
    fprintf('  Hodnota f v nalezeném kořeni je %.2e.\n', fk);
end
if graf
    f_graf = f_sit;
    f_graf(imag(f_graf) ~= 0) = NaN;
    figure(3);
    plot(x_sit, real(f_graf), 'b-', x_sit, 0*x_sit, 'k-', koren, real(fk), 'ro');
    grid on;
    xlabel('x');
    ylabel('f(x)');
end
end


%% ========================================================================
%  POMOCNÉ FUNKCE
% =========================================================================
%% ========================================================================
%  ÚLOHA 4: METODA NEJMENŠÍCH ČTVERCŮ
% =========================================================================
function vyres_mnc(S)
% Postup je z přednášky NUMA_06a: přibližné rovnice A*a ≈ y, normální rovnice
% A'*A*a = A'*y a reziduum r = y - A*a. Body a koeficienty se číslují od 1 jako
% v přednášce.
if ~isfield(S, 'x_uzly') || ~isfield(S, 'y_uzly')
    error('Úloha 4: zadejte x_uzly a y_uzly.');
end
if isfield(S, 'stupen') == isfield(S, 'baze')
    error('Úloha 4: zadejte buď stupen, nebo baze. Například stupen = 1 pro přímku.');
end
x = S.x_uzly(:).';
y = S.y_uzly(:).';
pocet = numel(x);
if numel(y) ~= pocet
    error('Úloha 4: bodů x_i je %d a hodnot y_i %d. Počty se musí rovnat. Desetinná čísla pište s tečkou.', pocet, numel(y));
end
ma_cil = isfield(S, 'x_cil') && ~isempty(S.x_cil);
x_cil = volba_nebo(S, 'x_cil', []);
if ma_cil && ~(isnumeric(x_cil) && isscalar(x_cil) && isreal(x_cil))
    error('Úloha 4: x_cil musí být jedno číslo. Pro další bod spusťte skript znovu.');
end
mist = volba_nebo(S, 'mist', 6);
graf = volba_nebo(S, 'graf', true);
c = @(v) cislo(v, mist);
z = @(v) regexprep(cislo(v, mist), '^(-.*)$', '($1)');
p = @(v) platne(v, mist);
seznam = @(v) strjoin(arrayfun(c, v, 'UniformOutput', false), ', ');
koeficienty = @(v) strjoin(arrayfun(@(j) sprintf('a_%d = %s', j, c(v(j))), 1:numel(v), 'UniformOutput', false), ', ');

% Polynom stupně s je model s funkcemi f_j(x) = x^(j-1), j = 1, ..., s + 1.
if isfield(S, 'baze')
    baze = S.baze(:).';
    nazvy_f = cellfun(@predpis, baze, 'UniformOutput', false);
else
    baze = arrayfun(@(j) @(t) t^(j - 1), 1:S.stupen + 1, 'UniformOutput', false);
    nazvy_f = [{'1', 'x'}, arrayfun(@(j) sprintf('x^%d', j), 2:S.stupen, 'UniformOutput', false)];
    nazvy_f = nazvy_f(1:S.stupen + 1);
end
m = numel(baze);
if m > pocet
    error('Úloha 4: neznámých koeficientů je %d, ale bodů jen %d. Zadejte menší stupen nebo víc bodů.', m, pocet);
end
A = zeros(pocet, m);
for j = 1:m
    A(:, j) = arrayfun(baze{j}, x);
end
if ~all(isfinite(A(:)) & imag(A(:)) == 0)
    [i, j] = find(~isfinite(A) | imag(A) ~= 0, 1);
    error('Úloha 4: f_%d(x) = %s nemá v bodě x = %s reálnou konečnou hodnotu.', j, nazvy_f{j}, c(x(i)));
end
% U polynomu se hodnost zjišťuje s body posunutými o jejich průměr. U letopočtů jsou
% sloupce matice A skoro rovnoběžné a rank by je ohlásil jako závislé.
A_hodnost = A;
if ~isfield(S, 'baze')
    A_hodnost = (x(:) - mean(x)).^(0:m-1);
end
if rank(A_hodnost) < m
    error('Úloha 4: sloupce matice A jsou lineárně závislé, takže normální rovnice nemá jediné řešení. Polynom stupně s potřebuje aspoň s + 1 různých x_i a funkce v baze musí být nezávislé.');
end

% Člen a_j*f_j(x) se zapíše jako číslo a za ním *f_j(x). U f_j(x) = 1 se nepíše nic a složený
% předpis dostane závorky.
cleny = cell(1, m);
for j = 1:m
    if str2double(nazvy_f{j}) == 1
        cleny{j} = '';
    elseif isempty(regexp(nazvy_f{j}, '[+\-*/ ]', 'once'))
        cleny{j} = ['*', nazvy_f{j}];
    else
        cleny{j} = ['*(', nazvy_f{j}, ')'];
    end
end
model = strjoin(arrayfun(@(j) sprintf('a_%d%s', j, cleny{j}), 1:m, 'UniformOutput', false), ' + ');
model_i = regexprep(model, '\<x\>', 'x_i');
radek_A = strjoin(regexprep(nazvy_f, '\<x\>', 'x_i'), ', ');

B = A.'*A;
d = A.'*y(:);
[a, eliminace] = gauss_s_postupem([B, d], mist, false(m, 1));
% Operátor \ řeší přeurčenou soustavu A*a = y přímo, bez normální rovnice, takže ho
% špatná podmíněnost A'*A neovlivní. U bodů daleko od nuly, jako jsou letopočty, ztrácí
% číslice i on, proto polynom počítá s posunutými body x_i - s, kde s je průměr bodů,
% a koeficienty převede zpět k mocninám x.
if isfield(S, 'baze')
    kontrola = A\y(:);
    kontrola_text = 'Operátor \ MATLABu řeší soustavu A*a = y bez normální rovnice a dává';
else
    s = mean(x);
    k_pos = ((x(:) - s).^(0:m-1))\y(:);
    kontrola = k_pos(m);
    for j = m-1:-1:1
        kontrola = conv(kontrola, [1, -s]);
        kontrola(end) = kontrola(end) + k_pos(j);
    end
    kontrola = fliplr(kontrola).';
    kontrola_text = sprintf('Operátor \\ MATLABu řeší bez normální rovnice soustavu s posunutými body x_i - %s a po převodu k mocninám x dává', c(s));
end
% Koeficient je šum a skript ho nahradí nulou, když je člen přesnějšího výpočtu na
% úrovni šumu zaokrouhlení dat a člen z eliminace není větší než jeho chyba proti
% přesnějšímu výpočtu a tento šum.
sloupce = max(abs(A), [], 1).';
sum_dat = 1e3*eps*max(abs(y));
sumove = abs(kontrola).*sloupce <= sum_dat & abs(a).*sloupce <= abs(a - kontrola).*sloupce + sum_dat;
if any(sumove)
    [a, eliminace] = gauss_s_postupem([B, d], mist, sumove);
end
r = y(:) - A*a;
% Složka rezidua, která není větší než chyba, kterou do ní vnáší zaokrouhlení při
% eliminaci, je šum zaokrouhlení. Chybu ukazuje rozdíl koeficientů proti přesnějšímu
% výpočtu.
r(abs(r) <= abs(A*(a - kontrola)) + 1e3*eps*(abs(y(:)) + abs(A)*abs(a))) = 0;
funkce_text = zapis_soucet(a, cleny, c);

if ma_cil
    f_cil = cellfun(@(g) g(x_cil), baze);
    if ~all(isfinite(f_cil) & imag(f_cil) == 0)
        j = find(~isfinite(f_cil) | imag(f_cil) ~= 0, 1);
        error('Úloha 4: f_%d(x) = %s nemá v bodě x_cil = %s reálnou konečnou hodnotu.', j, nazvy_f{j}, c(x_cil));
    end
end

% V sbírá řádky bloku VÝSLEDKY, W řádky POZOR a P řádky bloku POSTUP.
V = sprintf('  metoda nejmenších čtverců\n  body x_1, ..., x_%d: %s\n  hodnoty y_1, ..., y_%d: %s\n  model: y = %s\n  y(x) = %s\n  koeficienty: %s\n', ...
    pocet, seznam(x), pocet, seznam(y), model, funkce_text, koeficienty(a));
W = pozor_zadani([x, y, x_cil], mist);
% Koeficient se hlásí, když se vypsaný liší od vypsaného přesnějšího a rozdíl není jen
% šum zaokrouhlení menší než tisícina jednotky posledního místa.
if ~isequal(arrayfun(c, a, 'UniformOutput', false), arrayfun(c, kontrola, 'UniformOutput', false)) && max(abs(a - kontrola)) > 1e-3*10^(-mist)
    presnejsi = koeficienty(kontrola);
    if ma_cil
        presnejsi = sprintf('%s, y(%s) = %s', presnejsi, c(x_cil), c(f_cil*kontrola));
    end
    W = [W, sprintf('  POZOR: Normální rovnice je špatně podmíněná, cond(A''*A) = %.4g, a koeficienty z Gaussovy eliminace se od přesnějšího výpočtu liší už ve vypsaných místech. Přesnější výpočet bez normální rovnice dává %s a reziduum ||r|| = %s.\n', cond(B), presnejsi, c(norm(y(:) - A*kontrola)))];
end
P = [zalom(sprintf('\n1) Přibližné rovnice\n     Hledá se y = %s. Každý bod dává rovnici %s ≈ y_i,\n     která platí jen přibližně. Maticově A*a ≈ y, kde řádek i matice A je %s.\n     Vpravo je sloupec y:\n', ...
    model, model_i, radek_A)), matice([A, y(:)], p, '     ')];
if isfield(S, 'baze')
    soucty = '     Prvek v řádku j a sloupci k je součet f_j(x_i)*f_k(x_i) přes všechny body,\n     prvek j vpravo je součet f_j(x_i)*y_i.\n';
else
    soucty = '     Prvek v řádku j a sloupci k je součet x_i^(j+k-2) přes všechny body,\n     prvek j vpravo je součet x_i^(j-1)*y_i.\n';
end
P = [P, sprintf(['\n2) Normální rovnice A''*A*a = A''*y\n', soucty, '     Vlevo je matice A''*A, vpravo sloupec A''*y:\n%s     Číslo podmíněnosti cond(A''*A) = %.4g.\n'], matice([B, d], p, '     '), cond(B))];
radky = arrayfun(@(j) sprintf('     a_%d = %s\n', j, c(a(j))), 1:m, 'UniformOutput', false);
P = [P, sprintf('\n3) Řešení normální rovnice Gaussovou eliminací s částečnou pivotací\n%s', eliminace), radky{:}, sprintf('     y(x) = %s\n', funkce_text)];
krok = 3;
if ma_cil
    hodnota = f_cil*a;
    dosazeni = strjoin(arrayfun(@(j) [z(a(j)), repmat(['*', z(f_cil(j))], 1, double(~isempty(cleny{j})))], 1:m, 'UniformOutput', false), ' + ');
    V = [V, sprintf('  y(%s) = %s\n', c(x_cil), c(hodnota))];
    krok = krok + 1;
    P = [P, zalom(sprintf('\n%d) Hodnota v bodě x = %s\n     y(%s) = %s = %s\n', krok, c(x_cil), c(x_cil), dosazeni, c(hodnota)))];
end
V = [V, sprintf('  reziduum ||r|| = %s\n', c(norm(r)))];
krok = krok + 1;
P = [P, zalom(sprintf('\n%d) Reziduum\n     r = y - A*a má složky r_i = y_i - y(x_i):\n     %s\n     ||r|| = sqrt(r_1^2 + ... + r_%d^2) = %s\n', krok, seznam(r.'), pocet, c(norm(r))))];

fprintf('================ VÝSLEDKY ================\n%s', zalom([V, W]));
fprintf('==========================================\n');
fprintf('\n================ POSTUP ==================%s', P);
fprintf('\n================ KONTROLA, NA PAPÍR NEPATŘÍ ================\n');
fprintf('  %s %s.\n', kontrola_text, koeficienty(kontrola));
fprintf('  Největší rozdíl koeficientů proti výsledku skriptu je %.2e.\n', max(abs(kontrola - a)));
if graf
    x_sit = linspace(min([x, x_cil]), max([x, x_cil]), 401);
    y_sit = zeros(size(x_sit));
    for j = 1:m
        y_sit = y_sit + a(j)*arrayfun(baze{j}, x_sit);
    end
    bod = {NaN, NaN};
    if ma_cil
        bod = {x_cil, hodnota};
    end
    figure(4);
    plot(x, y, 'ro', x_sit, y_sit, 'b-', bod{:}, 'k*');
    grid on;
    xlabel('x');
    ylabel('y');
end
end

function [x, text] = gauss_s_postupem(G, mist, nuly)
% GAUSS_S_POSTUPEM řeší soustavu s rozšířenou maticí G Gaussovou eliminací s částečnou
% pivotací, jako funkce gauss.m ze cvičení cv06_spline_mnc, a vrátí řešení i text postupu.
% Neznámou j, pro kterou je nuly(j) true, zapíše jako 0, protože její vypočtená hodnota
% je jen šum zaokrouhlení.
% Pivotem je v každém sloupci prvek s největší absolutní hodnotou, protože malý pivot
% zvětšuje zaokrouhlovací chybu.
c = @(v) platne(v, mist);
z = @(v) regexprep(platne(v, mist), '^(-.*)$', '($1)');
m = size(G, 1);
kroky = cell(1, m - 1);
for k = 1:m-1
    [~, p] = max(abs(G(k:m, k)));
    p = p + k - 1;
    if p ~= k
        G([k, p], :) = G([p, k], :);
        pivot = sprintf('     Sloupec %d: výměna řádků %d a %d, pivot je %s.\n', k, k, p, c(G(k, k)));
    else
        pivot = sprintf('     Sloupec %d: pivot je %s.\n', k, c(G(k, k)));
    end
    l = G(k+1:m, k)/G(k, k);
    nasobky = arrayfun(@(i) sprintf('       řádek %d - l_%d%d*řádek %d, multiplikátor l_%d%d = %s/%s = %s\n', i, i, k, k, i, k, z(G(i, k)), z(G(k, k)), c(l(i - k))), k+1:m, 'UniformOutput', false);
    G(k+1:m, :) = G(k+1:m, :) - l*G(k, :);
    G(k+1:m, k) = 0;
    kroky{k} = [zalom([pivot, nasobky{:}]), matice(G, c, '       ')];
end
x = zeros(m, 1);
radky = cell(1, m);
for j = m:-1:1
    if ~nuly(j)
        x(j) = (G(j, m + 1) - G(j, j+1:m)*x(j+1:m, 1))/G(j, j);
    end
    odecet = strjoin(arrayfun(@(k) sprintf(' - %s*%s', z(G(j, k)), z(x(k))), j+1:m, 'UniformOutput', false), '');
    citatel = z(G(j, m + 1));
    if j < m
        citatel = ['(', c(G(j, m + 1)), odecet, ')'];
    end
    radky{m + 1 - j} = sprintf('       a_%d = %s/%s = %s\n', j, citatel, z(G(j, j)), c(x(j)));
end
prima = sprintf('     Přímý chod. Rozšířená matice je [A''*A | A''*y].\n');
if m == 1
    prima = sprintf('     Soustava je jediná rovnice, takže přímý chod nic nemění.\n');
end
text = [prima, kroky{:}, sprintf('     Zpětná substituce.\n'), zalom([radky{:}])];
end

function text = zapis_soucet(koef, cleny, c)
% ZAPIS_SOUCET zapíše součet koef(1)cleny{1} + koef(2)cleny{2} + ... a znaménko plus před
% záporným číslem změní na minus.
text = regexprep(strjoin(arrayfun(@(k) [c(koef(k)), cleny{k}], 1:numel(koef), 'UniformOutput', false), ' + '), '\+ -', '- ');
end

function x = vyres_soustavu(A, b)
% VYRES_SOUSTAVU vyřeší soustavu A*x = b bez varování MATLABu o téměř singulární matici.
% Takovou matici hlásí skript vlastním řádkem POZOR.
stav = [warning('off', 'MATLAB:nearlySingularMatrix'), warning('off', 'MATLAB:singularMatrix')];
x = A\b;
warning(stav);
end

function v = dotyk_nuly(fun, x, v)
% DOTYK_NULY hledá mezi sousedy bodu sítě s nejmenším |fun(x)| ještě menší hodnotu. Když
% je proti největší hodnotě na úrovni nuly a zároveň mnohem menší než hodnota na síti,
% zapíše do v nulu. Nulu, které se funkce jen dotkne a nezmění v ní znaménko, síť sama
% mine. Malá hodnota na kraji intervalu, jako u f'(x) = 24*exp(24*x) v bodě 0, nulou není.
[~, k] = min(abs(v));
[~, nejmensi] = zpresni(@(t) abs(fun(t)), x, k);
if nejmensi <= 1e-10*max(abs(v)) && nejmensi <= 1e-3*abs(v(k))
    v(k) = 0;
end
end

function [t, hodnota] = zpresni(fun, x, k)
% ZPRESNI hledá minimum funkce fun mezi sousedy bodu sítě x(k).
[t, hodnota] = fminbnd(fun, x(max(k - 1, 1)), x(min(k + 1, end)), optimset('TolX', 1e-12*max(1, abs(x(k))), 'Display', 'off'));
end

function val = volba_nebo(S, pole, vychozi)
if isfield(S, pole)
    val = S.(pole);
else
    val = vychozi;
end
end

function text = predpis(h)
% PREDPIS vrátí předpis funkce h jako text bez hlavičky @(x). Funkci zapsanou v jiné
% proměnné přepíše do proměnné x, protože výpis všude píše f(x).
text = func2str(h);
casti = regexp(text, '^@\((\w+)\)\s*(.*)$', 'tokens', 'once');
if ~isempty(casti)
    text = regexprep(casti{2}, ['\<', casti{1}, '\>'], 'x');
end
end

function text = cislo(v, mist)
% CISLO zapíše číslo v na mist desetinných míst a vynechá koncové nuly.
% Nenulové číslo menší než 10^(-mist) zapíše s exponentem, aby se nevypsalo jako 0.
% S exponentem a mist desetinnými místy zapíše i číslo od 10^10 výš, které by jinak mělo
% desítky číslic.
% Komplexní číslo zapíše ve tvaru a + bi nebo a - bi.
% Číslo přesně v polovině zaokrouhlí od nuly jako při ručním výpočtu, například 0.0078125
% na 0.007813. Samotné sprintf by ho zaokrouhlilo k sudé číslici. Polovinu pozná podle
% toho, že v*10^mist má přesně půlku za desetinnou čárkou, což u středů intervalů metody
% půlení nastává často.
% Přičtení nuly změní zápornou nulu na nulu.
if imag(v) ~= 0
    znamenko = '+';
    if imag(v) < 0
        znamenko = '-';
    end
    text = sprintf('%s %s %si', cislo(real(v), mist), znamenko, cislo(abs(imag(v)), mist));
    return;
end
if v ~= 0 && abs(v) < 10^(-mist)
    text = sprintf('%.2e', v);
elseif abs(v) >= 1e10
    text = sprintf('%.*e', mist, v);
else
    t = v*10^mist;
    if abs(t - fix(t)) == 0.5
        v = (fix(t) + sign(t))/10^mist;
    end
    text = sprintf('%.*f', mist, v + 0);
    if contains(text, '.')
        text = regexprep(regexprep(text, '0+$', ''), '\.$', '');
    end
end
end

function text = platne(v, mist)
% PLATNE zapíše číslo v pro řádky eliminace, které se mají dát přepočítat z vypsaných
% čísel. Číslo menší než 1 dostane mist platných číslic místo mist desetinných míst.
% Číslo od 10^10 výš se vypíše bez exponentu s nejvýš 15 platnými číslicemi, protože
% víc jich číslo v MATLABu nemá. Číslo od 10^15 výš a číslo, kterému by nestačilo 15
% desetinných míst, se vypíše s exponentem.
r = floor(log10(abs(v)));
if abs(v) >= 1e15
    text = regexprep(sprintf('%.14e', v), '\.?0+e', 'e');
elseif abs(v) >= 1e10
    text = sprintf('%.*f', max(0, min(mist, 14 - r)), v);
    if contains(text, '.')
        text = regexprep(regexprep(text, '0+$', ''), '\.$', '');
    end
elseif v ~= 0 && abs(v) < 1 && mist - 1 - r > 15
    text = regexprep(sprintf('%.*e', max(mist - 1, 0), v), '\.?0+e', 'e');
elseif v ~= 0 && abs(v) < 1
    text = cislo(v, max(mist, mist - 1 - r));
else
    text = cislo(v, mist);
end
end

function text = pozor_zadani(hodnoty, mist)
% POZOR_ZADANI vrátí řádek POZOR, když výpis na mist desetinných míst změní některé číslo
% ze zadání. Jinak vrátí prázdný text. Hlásí jen číslo s nejvýš 12 desetinnými místy,
% protože číslo jako pi výpis zaokrouhlí při každém mist.
text = '';
for v = hodnoty
    vypsane = str2double(cislo(v, mist));
    if abs(vypsane - v) > 4*eps(v) && abs(round(v, 12) - v) <= 4*eps(v)
        text = sprintf('  POZOR: Výpis s mist = %d zaokrouhluje i čísla ze zadání, například %.15g na %s. Nastavte větší mist.\n', mist, v, cislo(v, mist));
        return;
    end
end
end

function text = zkrat(text, radku)
% ZKRAT vypíše z tabulky delší než radku řádků jen první a poslední řádky a mezi ně
% napíše, kolik řádků vynechala. Při lichém radku vypíše o řádek víc z konce, kde je
% výsledek.
r = regexp(text, '[^\n]*\n', 'match');
if numel(r) > radku
    text = [r{1:floor(radku/2)}, sprintf('     ... (počet vynechaných řádků %d)\n', numel(r) - radku), r{end-ceil(radku/2)+1:end}];
end
end

function text = zalom(text)
% ZALOM rozdělí v mezerách každý řádek delší než 90 znaků. Pokračování odsadí o dvě
% mezery víc než začátek řádku. Slovo delší než řádek nechá vcelku.
% Nerozdělí zápis jako f(a)*f(b) < 0, x = 1 ± 0.1, A*a ≈ y nebo interval <a, b>.
% Mezery v nich nahradí znakem char(1) a po rozdělení je vrátí.
radky = regexp(text, '\n', 'split');
for k = find(cellfun(@numel, radky) > 90)
    odsazeni = regexp(radky{k}, '^ *', 'match', 'once');
    radek = regexprep(strtrim(radky{k}), ' (<=|>=|<|>|=|±|≈) ', [char(1), '$1', char(1)]);
    radek = regexprep(radek, '(<[^<>\s]*), ([^<>\s]*>)', ['$1,', char(1), '$2']);
    casti = regexp(radek, sprintf('\\S.{0,%d}(?=\\s|$)|\\S+', 85 - numel(odsazeni)), 'match');
    radky{k} = strrep([odsazeni, strjoin(casti, [newline, odsazeni, '  '])], char(1), ' ');
end
text = strjoin(radky, newline);
end

function text = matice(A, zapis, odsazeni)
% MATICE zapíše matici A po řádcích se sloupci zarovnanými vpravo. Čísla zapíše funkcí
% zapis. Prvek NaN vynechá.
if isempty(A)
    text = '';
    return;
end
texty = arrayfun(zapis, A, 'UniformOutput', false);
texty(isnan(A)) = {''};
sirka = max(cellfun(@numel, texty(:))) + 2;
texty = texty.';
text = sprintf([odsazeni, repmat(['%', num2str(sirka), 's'], 1, size(A, 2)), '\n'], texty{:});
end
