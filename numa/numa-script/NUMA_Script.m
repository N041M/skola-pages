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
% s tím dělat. Blok KONTROLA na konci výpisu na papír nepatří. Blok SKRIPT DO WORKSHEETU
% obsahuje samostatný spustitelný skript pro zkopírování do vlastního souboru MATLABu.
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
if isfield(S, 'baze') && iscell(S.baze)
    baze_f = S.baze(cellfun(@(v) isa(v, 'function_handle'), S.baze));
    funkce = [funkce(:); baze_f(:)];
end
predpisy_b = cell(1, numel(funkce));
for k = 1:numel(funkce)
    predpisy_b{k} = tela_funkci(funkce{k});
end
predpisy = strjoin(predpisy_b, ' ');
for k = 1:numel(S.ostatni)
    shoda = strcmp(zjednodus(S.ostatni{k}), zjednodus(jmena)) & ~isfield(S, jmena);
    if any(shoda) && isempty(regexp(predpisy, ['\<', S.ostatni{k}, '\>'], 'once'))
        fprintf('POZOR: Proměnnou %s skript nepoužil. Nemá se jmenovat %s?\n', S.ostatni{k}, jmena{shoda});
    end
end
end

function text = tela_funkci(h)
% TELA_FUNKCI vrátí tělo anonymní funkce bez hlavičky @(x) a její vázané proměnné a přidá
% těla zachycených funkcí.
text = func2str(h);
casti = regexp(text, '^@\((\w+)\)\s*(.*)$', 'tokens', 'once');
if ~isempty(casti)
    text = regexprep(casti{2}, ['\<', casti{1}, '\>'], '');
end
info = functions(h);
if isfield(info, 'workspace') && ~isempty(info.workspace)
    casti = cell(1, numel(info.workspace));
    for k = 1:numel(info.workspace)
        ws = info.workspace{k};
        if isstruct(ws)
            vals = struct2cell(ws);
            pod = vals(cellfun(@(v) isa(v, 'function_handle'), vals));
            casti{k} = strjoin(cellfun(@tela_funkci, pod, 'UniformOutput', false), ' ');
        else
            casti{k} = '';
        end
    end
    text = [text, ' ', strjoin(casti, ' ')];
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
    if isfield(S, jm{1}) && ~(strcmp(jm{1}, 'x0') && isnumeric(S.x0) && isempty(S.x0))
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
if isfield(S, 'x_cil') && ~isempty(S.x_cil) && ~(isnumeric(S.x_cil) && isreal(S.x_cil))
    error('NUMA_Script: x_cil musí být jedno číslo.');
end
if isfield(S, 'x_cil') && isempty(S.x_cil) && ~isnumeric(S.x_cil)
    error('NUMA_Script: x_cil musí být jedno číslo.');
end
for jm = {'x_uzly', 'y_uzly', 'x_cil'}
    if isfield(S, jm{1}) && isnumeric(S.(jm{1})) && ~all(isfinite(S.(jm{1})(:)))
        error('NUMA_Script: %s obsahuje hodnotu Inf nebo NaN. Zadejte konečná čísla.', jm{1});
    end
end
if isfield(S, 'stupen') && ~(isnumeric(S.stupen) && isscalar(S.stupen) && isreal(S.stupen) && S.stupen >= 0 && mod(S.stupen, 1) == 0)
    error('NUMA_Script: stupen musí být celé nezáporné číslo, například stupen = 1 pro přímku.');
end
if isfield(S, 'baze') && ~(iscell(S.baze) && ~isempty(S.baze) && all(cellfun(@(g) isa(g, 'function_handle'), S.baze(:))))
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
        if ~(isscalar(v) && (islogical(v) || (isnumeric(v) && isreal(v) && any(v == [0 1]))))
            error('NUMA_Script: %s musí být true nebo false.', jm{1});
        end
    end
end
if isfield(S, 'metoda')
    if ~((ischar(S.metoda) && size(S.metoda, 1) <= 1) || (isstring(S.metoda) && isscalar(S.metoda) && ~ismissing(S.metoda)))
        error('NUMA_Script: metoda musí být text v apostrofech, například metoda = ''simpson''.');
    end
    S_vse.metoda = lower(char(S.metoda));
end
% Hodnota v jednom bodě z definičního oboru úlohy ukáže, jestli funkce vrací jedno číslo.
if isfield(S, 'hledat_interval') && isequal(S.hledat_interval, true)
    bod = volba_nebo(S, 'hledat_od', -3);
elseif isfield(S, 'a') && isfield(S, 'b') && isfinite(S.b - S.a) && ((isfield(S, 'metoda') && any(strcmp(S_vse.metoda, {'obdelnik', 'zdvojovani_obdelnik'}))) || (~isfield(S, 'metoda') && any(strcmp(jmena, 'd4f'))))
    bod = S.a + (S.b - S.a)/2;
elseif isfield(S, 'a')
    bod = S.a;
elseif isfield(S, 'x_uzly') && ~isempty(S.x_uzly)
    bod = S.x_uzly(1);
else
    bod = 0;
end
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
    n_ve_funkci = isa(S.f, 'function_handle') && ~isempty(regexp(tela_funkci(S.f), '\<n\>', 'once'));
    je_3 = isfield(S, 'metoda') && any(strcmp(S.metoda, metody_3));
    if je_1
        uloha = 1;
    elseif je_3 || (isfield(S, 'hledat_interval') && isequal(S.hledat_interval, true)) || (isfield(S, 'df') && ~isempty(S.df)) || (isfield(S, 'g') && ~isempty(S.g)) || (isfield(S, 'dg') && ~isempty(S.dg)) || (isfield(S, 'x0') && ~isempty(S.x0))
        uloha = 3;
    elseif (isfield(S, 'n') && ~n_ve_funkci) || (isfield(S, 'd4f') && ~isempty(S.d4f))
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

if ~(isnumeric(uloha) && isscalar(uloha) && isreal(uloha) && any(uloha == 1:4))
    error('NUMA_Script: proměnná uloha musí být 1, 2, 3 nebo 4.');
end
% Interpolace bere z ostatních úloh jen funkci f, ze které počítá hodnoty v uzlech.
kontrolovana = J{uloha};
if uloha == 2
    kontrolovana = [kontrolovana, {'f'}];
end
S = zkontroluj_vstup(S, kontrolovana);
% U interpolace se hlásí i překlep ve jménech f, stupen a baze, u rovnice i n a d4f.
hledana = [J{uloha}, {'uloha'}];
if uloha == 2
    hledana = [hledana, {'f', 'stupen', 'baze'}];
    if isfield(S, 'stupen') || isfield(S, 'baze')
        fprintf('POZOR: S uloha = 2 skript nepoužije stupen ani baze. Smažte řádek uloha.\n');
    end
elseif uloha == 3
    hledana = [hledana, {'n', 'd4f'}];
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
if ~isfinite(b - a)
    error('Úloha 1: délka intervalu b - a není konečná. Zadejte menší meze.');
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
dkf = [];
M = NaN;
rad = 0;
konst = 0;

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
            nasobek_text = 'h';
            bod = 's';
            body_text = 'středy podintervalů s_i = x_i + h/2 = a + (i + 1/2)*h pro i = 0, ..., n-1';
            vzorec = 'I ~ h*(f(s_0) + f(s_1) + ... + f(s_(n-1)))';
            rad = 2;
            konst = 24;
        case 'lichobeznik'
            nasobek_text = 'h';
            body_text = 'krajní body podintervalů x_i = a + i*h pro i = 0, ..., n';
            vzorec = 'I ~ h*(f(x_0)/2 + f(x_1) + ... + f(x_(n-1)) + f(x_n)/2)';
            rad = 2;
            konst = 12;
        case 'simpson'
            if mod(n, 2) ~= 0
                error('Úloha 1: Simpsonova metoda potřebuje sudý počet podintervalů n.');
            end
            nasobek_text = 'h/3';
            body_text = 'krajní body podintervalů x_i = a + i*h pro i = 0, ..., n';
            vzorec = 'I ~ h/3*(f(x_0) + 4*f(x_1) + 2*f(x_2) + ... + 4*f(x_(n-1)) + f(x_n))';
            rad = 4;
            konst = 180;
    end
    [x_i, vahy, nasobek] = uzly_kvadratury(metoda, a, b, n);
    [I, soucet, f_i] = soucet_kvadratury(f, x_i, vahy, nasobek);
    if isnan(I)
        error('Úloha 1: funkce f nemá v některém z bodů reálnou konečnou hodnotu.');
    end
    carky = repmat('''', 1, rad);
    V = [V, sprintf('  h = %s\n  I ~ %s\n', c(h), c(I))];

    krok = krok + 1;
    P = [P, sprintf('\n%d) Délka podintervalu\n     h = (b - a)/n = (%s - %s)/%d = %s\n', krok, c(b), z(a), n, c(h))];

    krok = krok + 1;
    pocet = numel(x_i);
    vzorec_f = predpis(f);
    % Když se vypíše výpočet každého bodu, tabulka by ho jen opakovala. Jinak se vypíše
    % výpočet prvních dvou a posledního bodu jako ukázka a pod ním tabulka.
    vsechny_body = pocet <= max(3, min(12, radku));
    if vsechny_body
        ukazka_idx = 1:pocet;
        ukazka_popis = '';
    else
        ukazka_idx = [1, 2, pocet];
        ukazka_popis = sprintf('     Ukázka výpočtu pro první dva a poslední bod:\n');
    end
    radky_f = cell(1, numel(ukazka_idx) + 1);
    rf = 0;
    for q_idx = 1:numel(ukazka_idx)
        q = ukazka_idx(q_idx);
        if q_idx == numel(ukazka_idx) && numel(ukazka_idx) < pocet
            rf = rf + 1;
            radky_f{rf} = sprintf('       ...\n');
        end
        dosazeno = dosad_x(vzorec_f, c(x_i(q)), z(x_i(q)));
        rf = rf + 1;
        radky_f{rf} = zalom(sprintf('       %s_%d = %s,  f(%s_%d) = %s = %s\n', bod, q - 1, c(x_i(q)), bod, q - 1, dosazeno, c(f_i(q))));
    end
    P = [P, sprintf('\n%d) Body a funkční hodnoty\n     Body jsou %s.\n', krok, body_text), ukazka_popis, radky_f{1:rf}];
    if ~vsechny_body
        format_cisla = repmat([sirka; mist], 1, pocet);
        P = [P, sprintf('%8s %*s %*s %6s\n', 'i', sirka, [bod, '_i'], sirka, sprintf('f(%s_i)', bod), 'váha')];
        P = [P, zkrat(sprintf('%8d %*.*f %*.*f %6g\n', [0:pocet-1; format_cisla; x_i; format_cisla; f_i; vahy]), radku)];
    end

    krok = krok + 1;
    if n <= 12 && pocet > 1
        scitance_t = cell(1, pocet);
        for q = 1:pocet
            if vahy(q) == 1 && q == 1
                scitance_t{q} = c(f_i(q));
            elseif vahy(q) == 1
                scitance_t{q} = z(f_i(q));
            elseif vahy(q) == 0.5
                scitance_t{q} = [z(f_i(q)), '/2'];
            else
                scitance_t{q} = sprintf('%g*%s', vahy(q), z(f_i(q)));
            end
        end
        soucet_radek = zalom(sprintf('     součet = %s = %s\n', strjoin(scitance_t, ' + '), c(soucet)));
    else
        soucet_radek = sprintf('     součet hodnot f(%s_i) vynásobených vahami = %s\n', bod, c(soucet));
    end
    dosazeni = sprintf('= %s * %s = %s', strrep(nasobek_text, 'h', c(h)), z(soucet), c(I));
    if numel(vzorec) + numel(dosazeni) + 6 <= 90
        radek_I = sprintf('     %s %s\n', vzorec, dosazeni);
    else
        radek_I = sprintf('     %s\n       %s\n', vzorec, dosazeni);
    end
    P = [P, sprintf('\n%d) Přibližná hodnota integrálu\n%s%s', krok, soucet_radek, radek_I)];

    krok = krok + 1;
    P = [P, sprintf('\n%d) Derivace řádu %d a její maximum\n', krok, rad)];
    if pouzit_syms && ~isempty(ver('symbolic')) && license('test', 'Symbolic_Toolbox')
        xs = sym('x', 'real');
        radky = cell(1, rad);
        for k = 1:rad
            dkf_sym = simplify(diff(f(xs), xs, k));
            radky{k} = zalom(sprintf('     f%s(x) = %s\n', repmat('''', 1, k), regexprep(char(dkf_sym), '^- ', '-')));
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
            t_r = round(t, mist);
            if t_r >= a && t_r <= b && abs(t - t_r) <= 1e-9*max(1, abs(t))
                x_M = t_r;
            else
                x_M = t;
            end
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
        M_presne = M;
        if M > 0 && M < 1e10 && isfinite(M*10^mist)
            M = nahoru(M);
        end
        nahoru_M = '';
        if M ~= M_presne
            nahoru_M = ' (zaokrouhleno nahoru)';
        end
        chyba = (b - a)/konst*M*h^rad;
        chyba_presne = chyba;
        % Odhad od 10^(-mist) výš se vypisuje funkcí ci, protože zápis na mist míst by
        % ho mohl zaokrouhlit dolů.
        c_chyba = c;
        if chyba == 0
            ci = c;
        else
            jednotka = min(10^(-mist), 10^(floor(log10(chyba)) - 2));
            chyba = ceil(chyba/jednotka*(1 - 8*eps))*jednotka;
            ci = @(v) cislo(v, min(15, round(-log10(jednotka))));
            if chyba >= 10^(-mist)
                c_chyba = ci;
            end
        end
        n_presne = ((b - a)^(rad + 1)*M/(konst*tol))^(1/rad);
        if rad == 4
            n_tol = max(2, 2*ceil(n_presne/2));
            if n_presne == 0
                zaokrouhleni = ' (nejmenší možný sudý počet podintervalů)';
            else
                zaokrouhleni = ' (zaokrouhleno nahoru na sudé číslo)';
            end
        else
            n_tol = max(1, ceil(n_presne));
            if n_presne == 0
                zaokrouhleni = ' (nejmenší možný počet podintervalů)';
            else
                zaokrouhleni = '';
            end
        end
        V = [V, sprintf('  M%d = %s v bodě x = %s\n  |chyba| <= %s\n  I leží v intervalu <%s, %s>\n  n pro přesnost %g je %d\n', ...
            rad, c(M), c(x_M), c_chyba(chyba), ci(I - chyba), ci(I + chyba), tol, n_tol)];
        nahoru_chyba = '';
        if chyba ~= chyba_presne
            nahoru_chyba = ' (zaokrouhleno nahoru)';
        end
        % Hodnoty derivace v krajních bodech a ve vnitřním bodě maxima ukazují, odkud M je.
        body_M = [a, b, x_M(x_M > a && x_M < b)];
        hodnoty_M = arrayfun(dkf, body_M);
        body_M = body_M(isfinite(hodnoty_M) & imag(hodnoty_M) == 0);
        hodnoty_M = hodnoty_M(isfinite(hodnoty_M) & imag(hodnoty_M) == 0);
        hodnoty_text = arrayfun(@(k) sprintf('f%s(%s) = %s, ', carky, c(body_M(k)), c(hodnoty_M(k))), 1:numel(body_M), 'UniformOutput', false);
        P = [P, zalom(sprintf('     %sM%d = max |f%s(x)| na <%s, %s> = %s v bodě x = %s%s\n', [hodnoty_text{:}], rad, carky, c(a), c(b), c(M), c(x_M), nahoru_M))];

        krok = krok + 1;
        P = [P, sprintf('\n%d) Odhad chyby\n     |chyba| <= (b - a)/%d * M%d * h^%d\n              = (%s - %s)/%d * %s * %s^%d = %s%s\n     I = %s ± %s, tedy I leží v intervalu <%s, %s>.\n', ...
            krok, konst, rad, rad, c(b), z(a), konst, c(M), c(h), rad, c_chyba(chyba), nahoru_chyba, ci(I), c_chyba(chyba), ci(I - chyba), ci(I + chyba))];

        krok = krok + 1;
        radek_n = sprintf('        = ((%s - %s)^%d * %s/(%d * %g))^(1/%d) = %s', c(b), z(a), rad + 1, c(M), konst, tol, rad, c(n_presne));
        tedy_n = sprintf('tedy n = %d%s', n_tol, zaokrouhleni);
        if numel(radek_n) + numel(tedy_n) + 2 <= 90
            radek_n = sprintf('%s, %s\n', radek_n, tedy_n);
        else
            radek_n = sprintf('%s\n        %s\n', radek_n, tedy_n);
        end
        P = [P, sprintf('\n%d) Počet podintervalů pro přesnost %g\n     n >= ((b - a)^%d * M%d/(%d * %g))^(1/%d)\n%s', ...
            krok, tol, rad + 1, rad, konst, tol, rad, radek_n)];

        % Ukázkový test (D_zkouska/ukazka_NUMA.pdf, úloha 3b) chce integrál spočtený s tímto n
        % a zapsaný s tolerancí. Výsledek se vypíše s tolika desetinnými místy, aby
        % zaokrouhlení spolu s odhadem chyby pro toto n nepřekročilo tol.
        krok = krok + 1;
        if ~isfinite(n_tol) || n_tol > 1e6
            V = [V, sprintf('  I pro n = %d se nepočítá (příliš mnoho podintervalů)\n', n_tol)];
            W = [W, sprintf('  POZOR: Pro přesnost %g vychází příliš velký počet podintervalů n = %d. Zvolte metodu ''zdvojovani'' nebo ''romberg''.\n', tol, n_tol)];
            P = [P, sprintf('\n%d) Integrál pro n = %d\n     Počet podintervalů je příliš velký pro přímý výpočet součtu.\n', krok, n_tol)];
        else
            h_tol = (b - a)/n_tol;
            [x_tol, vahy_tol, nasobek_tol] = uzly_kvadratury(metoda, a, b, n_tol);
            I_tol = soucet_kvadratury(f, x_tol, vahy_tol, nasobek_tol);
            if isnan(I_tol)
                V = [V, sprintf('  I pro n = %d nelze spočítat\n', n_tol)];
                W = [W, sprintf('  POZOR: Pro n = %d nemá f v některém bodě reálnou konečnou hodnotu. Zvolte jinou metodu.\n', n_tol)];
                P = [P, sprintf('\n%d) Integrál pro n = %d\n     Funkce f nemá v některém bodě reálnou konečnou hodnotu.\n', krok, n_tol)];
            else
                rezerva = tol*(1 + 1e-12) - (b - a)/konst*M*h_tol^rad;
                mist_I = mist;
                while mist_I < 15 && abs(round(I_tol, mist_I) - I_tol) > rezerva
                    mist_I = mist_I + 1;
                end
                % Při nejvýš šesti bodech se vypíše každý člen, jinak první tři a poslední dva.
                cleny_tol = arrayfun(@(k) clen_kvadratury(vahy_tol(k), sprintf('f(%s_%d)', bod, k - 1)), 1:numel(x_tol), 'UniformOutput', false);
                if numel(cleny_tol) > 6
                    cleny_tol = [cleny_tol(1:3), {'...'}, cleny_tol(end-1:end)];
                end
                vzorec_tol = sprintf('I ~ %s*(%s)', nasobek_text, strjoin(cleny_tol, ' + '));
                V = [V, sprintf('  I pro n = %d je %s ± %g\n', n_tol, cislo(I_tol, mist_I), tol)];
                P = [P, sprintf('\n%d) Integrál pro n = %d\n     h = (%s - %s)/%d = %s\n', krok, n_tol, c(b), z(a), n_tol, c(h_tol)), ...
                    zalom(sprintf('     %s = %s\n     I = %s ± %g\n', vzorec_tol, cislo(I_tol, mist_I), cislo(I_tol, mist_I), tol))];
            end
        end
        % Bez řádku n počítá skript s výchozím n = 10. Když zadání chce přesnost tol, upozorní,
        % že n = 10 na ni nestačí.
        if ~isfield(S, 'n') && isfield(S, 'tol') && chyba > tol
            W = [W, sprintf('  POZOR: Řádek n chybí, skript proto počítá s n = %d. Odhad chyby %s je větší než tol = %g. Pro tuto přesnost platí I pro n = %d.\n', n, c_chyba(chyba), tol, n_tol)];
        end
    end

elseif zdvojeni
    % Obdélníková varianta je z ukázkového testu (D_zkouska/ukazka_NUMA.pdf, úloha 3c) a ze
    % cvičení cviceni_07b.m, které zdvojnásobuje počet kroků funkcí int_obd. Středy
    % hrubšího dělení nejsou středy jemnějšího dělení, proto se v každém kroku počítají
    % všechny znovu.
    obdelnik = strcmp(metoda, 'zdvojovani_obdelnik');
    if obdelnik
        znak = 'I';
        fs_0 = f((a + b)/2);
        if imag(fs_0) ~= 0
            error('Úloha 1: funkce f nemá v některém z bodů reálnou konečnou hodnotu.');
        end
        Q_k = (b - a)*fs_0;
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
            f_nove = arrayfun(f, a + (1:2:2^(k+1)-1)*h_k/2);
            if any(imag(f_nove) ~= 0)
                error('Úloha 1: funkce f nemá v některém z bodů reálnou konečnou hodnotu.');
            end
            Q_k(k + 1) = h_k*sum(f_nove);
        else
            f_nove = arrayfun(f, a + (1:2:2^k-1)*h_k);
            if any(imag(f_nove) ~= 0)
                error('Úloha 1: funkce f nemá v některém z bodů reálnou konečnou hodnotu.');
            end
            Q_k(k + 1) = Q_k(k)/2 + h_k*sum(f_nove);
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
    fs_c = f((a + b)/2);
    if obdelnik
        meritko_f = abs(fs_c);
        P = [P, zalom(sprintf('\n%d) Obdélníková metoda s jedním podintervalem\n     I_0 = (b - a)*f((a + b)/2) = (%s - %s)*%s = %s\n', ...
            krok, c(b), z(a), z(fs_c), c(Q_k(1))))];
    else
        fa_c = f(a);
        fb_c = f(b);
        meritko_f = max(abs([fa_c, fb_c, fs_c]));
        if isfinite(meritko_f)
            if abs(fa_c) <= 1e2*eps*meritko_f, fa_c = 0; end
            if abs(fb_c) <= 1e2*eps*meritko_f, fb_c = 0; end
            if abs(fs_c) <= 1e2*eps*meritko_f, fs_c = 0; end
        end
        P = [P, zalom(sprintf('\n%d) Lichoběžníková metoda s jedním podintervalem\n     T_0 = (b - a)*(f(a) + f(b))/2 = (%s - %s)*(%s + %s)/2 = %s\n', ...
            krok, c(b), z(a), c(fa_c), z(fb_c), c(Q_k(1))))];
    end

    krok = krok + 1;
    format_cisla = repmat([sirka; mist], 1, k);
    h_1 = (b - a)/2;
    if obdelnik
        f1 = f(a + h_1/2);
        f2 = f(a + 3*h_1/2);
        m12 = max(abs([f1, f2, meritko_f]));
        if isfinite(m12)
            if abs(f1) <= 1e2*eps*m12, f1 = 0; end
            if abs(f2) <= 1e2*eps*m12, f2 = 0; end
        end
        P = [P, zalom(sprintf('\n%d) Zdvojnásobování počtu podintervalů\n     I_k = h_k*(f(a + h_k/2) + f(a + 3*h_k/2) + ... + f(b - h_k/2))\n     h_k = (b - a)/2^k, příklad pro k = 1: I_1 = %s*(%s + %s) = %s\n', ...
            krok, c(h_1), c(f1), z(f2), c(Q_k(2))))];
    else
        P = [P, zalom(sprintf('\n%d) Zdvojnásobování počtu podintervalů\n     T_k = T_(k-1)/2 + h_k*(f(a + h_k) + f(a + 3*h_k) + ... + f(b - h_k))\n     h_k = (b - a)/2^k, příklad pro k = 1: T_1 = %s/2 + %s*%s = %s\n', ...
            krok, z(Q_k(1)), c(h_1), z(fs_c), c(Q_k(2))))];
    end
    P = [P, sprintf('%8s %13s %*s %*s %16s\n', 'k', 'podintervalů', sirka, 'h_k', sirka, [znak, '_k'], sprintf('|%s_k - %s_(k-1)|', znak, znak))];
    P = [P, zkrat([sprintf('%8d %13d %*.*f %*.*f\n', 0, 1, sirka, mist, b - a, sirka, mist, Q_k(1)), ...
        sprintf('%8d %13d %*.*f %*.*f %16.2e\n', [1:k; 2.^(1:k); format_cisla; (b - a)./2.^(1:k); format_cisla; Q_k(2:end); rozdily(2:end)])], radku)];

    krok = krok + 1;
    if rozdil <= tol
        P = [P, zalom(sprintf('\n%d) Výsledek\n     k = %d: |%s_%d - %s_%d| = %.2e <= %g, tedy I ~ %s_%d = %s\n', ...
            krok, k, znak, k, znak, k - 1, rozdil, tol, znak, k, c(I)))];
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
        f_nove = arrayfun(f, a + (1:2:2^(i-1)-1)*h_i);
        if any(imag(f_nove) ~= 0)
            error('Úloha 1: funkce f nemá v některém z bodů reálnou konečnou hodnotu.');
        end
        R(i, 1) = R(i - 1, 1)/2 + h_i*sum(f_nove);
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
    h_2 = (b - a)/2;
    fa_c = f(a);
    fb_c = f(b);
    fs_c = f(a + h_2);
    meritko_f = max(abs([fa_c, fb_c, fs_c]));
    if isfinite(meritko_f)
        if abs(fa_c) <= 1e2*eps*meritko_f, fa_c = 0; end
        if abs(fb_c) <= 1e2*eps*meritko_f, fb_c = 0; end
        if abs(fs_c) <= 1e2*eps*meritko_f, fs_c = 0; end
    end
    P = [P, zalom(sprintf('\n%d) První sloupec tabulky\n     R(i, 1) je lichoběžníková metoda s 2^(i-1) podintervaly.\n     R(1, 1) = (b - a)*(f(a) + f(b))/2 = (%s - %s)*(%s + %s)/2 = %s\n     R(i, 1) = R(i-1, 1)/2 + h_i*(součet f v nových bodech), kde h_i = (b - a)/2^(i-1)\n     Příklad: R(2, 1) = %s/2 + %s*%s = %s\n', ...
        krok, c(b), z(a), c(fa_c), z(fb_c), c(R(1, 1)), z(R(1, 1)), c(h_2), z(fs_c), c(R(2, 1))))];

    krok = krok + 1;
    radky = arrayfun(@(r) [sprintf('%8d %13d', r, 2^(r - 1)), sprintf(' %*.*f', [repmat([sirka; mist], 1, r); R(r, 1:r)])], 1:i, 'UniformOutput', false);
    P = [P, zalom(sprintf('\n%d) Rombergova tabulka\n     R(i, k) = R(i, k-1) + (R(i, k-1) - R(i-1, k-1))/(4^(k-1) - 1)\n     Příklad pro R(2, 2): %s + (%s - %s)/3 = %s\n', ...
        krok, c(R(2, 1)), c(R(2, 1)), z(R(1, 1)), c(R(2, 2))))];
    P = [P, sprintf('%8s %13s   %s\n', 'i', 'podintervalů', 'R(i, 1), R(i, 2), ..., R(i, i)')];
    P = [P, zkrat(sprintf('%s\n', radky{:}), radku)];

    krok = krok + 1;
    if rozdil < tol
        P = [P, zalom(sprintf('\n%d) Výsledek\n     |R(%d, %d) - R(%d, %d)| = %.2e < %g, tedy I ~ R(%d, %d) = %s\n', krok, i, i, i - 1, i - 1, rozdil, tol, i, i, c(I)))];
    else
        P = [P, sprintf('\n%d) Výsledek\n     Přesnost %g nebyla dosažena (|R(%d, %d) - R(%d, %d)| = %.2e).\n     Poslední přiblížení je R(%d, %d) = %s.\n', krok, tol, i, i, i - 1, i - 1, rozdil, i, i, c(I))];
    end
end

fprintf('================ VÝSLEDKY ================\n%s', zalom([na_papir(V), W]));
fprintf('==========================================\n');
fprintf('\n================ POSTUP ==================%s', na_papir(P));
fprintf('\n================ KONTROLA, NA PAPÍR NEPATŘÍ ================\n');
I_matlab = integral(@(x) arrayfun(f, x), a, b, 'AbsTol', 1e-12, 'RelTol', 1e-12);
skutecna_chyba = abs(I - I_matlab);
fprintf('  Funkce MATLABu integral dává %s.\n', c(I_matlab));
fprintf('  Skutečná chyba |I - integral| je %.2e.\n', skutecna_chyba);
if zdvojeni
    fprintf('  Rozdíl dvou po sobě jdoucích výsledků chybu jen odhaduje a nezaručuje ji.\n');
end
% Rozdíl na úrovni přesnosti funkce integral se za překročení odhadu nepočítá.
if s_formuli && isfinite(M) && skutecna_chyba > chyba + 1e-10*max(1, abs(I_matlab))
    fprintf('  POZOR: Skutečná chyba je větší než odhad chyby. Zkontrolujte derivaci a meze.\n');
end
vypis_skript(skript_integral(f, a, b, n, tol, metoda, dkf, M, rad, konst, mist));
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
zapis = @(a) zapis_polynom(a, mocniny, c);
cinitel = @(t) zavorka_x(t, c);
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
        if abs(b_h(k)) <= 1e2*eps*(abs(b_h(k + 1)*x_cil) + abs(a_pol(k)))
            b_h(k) = 0;
        end
    end
    hodnota = b_h(1);
    % Newtonův tvar dává hodnotu i koeficienty bez řešení soustavy. Když se od nich řešení
    % soustavy liší ve vypsaných místech, ztratilo přesnost.
    if rcond(V_mat) < eps || max(abs([hodnota - p_cil, a_pol - a_newton])) > 0.5*10^(-mist)
        W = [W, sprintf('  POZOR: Vandermondova matice je téměř singulární, cond(V) = %.4g, a koeficienty ztrácejí přesnost. Zvolte metodu ''newton''.\n', cond_V)];
    end

    P = [P, sprintf('\n1) Tvar polynomu\n     Uzlů je %d, polynom má stupeň nejvýše n = %d:\n     p(x) = a_0 + a_1*x + ... + a_n*x^n\n', m, n)];
    P = [P, sprintf('\n2) Vandermondova matice\n     Řádek i má prvky 1, x_i, x_i^2, ..., x_i^n. Soustava V*a = y, vpravo je sloupec y:\n%s', matice([V_mat, y_uzly(:)], c, '     '))];
    elim_v = '';
    if m <= 12
        jmena_v = arrayfun(@(k) sprintf('a_%d', k - 1), 1:m, 'UniformOutput', false);
        [a_g, elim_kand] = gauss_s_postupem([V_mat, y_uzly(:)], mist, a_pol(:) == 0, jmena_v, '[V | y]', 'radek');
        if all(isfinite(a_g)) && all(abs(a_g.' - a_pol) <= max(0.5*10^(-mist), 1e-9*abs(a_pol)))
            elim_v = elim_kand;
        end
    end
    % Zpětná substituce končí každý řádek hodnotou a_k, takže seznam koeficientů se vypíše
    % jen tehdy, když postup eliminace chybí.
    radky = {};
    if isempty(elim_v)
        elim_v = sprintf('     Postup Gaussovy eliminace se pro soustavu více než 12 rovnic nebo špatně podmíněnou matici nevypisuje.\n');
        radky = arrayfun(@(k) sprintf('     a_%d = %s\n', k - 1, c(a_pol(k))), 1:m, 'UniformOutput', false);
    end
    P = [P, sprintf('\n3) Řešení soustavy\n%s', elim_v), radky{:}, sprintf('     p(x) = %s\n     Číslo podmíněnosti cond(V) = %.4g.\n', zapis(a_pol), cond_V)];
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
    citatel = @(j) strjoin(arrayfun(cinitel, ostatni(j), 'UniformOutput', false), '*');
    radky = arrayfun(@(j) zalom(sprintf('     l_%d(x) = %s / %s, kde %s = %s\n', j - 1, citatel(j), z(jmenovatele(j)), c(jmenovatele(j)), ...
        strjoin(arrayfun(@(t) sprintf('(%s - %s)', c(x_uzly(j)), z(t)), ostatni(j), 'UniformOutput', false), '*'))), 1:m, 'UniformOutput', false);
    if ma_cil
        hodnoty_l = arrayfun(@(j) zalom(sprintf('     l_%d(%s) = %s / %s = %s\n', j - 1, c(x_cil), ...
            strjoin(arrayfun(@(t) sprintf('(%s - %s)', c(x_cil), z(t)), ostatni(j), 'UniformOutput', false), '*'), z(jmenovatele(j)), c(l_cil(j)))), 1:m, 'UniformOutput', false);
        radky = [radky; hodnoty_l];
        P = [P, sprintf('\n2) Bázové polynomy a jejich hodnoty v bodě x = %s\n', c(x_cil)), radky{:}];
        P = [P, sprintf('\n3) Hodnota polynomu\n     p(%s) = y_0*l_0(%s) + ... + y_n*l_n(%s)\n          = %s\n          = %s\n', c(x_cil), c(x_cil), c(x_cil), ...
            strjoin(arrayfun(@(j) sprintf('%s*%s', z(y_uzly(j)), z(l_cil(j))), 1:m, 'UniformOutput', false), ' + '), c(hodnota))];
    else
        P = [P, sprintf('\n2) Bázové polynomy\n'), radky{:}];
    end
    P = [P, sprintf('\n%d) Koeficienty po roznásobení\n     Roznásobením členů y_j*l_j(x) a sečtením u stejných mocnin x:\n     p(x) = %s\n', 3 + ma_cil, zapis(a_pol))];

elseif je(3)
    a_pol = a_newton;
    b_h = zeros(1, m);
    b_h(m) = c_newton(m);
    for k = m-1:-1:1
        b_h(k) = b_h(k + 1)*(x_cil - x_uzly(k)) + c_newton(k);
        if abs(b_h(k)) <= 1e2*eps*(abs(b_h(k + 1)*(x_cil - x_uzly(k))) + abs(c_newton(k)))
            b_h(k) = 0;
        end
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
    P = [P, sprintf('\n1) Poměrné diference\n     f[x_i, ..., x_(i+k)] = (f[x_(i+1), ..., x_(i+k)] - f[x_i, ..., x_(i+k-1)])/(x_(i+k) - x_i)\n'), radky{:}];
    P = [P, sprintf('\n2) Tabulka poměrných diferencí\n     Sloupce jsou x_i, f[x_i] a diference řádu 1 až %d. Koeficienty c_k jsou na diagonále.\n%s', n, matice([x_uzly(:), D], c, '     '))];
    zavorky = arrayfun(@(t) ['*', cinitel(t)], x_uzly(1:n), 'UniformOutput', false);
    cleny = arrayfun(@(k) [z(c_newton(k)), zavorky{1:k-1}], 1:m, 'UniformOutput', false);
    P = [P, sprintf('\n3) Newtonův tvar\n'), zalom(sprintf('     p(x) = %s\n', strjoin(cleny, ' + ')))];
    if ma_cil
        radky = arrayfun(@(k) sprintf('     b_%d = b_%d*(x - x_%d) + c_%d = %s*(%s - %s) + %s = %s\n', k - 1, k, k - 1, k - 1, c(b_h(k + 1)), c(x_cil), z(x_uzly(k)), z(c_newton(k)), c(b_h(k))), m-1:-1:1, 'UniformOutput', false);
        P = [P, sprintf('\n4) Hodnota v bodě x = %s Hornerovým schématem\n     b_%d = c_%d = %s\n', c(x_cil), n, n, c(b_h(m))), radky{:}, sprintf('     p(%s) = b_0 = %s\n', c(x_cil), c(hodnota))];
    end
    rozpis_n = '';
    if n <= 6
        cleny_n = zeros(m, m);
        w_n = 1;
        radky_n = cell(1, m);
        for k = 1:m
            if k > 1
                w_n = conv(w_n, [1, -x_uzly(k - 1)]);
            end
            w_vz = fliplr(w_n);
            w_vz(abs(w_vz).*vaha(1:k) < 1e-12*max(abs(w_vz).*vaha(1:k))) = 0;
            clen_k = c_stupen(k)*w_vz;
            clen_k(abs(clen_k).*vaha(1:k) < 1e-12*max(abs(clen_k).*vaha(1:k))) = 0;
            cleny_n(k, 1:k) = clen_k;
            if k > 1
                radky_n{k} = zalom(sprintf('     c_%d*(%s) = %s\n', k - 1, zapis(w_vz), zapis(cleny_n(k, 1:k))));
            end
        end
        if all(abs(sum(cleny_n, 1) - a_pol) <= max(0.5*10^(-mist), 1e-9*abs(a_pol)))
            rozpis_n = [radky_n{:}, sprintf('     Sečtením s c_0 = %s u stejných mocnin x:\n', c(c_stupen(1)))];
        end
    end
    if isempty(rozpis_n)
        rozpis_n = sprintf('     Podrobné roznásobení po členech se pro stupeň větší než 6 nebo při ztrátě přesnosti nevypisuje.\n');
    end
    P = [P, sprintf('\n%d) Koeficienty po roznásobení\n%s     p(x) = %s\n', 4 + ma_cil, rozpis_n, zapis(a_pol))];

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
    P = [P, sprintf('\n2) Soustava %d rovnic o %d neznámých\n', 4*n, 4*n), radky{:}];
    elim_s = '';
    if 4*n <= 12 && ~singularni
        [x_g, elim_kand] = gauss_s_postupem([A_s, r_s], mist, reshape(koef.', [], 1) == 0, jmena, '[A | r]', 'souhrn');
        koef_g = reshape(x_g, 4, n).';
        if all(isfinite(x_g)) && all(abs(koef_g(:) - koef(:)) <= max(0.5*10^(-mist), 1e-9*abs(koef(:))))
            elim_s = elim_kand;
        end
    end
    if isempty(elim_s)
        elim_s = sprintf('     Postup Gaussovy eliminace se pro soustavu více než 12 rovnic nebo téměř singulární matici nevypisuje.\n');
    end
    P = [P, sprintf('\n3) Řešení soustavy\n%s', elim_s), useky{:}];
    if ma_cil
        P = [P, sprintf('\n4) Hodnota v bodě x = %s\n     %s\n', c(x_cil), veta_useku(usek)), ...
            zalom(sprintf('     s_%d(%s) = %s = %s\n', usek - 1, c(x_cil), dosad_mocniny(koef(usek, :), x_cil, c, z), c(hodnota)))];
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
    useky = arrayfun(@(j) sprintf('     s_%d(x) = %s na <%s, %s>\n', j - 1, zapis(koef(j, :)), c(x_serazene(j)), c(x_serazene(j + 1))), 1:n, 'UniformOutput', false);
    P = [P, sprintf('\n1) Tvar splajnu\n%s     Na každém intervalu <x_j, x_(j+1)> je splajn úsečka mezi sousedními body:\n     s_j(x) = y_j + (y_(j+1) - y_j)/(x_(j+1) - x_j)*(x - x_j)\n', serazeni)];
    P = [P, sprintf('\n2) Úseky\n'), radky{:}];
    if ma_cil
        P = [P, sprintf('\n3) Hodnota v bodě x = %s\n     %s\n', c(x_cil), veta_useku(usek)), ...
            zalom(sprintf('     s_%d(%s) = %s = %s\n', usek - 1, c(x_cil), dosad_mocniny(koef(usek, :), x_cil, c, z), c(hodnota)))];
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
if ma_cil && abs(z_vypsanych - hodnota) > max(0.5*10^(-mist), 1e-3*max(1, abs(hodnota))) && ~strcmp(c(z_vypsanych), c(hodnota)) && ~(je(4) && singularni)
    rada = 'Na papír opište vypsanou hodnotu.';
    if x_serazene(1) ~= 0
        rada = 'Na papír opište vypsanou hodnotu. Koeficienty, které ji dávají, skript vypíše, když všechny uzly i x_cil posunete tak, aby první uzel byl 0.';
    end
    W = [W, sprintf('  POZOR: Vypsané koeficienty dávají v bodě x = %s hodnotu %s místo %s. %s\n', c(x_cil), c(z_vypsanych), c(hodnota), rada)];
end
if polynomem
    V = [V, sprintf('  p(x) = %s\n  koeficienty a_0, ..., a_%d: %s\n', zapis(a_pol), n, seznam(a_pol))];
    hodnota_text = sprintf('  p(%s) = %s\n', c(x_cil), c(hodnota));
    P = [P, zalom(sprintf('\n     %d různými uzly prochází právě jeden polynom stupně nejvýše %d, takže se tvary neliší.\n', m, n))];
else
    V = [V, regexprep([useky{:}], '(?m)^     ', '  ')];
    hodnota_text = sprintf('  s(%s) = %s\n', c(x_cil), c(hodnota));
end
if ma_cil
    V = [V, hodnota_text];
end

fprintf('================ VÝSLEDKY ================\n%s', zalom([na_papir(V), W]));
fprintf('==========================================\n');
fprintf('\n================ POSTUP ==================%s', na_papir(P));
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
f_vstup = [];
if ~ma_y
    f_vstup = S.f;
end
vypis_skript(skript_interpolace(x_uzly, y_uzly, ma_y, f_vstup, ma_cil, x_cil, volba));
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
z = @(v) regexprep(c(v), '^(-.*)$', '($1)');
znak = @(v) [repmat('< 0', 1, v < 0), repmat('= 0', 1, v == 0), repmat('> 0', 1, v > 0)];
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
    if ~(hledat_od < hledat_do) || ~isfinite(hledat_do - hledat_od) || ~(hledat_krok > 0)
        error('Úloha 3: pro hledání intervalu musí platit hledat_od < hledat_do, konečná délka intervalu a hledat_krok > 0.');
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
    fprintf('%s', pozor_zadani(x_h, mist));
    fprintf('%s', na_papir([radky{:}, '']));
    if isempty(radky) && all(platne)
        fprintf('  Funkce v tabulce nemění znaménko. Zmenšete hledat_krok nebo změňte hledat_od a hledat_do.\n');
    elseif isempty(radky)
        fprintf('  Mezi sousedními hodnotami v tabulce se znaménko nemění. Zmenšete hledat_krok nebo změňte hledat_od a hledat_do.\n');
    end
    fprintf('  Vyberte interval, zapište ho do a a b a smažte hledat_interval = true.\n');
    P_h = sprintf('\n1) Tabelace funkce f(x) = %s\n     Funkce f(x) se vyčíslí na intervalu <%s, %s> s krokem %s.\n     Sloupce jsou x a f(x).\n%s', ...
        predpis(f), c(hledat_od), c(hledat_do), c(hledat_krok), zkrat(matice([x_h(:), f_h_tab(:)], c, '     '), radku));
    if ~all(platne)
        P_h = [P_h, zalom(sprintf('     V řádku s prázdným polem nemá f reálnou konečnou hodnotu. Změna znaménka přes takový bod se nepočítá.\n'))];
    end
    presne_h = x_h(platne & f_h_tab == 0);
    radky_p = [arrayfun(@(k) sprintf('     <%s, %s>: %s*%s = %s < 0\n', ...
            c(x_h(k)), c(x_h(k + 1)), c(f_h_tab(k)), z(f_h_tab(k + 1)), c(f_h_tab(k)*f_h_tab(k + 1))), zmeny, 'UniformOutput', false), ...
        arrayfun(@(t) sprintf('     Bod x = %s: f(%s) = 0, bod je přesným kořenem rovnice f(x) = 0.\n', c(t), c(t)), presne_h, 'UniformOutput', false)];
    if isempty(radky_p)
        radky_p = {sprintf('     Mezi sousedními platnými body tabulky nedošlo ke změně znaménka ani k nulové hodnotě f(x).\n')};
    elseif ~isempty(zmeny)
        radky_p = [radky_p(1:numel(zmeny)), {sprintf('     Je-li f na takovém intervalu spojitá, leží v něm podle Bolzanovy věty kořen.\n')}, radky_p(numel(zmeny) + 1:end)];
    end
    P_h = [P_h, sprintf('\n2) Hledání změny znaménka (Bolzanova věta)\n     Hledají se sousední body x_k, x_(k+1), pro které platí f(x_k)*f(x_(k+1)) < 0.\n'), radky_p{:}];
    fprintf('\n================ POSTUP ==================%s', na_papir(P_h));
    vypis_skript(skript_hledat_interval(f, hledat_od, hledat_do, hledat_krok));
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
if ~isfinite(b - a)
    error('Úloha 3: délka intervalu b - a není konečná. Zadejte menší meze.');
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
df_text = '';
d2f_text = '';
dg_text = '';
if pouzit_syms && ~isempty(ver('symbolic')) && license('test', 'Symbolic_Toolbox')
    xs = sym('x', 'real');
    if any(strcmp(metoda, {'puleni', 'regula'}))
        try
            df_sym = simplify(diff(f(xs), xs, 1));
            d2f_sym = simplify(diff(f(xs), xs, 2));
            df = matlabFunction(df_sym, 'Vars', xs);
            d2f = matlabFunction(d2f_sym, 'Vars', xs);
            df_text = regexprep(char(df_sym), '^- ', '-');
            d2f_text = regexprep(char(d2f_sym), '^- ', '-');
        catch
            df = [];
            d2f = [];
        end
    else
        df_sym = simplify(diff(f(xs), xs, 1));
        d2f_sym = simplify(diff(f(xs), xs, 2));
        df = matlabFunction(df_sym, 'Vars', xs);
        d2f = matlabFunction(d2f_sym, 'Vars', xs);
        df_text = regexprep(char(df_sym), '^- ', '-');
        d2f_text = regexprep(char(d2f_sym), '^- ', '-');
        if ~isempty(g)
            dg_sym = simplify(diff(g(xs), xs, 1));
            dg = matlabFunction(dg_sym, 'Vars', xs);
            dg_text = regexprep(char(dg_sym), '^- ', '-');
        end
    end
else
    % Zadaný vzorec derivace se porovná s numerickou derivací, aby se odhalil překlep.
    x_k = linspace(a + 4e-3, b - 4e-3, 101);
    kontroly = {'f''', df, f, 1, 1e-5, @(x, k) (f(x + k) - f(x - k))/(2*k)
        'f''''', d2f, f, 2, 1e-3, @(x, k) (f(x + k) - 2*f(x) + f(x - k))/k^2
        'g''', dg, g, 1, 1e-5, @(x, k) (g(x + k) - g(x - k))/(2*k)};
    texty = {'', '', ''};
    varovani = {'', '', ''};
    for r = find(~cellfun(@isempty, kontroly(:, 2))).'
        texty{r} = predpis(kontroly{r, 2});
        if (b - a) > 8e-3
            vzorec = arrayfun(kontroly{r, 2}, x_k);
            krok_d = kontroly{r, 5};
            numericka = arrayfun(@(x) kontroly{r, 6}(x, krok_d), x_k);
            nejistota = 2*max(abs(numericka - arrayfun(@(x) kontroly{r, 6}(x, 2*krok_d), x_k))) ...
                + 16*eps*max(abs(arrayfun(kontroly{r, 3}, x_k)))/krok_d^kontroly{r, 4};
            odchylka = max(abs(vzorec - numericka));
            if odchylka > 1e-2*max(1, max(abs(vzorec))) + nejistota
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
            znam = '-+';
            znam = znam((lambda < 0) + 1);
            g_text = sprintf('x %s %s*(%s)', znam, c(abs(lambda)), predpis(f));
            dg_text = sprintf('1 %s %s*(%s)', znam, c(abs(lambda)), df_text);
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
        if ~isfinite(fx) || imag(fx) ~= 0
            puleni_ok = false;
            break;
        end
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
        if ~isfinite(x_i) || imag(x_i) ~= 0
            T_r(i + 1, :) = [i, a_i, b_i, x_i, NaN, abs(x_i - x_minule)];
            regula_ok = false;
            break;
        end
        fx = f(x_i);
        T_r(i + 1, :) = [i, a_i, b_i, x_i, fx, abs(x_i - x_minule)];
        if ~isfinite(fx) || imag(fx) ~= 0
            regula_ok = false;
            break;
        end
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
        if isfinite(fx) && imag(fx) == 0 && fx == 0 && isfinite(dfx) && imag(dfx) == 0 && dfx == 0
            rozdil = 0;
            break;
        end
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
    f_kon = T_n(end, 3);
    newton_ok = rozdil <= tol && isfinite(f_kon) && imag(f_kon) == 0;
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
    f_kon = f(x_i);
    f_kon_ok = isfinite(f_kon) && imag(f_kon) == 0;
    if rozdil <= tol && ~sestrojena && (~f_kon_ok || abs(f_kon) > max(1e-3, 1e3*tol)*f_meritko)
        g_nesedi = true;
    else
        iterace_ok = rozdil <= tol && f_kon_ok;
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
duvod_newton = sprintf('Fourierovy podmínky Newtonovy metody na <%s, %s> neplatí nebo chybí derivace.', c(a), c(b));
if ma_newton && bolzano && df_ok && d2f_ok && ~x0_ok
    duvod_newton = sprintf('Zadaná počáteční aproximace x_0 = %s nesplňuje Fourierovu podmínku f(x_0)*f''''(x_0) > 0 na <%s, %s>.', c(x0_n), c(a), c(b));
end
pravidla = {
    ~strcmp(metoda, 'auto'), metoda, ...
        'Metodu jmenuje zadání.'
    fourier && newton_ok, 'newton', ...
        sprintf('Na <%s, %s> platí Fourierovy podmínky, takže Newtonova metoda konverguje. Počet kroků Newtonovy metody je %d, metody půlení intervalu %d.', c(a), c(b), pocty_kroku(2), kroky_p)
    kontrakce && iterace_ok && pocty_kroku(3) < kroky_p && q > 0.5 && ~g_klesa, 'puleni', ...
        sprintf('%s Metoda prosté iterace konverguje, ale max |g''(x)| = %s je větší než 0.5 a pravidlo |x_i - x_(i-1)| <= tol pak přesnost nezaručuje. Metoda půlení intervalu konverguje vždy, když je f na <a, b> spojitá a f(a)*f(b) < 0.', duvod_newton, c(max(ceil(q*10^mist*(1 - 4*eps)), floor(0.5*10^mist) + 1)/10^mist))
    kontrakce && iterace_ok && pocty_kroku(3) < kroky_p, 'iterace', ...
        sprintf('%s Funkce g zobrazuje interval do sebe a max |g''(x)| < 1, takže metoda prosté iterace konverguje.%s Počet kroků metody prosté iterace je %d, metody půlení intervalu %d.', duvod_newton, ...
            repmat(' Protože g''(x) <= 0, leží kořen mezi dvěma po sobě jdoucími aproximacemi a pravidlo |x_i - x_(i-1)| <= tol zaručuje chybu nejvýš tol.', 1, g_klesa && q > 0.5), pocty_kroku(3), kroky_p)
    true, 'puleni', ...
        sprintf('%s Metoda půlení intervalu konverguje vždy, když je f na <a, b> spojitá a f(a)*f(b) < 0.', duvod_newton)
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
rozdil_metody = 0;
if fk ~= 0
    rozdil_metody = T(end, sloupec(je));
end
mist_x = mist;
while mist_x < 15 && abs(round(koren, mist_x) - koren) > tol_p - rozdil_metody
    mist_x = mist_x + 1;
end

% V sbírá řádky bloku VÝSLEDKY a P řádky bloku POSTUP.
V = sprintf('  rovnice f(x) = 0, kde f(x) = %s\n  interval <%s, %s>, přesnost %g\n  metoda: %s\n  důvod: %s\n', predpis(f), c(a), c(b), tol, nazvy.(volba), duvod);
P = sprintf('\n1) Existence kořene\n');
soucin = sprintf('     f(%s) = %s, f(%s) = %s, f(%s)*f(%s) = %s', c(a), c(fa), c(b), c(fb), c(a), c(b), c(fa*fb));
if bolzano && ~f_realna
    P = [P, zalom(sprintf('%s < 0\n     Funkce f ale nemá na <%s, %s> všude reálné konečné hodnoty. Není tam spojitá, takže Bolzanova věta existenci kořene nezaručuje.\n', soucin, c(a), c(b)))];
elseif bolzano && pol
    P = [P, zalom(sprintf('%s < 0\n     V bodě %s je ale |f(x)| = %s, víc než v obou krajních bodech. Funkce f tam nejspíš není spojitá, takže Bolzanovu větu nelze použít.\n', soucin, c(koren), c(abs(fk))))];
elseif bolzano
    P = [P, sprintf('%s < 0\n     f je na <%s, %s> spojitá, podle Bolzanovy věty leží v (%s, %s) kořen.\n', soucin, c(a), c(b), c(a), c(b))];
else
    P = [P, zalom(sprintf('%s není záporné, takže Bolzanova věta existenci kořene nezaručuje.\n', soucin))];
end
if hotovo && ~pol
    vysledek = sprintf('x = x_%d = %s ± %g', T(end, 1), cislo(koren, mist_x), tol);
else
    vysledek = sprintf('x ~ x_%d = %s', T(end, 1), cislo(koren, mist_x));
end
pulit = '     Je-li f(a_i)*f(x_i) < 0, je <a_(i+1), b_(i+1)> = <a_i, x_i>, jinak <x_i, b_i>.\n';

if je(1)
    if ~hotovo && isfinite(fk) && imag(fk) == 0
        W = [W, sprintf('  POZOR: Přesnost %g je menší než vzdálenost sousedních čísel s pohyblivou řádovou čárkou u kořene. Zvolte větší tol.\n', tol)];
    end
    predem = log2((b - a)/tol) - 1;
    P = [P, sprintf(['\n2) Předpis metody půlení intervalu\n     x_i = (a_i + b_i)/2, a_0 = %s, b_0 = %s\n', pulit, '     Výpočet končí, když (b_i - a_i)/2 <= %g.\n'], c(a), c(b), tol)];
    if size(T, 1) >= 2
        soucin_0 = fa*T(1, 5);
        P = [P, zalom(sprintf('     x_0 = (%s + %s)/2 = %s, f(%s) = %s, f(%s)*f(%s) = %s %s, tedy <a_1, b_1> = <%s, %s>\n', ...
            c(a), z(b), c(T(1, 4)), c(T(1, 4)), c(T(1, 5)), c(a), c(T(1, 4)), c(soucin_0), znak(soucin_0), c(T(2, 2)), c(T(2, 3))))];
    end
    i_predem = max(ceil(log2((b - a)/tol_p) - 1), 0);
    P = [P, sprintf('\n3) Počet kroků předem\n     i >= log2((b_0 - a_0)/%g) - 1 = %s, tedy i = %d\n     Počet kroků je i + 1 = %d, protože první krok počítá x_0.\n', tol, c(predem), i_predem, i_predem + 1)];
    P = [P, sprintf('\n4) Tabulka kroků\n     Sloupce jsou i, a_i, b_i, x_i, f(x_i) a (b_i - a_i)/2.\n%s', zkrat(matice(T, c, '     '), radku))];
    % Kořen je přesný jen tehdy, když výpočet skončil kvůli f(x_i) = 0 a pravidlo
    % konce ještě neplatilo. Stejně je to u Newtonovy metody a regula falsi.
    if T(end, 5) == 0 && T(end, 6) > tol_p
        P = [P, sprintf('\n5) Výsledek\n     f(x_%d) = 0, kořen je přesný: %s\n', T(end, 1), vysledek)];
    elseif hotovo
        P = [P, sprintf('\n5) Výsledek\n     (b_%d - a_%d)/2 = %s <= %g, tedy %s\n', T(end, 1), T(end, 1), c(T(end, 6)), tol, vysledek)];
    elseif ~isfinite(fk) || imag(fk) ~= 0
        P = [P, sprintf('\n5) Výsledek\n     Přesnost %g nebyla dosažena, protože f(x_%d) není reálné konečné číslo.\n     Poslední aproximace je x_%d = %s.\n', tol, T(end, 1), T(end, 1), c(T(end, 4)))];
    else
        P = [P, sprintf('\n5) Výsledek\n     Přesnost %g nebyla dosažena, protože interval <a_%d, b_%d> už půlit nejde.\n     Poslední aproximace je x_%d = %s.\n', tol, T(end, 1), T(end, 1), T(end, 1), c(T(end, 4)))];
    end
elseif je(2)
    V = [V, sprintf('  počáteční aproximace x_0 = %s\n', c(x0_n))];
    if ~fourier
        W = [W, sprintf('  POZOR: Fourierovy podmínky na <%s, %s> neplatí, takže konvergence Newtonovy metody není zaručená. Zmenšete interval nebo zvolte jinou metodu.\n', c(a), c(b))];
    end
    if df_real && d2f_real
        if isempty(x0)
            % Počáteční aproximaci vybral skript, proto se vypíše test obou krajních bodů.
            test = @(t) sprintf('f(%s)*f''''(%s) = %s*%s = %s %s', c(t), c(t), c(f(t)), z(d2f(t)), c(f(t)*d2f(t)), znak(f(t)*d2f(t)));
            if x0_ok
                zaver = sprintf('tedy x_0 = %s', c(x0_n));
            else
                zaver = 'podmínku f(x_0)*f''''(x_0) > 0 nesplňuje ani jeden krajní bod';
            end
            radek_x0 = sprintf('     %s\n     %s, %s\n', test(a), test(b), zaver);
        else
            radek_x0 = sprintf('     x_0 = %s leží v <%s, %s> a f(x_0)*f''''(x_0) = %s > 0: %s\n', c(x0_n), c(a), c(b), c(fx0*d2fx0), ano_ne{x0_ok + 1});
        end
        P = [P, zalom([sprintf('\n2) Fourierovy podmínky na <%s, %s>\n     f''(x) = %s nabývá hodnot od %s do %s, je nenulová a nemění znaménko: %s\n     f''''(x) = %s nabývá hodnot od %s do %s a nemění znaménko: %s\n', ...
            c(a), c(b), df_text, c(min(df_s)), c(max(df_s)), ano_ne{df_ok + 1}, d2f_text, c(min(d2f_s)), c(max(d2f_s)), ano_ne{d2f_ok + 1}), radek_x0])];
    else
        P = [P, zalom(sprintf('\n2) Fourierovy podmínky na <%s, %s>\n     f''(x) = %s, f''''(x) = %s\n     Derivace f'' nebo f'''' není na celém intervalu reálná a konečná.\n', c(a), c(b), df_text, d2f_text))];
    end
    P = [P, zalom(sprintf('\n3) Předpis Newtonovy metody\n     x_(i+1) = x_i - (%s)/(%s), x_0 = %s\n', dosad_x(predpis(f), 'x_i', 'x_i'), dosad_x(df_text, 'x_i', 'x_i'), c(x0_n)))];
    if size(T, 1) >= 2
        P = [P, sprintf('     x_1 = %s - %s/%s = %s\n', c(T(1, 2)), z(T(1, 3)), z(T(1, 4)), c(T(2, 2)))];
    end
    P = [P, sprintf('     Výpočet končí, když |x_(i+1) - x_i| <= %g.\n', tol)];
    P = [P, sprintf('\n4) Tabulka kroků\n     Sloupce jsou i, x_i, f(x_i), f''(x_i) a |x_i - x_(i-1)|.\n%s', zkrat(matice(T, c, '     '), radku))];
    % První řádek tabulky má v posledním sloupci NaN, proto podmínka ~(... <= tol).
    if T(end, 3) == 0 && ~(T(end, 5) <= tol)
        P = [P, sprintf('\n5) Výsledek\n     f(x_%d) = 0, kořen je přesný: %s, počet kroků %d\n', T(end, 1), vysledek, T(end, 1))];
    elseif hotovo
        P = [P, zalom(sprintf('\n5) Výsledek\n     |x_%d - x_%d| = %s <= %g, tedy %s, počet kroků %d\n', T(end, 1), T(end, 1) - 1, c(T(end, 5)), tol, vysledek, T(end, 1)))];
    else
        P = [P, sprintf('\n5) Výsledek\n     Přesnost %g nebyla dosažena.\n     Poslední aproximace je x_%d = %s.\n', tol, T(end, 1), c(T(end, 2)))];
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
        P = [P, zalom(sprintf('     f''(x) = %s nabývá na <%s, %s> hodnot od m = %s do M = %s a nemění znaménko.\n     λ = 2/(m + M) = 2/(%s + %s) = %s\n', df_text, c(a), c(b), c(m_df), c(M_df), c(m_df), z(M_df), c(lambda)))];
    end
    P = [P, zalom(sprintf('     g(x) = %s, g''(x) = %s\n', g_text, dg_text))];
    if g_real && dg_real
        P = [P, sprintf('\n3) Podmínky konvergence na <%s, %s>\n     g(x) nabývá hodnot od %s do %s, zobrazuje tedy interval do sebe: %s\n     max |g''(x)| = %s < 1: %s\n', c(a), c(b), c(min(g_s)), c(max(g_s)), ano_ne{do_sebe + 1}, c(q), ano_ne{(q < 1) + 1})];
        if x0_i < a || x0_i > b
            P = [P, sprintf('     x_0 = %s neleží v <%s, %s>, takže věta o konvergenci pro tuto počáteční aproximaci neplatí.\n', c(x0_i), c(a), c(b))];
        end
    else
        P = [P, sprintf('\n3) Podmínky konvergence na <%s, %s>\n     Funkce g nebo g'' není na celém intervalu reálná a konečná.\n', c(a), c(b))];
    end
    stred = '';
    if isempty(x0)
        stred = sprintf(' (střed <%s, %s>)', c(a), c(b));
    end
    P = [P, zalom(sprintf('\n4) Předpis metody prosté iterace\n     x_(i+1) = %s, x_0 = %s%s\n', dosad_x(g_text, 'x_i', 'x_i'), c(x0_i), stred))];
    if size(T, 1) >= 2
        P = [P, zalom(sprintf('     x_1 = g(%s) = %s = %s\n', c(x0_i), dosad_x(g_text, c(x0_i), z(x0_i)), c(T(2, 2))))];
    end
    P = [P, sprintf('     Výpočet končí, když |x_(i+1) - x_i| <= %g.\n', tol)];
    P = [P, sprintf('\n5) Tabulka kroků\n     Sloupce jsou i, x_i a |x_i - x_(i-1)|.\n%s', zkrat(matice(T, c, '     '), radku))];
    if hotovo
        P = [P, zalom(sprintf('\n6) Výsledek\n     |x_%d - x_%d| = %s <= %g, tedy %s, počet kroků %d\n', T(end, 1), T(end, 1) - 1, c(T(end, 3)), tol, vysledek, T(end, 1)))];
    elseif g_nesedi
        P = [P, sprintf('\n6) Výsledek\n     |x_%d - x_%d| = %s <= %g, ale f(x_%d) = %s.\n     Bod x_%d = %s rovnici f(x) = 0 neřeší.\n', T(end, 1), T(end, 1) - 1, c(T(end, 3)), tol, T(end, 1), c(f(T(end, 2))), T(end, 1), c(T(end, 2)))];
    else
        P = [P, sprintf('\n6) Výsledek\n     Přesnost %g nebyla dosažena.\n     Poslední aproximace je x_%d = %s.\n', tol, T(end, 1), c(T(end, 2)))];
    end
else
    P = [P, sprintf('\n2) Předpis metody regula falsi\n     x_i = (a_i*f(b_i) - b_i*f(a_i))/(f(b_i) - f(a_i)), a_0 = %s, b_0 = %s\n', c(a), c(b))];
    P = [P, zalom(sprintf('     x_0 = (%s*%s - %s*%s)/(%s - %s) = %s\n', c(a), z(fb), z(b), z(fa), c(fb), z(fa), c(T(1, 4))))];
    P = [P, sprintf([pulit, '     Výpočet končí, když |x_i - x_(i-1)| <= %g.\n     Počet kroků je i + 1 = %d, protože první krok počítá x_0.\n'], tol, T(end, 1) + 1)];
    P = [P, sprintf('\n3) Tabulka kroků\n     Sloupce jsou i, a_i, b_i, x_i, f(x_i) a |x_i - x_(i-1)|.\n%s', zkrat(matice(T, c, '     '), radku))];
    if T(end, 5) == 0 && ~(T(end, 6) <= tol)
        P = [P, sprintf('\n4) Výsledek\n     f(x_%d) = 0, kořen je přesný: %s\n', T(end, 1), vysledek)];
    elseif hotovo
        P = [P, sprintf('\n4) Výsledek\n     |x_%d - x_%d| = %s <= %g, tedy %s\n', T(end, 1), T(end, 1) - 1, c(T(end, 6)), tol, vysledek)];
    else
        P = [P, sprintf('\n4) Výsledek\n     Přesnost %g nebyla dosažena.\n     Poslední aproximace je x_%d = %s.\n', tol, T(end, 1), c(T(end, 4)))];
    end
end
pocet = pocty_kroku(je);
if hotovo && ~pol
    V = [V, sprintf('  kořen x = %s ± %g\n', cislo(koren, mist_x), tol)];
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
f_metod = arrayfun(f, x_metod);
nasly = nasly(isfinite(f_metod) & imag(f_metod) == 0 & abs(f_metod) <= max(abs(fa), abs(fb)) & x_metod >= a & x_metod <= b);
prehled = arrayfun(@(k) sprintf('%s %d', nazvy.(klice{k}), pocty_kroku(k)), nasly, 'UniformOutput', false);
if ~any(dosahly)
    prehled = {'přesnosti nedosáhla žádná metoda'};
elseif isempty(prehled)
    prehled = {sprintf('kořen v intervalu <%s, %s> nenašla žádná metoda', c(a), c(b))};
end
V = [V, sprintf('  počet kroků: %d\n  počty kroků všech metod: %s\n', pocet, strjoin(prehled, ', '))];

fprintf('================ VÝSLEDKY ================\n%s', zalom([na_papir(V), W]));
fprintf('==========================================\n');
fprintf('\n================ POSTUP ==================%s', na_papir(P));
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
x0_skript = [];
if je(2)
    x0_skript = x0_n;
elseif je(3)
    x0_skript = x0_i;
end
vypis_skript(skript_rovnice(f, a, b, tol, volba, x0_skript, df, d2f, g, dg, sestrojena));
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
    m = numel(baze);
    if m > pocet
        error('Úloha 4: neznámých koeficientů je %d, ale bodů jen %d. Zadejte menší stupen nebo víc bodů.', m, pocet);
    end
    nazvy_f = cellfun(@predpis, baze, 'UniformOutput', false);
else
    m = S.stupen + 1;
    if m > pocet
        error('Úloha 4: neznámých koeficientů je %d, ale bodů jen %d. Zadejte menší stupen nebo víc bodů.', m, pocet);
    end
    baze = arrayfun(@(j) @(t) t^(j - 1), 1:m, 'UniformOutput', false);
    nazvy_f = [{'1', 'x'}, arrayfun(@(j) sprintf('x^%d', j), 2:S.stupen, 'UniformOutput', false)];
    nazvy_f = nazvy_f(1:m);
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
    elseif isempty(regexp(nazvy_f{j}, '[+\-*/ ]', 'once')) || ~isempty(regexp(nazvy_f{j}, '^[a-zA-Z]\w*\([^()]+\)$', 'once'))
        cleny{j} = ['*', nazvy_f{j}];
    else
        cleny{j} = ['*(', nazvy_f{j}, ')'];
    end
end
model = strjoin(arrayfun(@(j) sprintf('a_%d%s', j, cleny{j}), 1:m, 'UniformOutput', false), ' + ');
model_i = regexprep(model, '\<x\>', 'x_i');
radek_A = strjoin(regexprep(nazvy_f, '\<x\>', 'x_i'), ', ');

B = A.'*A;
B(isfinite(B) & abs(B) <= 1e2*eps*(abs(A).'*abs(A))) = 0;
d = A.'*y(:);
d(isfinite(d) & abs(d) <= 1e2*eps*(abs(A).'*abs(y(:)))) = 0;
cond_B = Inf;
if all(isfinite(B(:)))
    cond_B = cond(B);
end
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
    if abs(s) <= 1e2*eps*max(abs(x))
        s = 0;
    end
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
% Složka rezidua na úrovni zaokrouhlení rozdílu y - A*a je šum zaokrouhlení.
r(abs(r) <= 1e3*eps*(abs(y(:)) + abs(A)*abs(a))) = 0;
funkce_text = zapis_soucet(a, cleny, c);

if ma_cil
    f_cil = cellfun(@(g) g(x_cil), baze);
    if ~all(isfinite(f_cil) & imag(f_cil) == 0)
        j = find(~isfinite(f_cil) | imag(f_cil) ~= 0, 1);
        error('Úloha 4: f_%d(x) = %s nemá v bodě x_cil = %s reálnou konečnou hodnotu.', j, nazvy_f{j}, c(x_cil));
    end
end

% V sbírá řádky bloku VÝSLEDKY, W řádky POZOR a P řádky bloku POSTUP.
koef_text = koeficienty(a);
if ~isfield(S, 'baze') && m == 2
    koef_text = sprintf('a_1 = %s (absolutní člen), a_2 = %s (směrnice)', c(a(1)), c(a(2)));
end
V = sprintf('  metoda nejmenších čtverců\n  body x_1, ..., x_%d: %s\n  hodnoty y_1, ..., y_%d: %s\n  model: y = %s\n  y(x) = %s\n  koeficienty: %s\n', ...
    pocet, seznam(x), pocet, seznam(y), model, funkce_text, koef_text);
W = pozor_zadani([x, y, x_cil], mist);
% Koeficient se hlásí, když eliminace selže nebo se vypsaný koeficient liší od přesnějšího
% a rozdíl není jen šum zaokrouhlení menší než tisícina jednotky posledního místa.
if any(~isfinite(a)) || (~isequal(arrayfun(c, a, 'UniformOutput', false), arrayfun(c, kontrola, 'UniformOutput', false)) && max(abs(a - kontrola)) > 1e-3*10^(-mist))
    presnejsi = koeficienty(kontrola);
    if ma_cil
        presnejsi = sprintf('%s, y(%s) = %s', presnejsi, c(x_cil), c(f_cil*kontrola));
    end
    rk = y(:) - A*kontrola;
    W = [W, sprintf('  POZOR: Normální rovnice je špatně podmíněná, cond(A''*A) = %.4g, a koeficienty z Gaussovy eliminace se od přesnějšího výpočtu liší už ve vypsaných místech. Přesnější výpočet bez normální rovnice dává %s a reziduum ||r|| = %s.\n', cond_B, presnejsi, c(norm(rk)))];
end
% Řádek soustavy se vypíše jako řádek B, svislá čára a prvek c.
radky_B = regexp(matice(B, p, '     '), '[^\n]+', 'match');
radky_c = regexp(matice(d, p, ''), '[^\n]+', 'match');
soustava = cellfun(@(b, v) sprintf('%s  |%s\n', b, v), radky_B, radky_c, 'UniformOutput', false);
soustava = [soustava{:}];
if isfield(S, 'baze')
    P = [zalom(sprintf('\n1) Přibližné rovnice\n     Hledá se y = %s. Každý bod dává rovnici %s ≈ y_i,\n     která platí jen přibližně. Maticově A*a ≈ y, kde řádek i matice A je %s.\n     Vpravo je sloupec y:\n', ...
        model, model_i, radek_A)), matice([A, y(:)], p, '     ')];
    P = [P, zalom(sprintf('\n2) Normální rovnice B*a = c, B = A''*A, c = A''*y\n     Prvek B_jk je součet f_j(x_i)*f_k(x_i) přes všechny body, prvek c_j je součet f_j(x_i)*y_i.\n')), ...
        sprintf('%s     cond(B) = %.4g\n', soustava, cond_B)];
    krok = 2;
else
    % Prvek B_jk je součet x_i^(j+k-2) a prvek c_j součet x_i^(j-1)*y_i, takže stačí vypsat
    % součty mocnin x_i do 2*(m - 1) a součty x_i^k*y_i do m - 1.
    mocnina = @(k) regexprep(sprintf('x_i^%d', k), '\^1$', '');
    soucty = [{sprintf('n = %s', p(B(1, 1)))}, ...
        arrayfun(@(k) sprintf('Σ%s = %s', mocnina(k), p(B(min(k + 1, m), k + 2 - min(k + 1, m)))), 1:2*(m - 1), 'UniformOutput', false), ...
        {sprintf('Σy_i = %s', p(d(1)))}, ...
        arrayfun(@(k) sprintf('Σ%s*y_i = %s', mocnina(k), p(d(k + 1))), 1:m-1, 'UniformOutput', false)];
    P = [sprintf('\n1) Normální rovnice B*a = c, B = A''*A, c = A''*y\n'), zalom(sprintf('     Hledá se y = %s.\n     %s\n', model, strjoin(soucty, ', '))), ...
        sprintf('%s     cond(B) = %.4g\n', soustava, cond_B)];
    krok = 1;
end
krok = krok + 1;
P = [P, sprintf('\n%d) Řešení normální rovnice Gaussovou eliminací s částečnou pivotací\n%s     y(x) = %s\n', krok, eliminace, funkce_text)];
if ma_cil
    hodnota = f_cil*a;
    cleny_cil = cellfun(@(t) dosad_x(t, c(x_cil), z(x_cil)), cleny, 'UniformOutput', false);
    V = [V, sprintf('  y(%s) = %s\n', c(x_cil), c(hodnota))];
    krok = krok + 1;
    P = [P, zalom(sprintf('\n%d) Hodnota v bodě x = %s\n     y(%s) = %s = %s\n', krok, c(x_cil), c(x_cil), zapis_soucet(a, cleny_cil, c), c(hodnota)))];
end
r2 = sum(r.^2);
V = [V, sprintf('  reziduum ||r|| = %s, ||r||^2 = %s\n', c(norm(r)), c(r2))];
krok = krok + 1;
ctverce = arrayfun(@(v) [z(v), '^2'], r.', 'UniformOutput', false);
if pocet > 8
    ctverce = [ctverce(1:2), {'...'}, ctverce(end)];
end
P = [P, zalom(sprintf('\n%d) Reziduum\n     r_i = y_i - y(x_i): %s\n     ||r||^2 = %s = %s\n     ||r|| = sqrt(%s) = %s\n', krok, seznam(r.'), strjoin(ctverce, ' + '), c(r2), c(r2), c(norm(r))))];

fprintf('================ VÝSLEDKY ================\n%s', zalom([na_papir(V), W]));
fprintf('==========================================\n');
fprintf('\n================ POSTUP ==================%s', na_papir(P));
fprintf('\n================ KONTROLA, NA PAPÍR NEPATŘÍ ================\n');
fprintf('  %s %s.\n', kontrola_text, koeficienty(kontrola));
fprintf('  Největší rozdíl koeficientů proti výsledku skriptu je %.2e.\n', max(abs(kontrola - a)));
vypis_skript(skript_mnc(x, y, isfield(S, 'baze'), baze, volba_nebo(S, 'stupen', 0), ma_cil, x_cil));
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
    y_sit(imag(y_sit) ~= 0) = NaN;
    figure(4);
    plot(x, y, 'ro', x_sit, real(y_sit), 'b-', bod{:}, 'k*');
    grid on;
    xlabel('x');
    ylabel('y');
end
end

function [x, text] = gauss_s_postupem(G, mist, nuly, jmena, popis_matice, rezim)
% GAUSS_S_POSTUPEM řeší soustavu s rozšířenou maticí G Gaussovou eliminací s částečnou
% pivotací, jako funkce gauss.m ze cvičení cv06_spline_mnc, a vrátí řešení i text postupu.
% Neznámou j, pro kterou je nuly(j) true, zapíše jako 0, protože její vypočtená hodnota
% je jen šum zaokrouhlení.
% Pivotem je v každém sloupci prvek s největší absolutní hodnotou, protože malý pivot
% zvětšuje zaokrouhlovací chybu.
% Režim 'plny' vypíše každý multiplikátor na vlastní řádek a matici po každém sloupci.
% Režim 'radek' vypíše multiplikátory sloupce na jeden řádek. Režim 'souhrn' navíc
% vynechá matice po jednotlivých sloupcích a vypíše jen matici po přímém chodu, protože
% velká soustava splajnu by jinak zabrala stovky řádků.
c = @(v) platne(v, mist);
z = @(v) regexprep(platne(v, mist), '^(-.*)$', '($1)');
m = size(G, 1);
if nargin < 4 || isempty(jmena)
    jmena = arrayfun(@(j) sprintf('a_%d', j), 1:m, 'UniformOutput', false);
end
if nargin < 5
    popis_matice = '';
end
if nargin < 6
    rezim = 'plny';
end
souhrn = strcmp(rezim, 'souhrn');
kroky = cell(1, m);
for k = 1:m-1
    [~, p] = max(abs(G(k:m, k)));
    p = p + k - 1;
    if ~isfinite(G(p, k)) || G(p, k) == 0
        x = NaN(m, 1);
        text = '';
        return;
    end
    if p ~= k
        G([k, p], :) = G([p, k], :);
        po_vymene = '';
        if ~souhrn
            po_vymene = matice(G, c, '       ');
        end
        pivot = [sprintf('     Sloupec %d: výměna řádků %d a %d, pivot je %s.\n', k, k, p, c(G(k, k))), po_vymene];
    else
        pivot = sprintf('     Sloupec %d: pivot je %s.\n', k, c(G(k, k)));
    end
    nenulove = find(G(k+1:m, k) ~= 0).' + k;
    if isempty(nenulove)
        kroky{k} = [pivot, sprintf('       Pod pivotem jsou už samé nuly.\n')];
    else
        l = G(k+1:m, k)/G(k, k);
        if m >= 10
            ind = @(i) sprintf('(%d,%d)', i, k);
            obecny = sprintf('l_(i,%d)', k);
        else
            ind = @(i) sprintf('%d%d', i, k);
            obecny = sprintf('l_i%d', k);
        end
        if strcmp(rezim, 'plny')
            nasobky = arrayfun(@(i) sprintf('       řádek %d - l_%s*řádek %d, multiplikátor l_%s = %s/%s = %s\n', i, ind(i), k, ind(i), z(G(i, k)), z(G(k, k)), c(l(i - k))), nenulove, 'UniformOutput', false);
            nasobky = [nasobky{:}];
        else
            nasobky = strjoin(arrayfun(@(i) sprintf('l_%s = %s/%s = %s', ind(i), z(G(i, k)), z(G(k, k)), c(l(i - k))), nenulove, 'UniformOutput', false), ', ');
            nasobky = sprintf('       %s (řádek i - %s*řádek %d)\n', nasobky, obecny, k);
        end
        pred = G(k+1:m, :);
        G(k+1:m, :) = pred - l*G(k, :);
        G(k+1:m, :) = G(k+1:m, :).*(abs(G(k+1:m, :)) > 1e2*eps*(abs(pred) + abs(l*G(k, :))));
        G(k+1:m, k) = 0;
        kroky{k} = [pivot, zalom(nasobky)];
        if ~souhrn
            kroky{k} = [kroky{k}, matice(G, c, '       ')];
        end
    end
end
if souhrn
    kroky{m} = [sprintf('     Matice po přímém chodu:\n'), matice(G, c, '       ')];
end
x = zeros(m, 1);
radky = cell(1, m);
for j = m:-1:1
    if ~isfinite(G(j, j)) || G(j, j) == 0
        x = NaN(m, 1);
        text = '';
        return;
    end
    if ~nuly(j)
        x(j) = (G(j, m + 1) - G(j, j+1:m)*x(j+1:m, 1))/G(j, j);
    end
    nenulove_s = find(G(j, j+1:m) ~= 0) + j;
    odecet = strjoin(arrayfun(@(k) sprintf(' - %s*%s', z(G(j, k)), z(x(k))), nenulove_s, 'UniformOutput', false), '');
    citatel = z(G(j, m + 1));
    if ~isempty(nenulove_s)
        citatel = ['(', c(G(j, m + 1)), odecet, ')'];
    end
    radky{m + 1 - j} = sprintf('       %s = %s/%s = %s\n', jmena{j}, citatel, z(G(j, j)), c(x(j)));
end
prima = '';
if ~isempty(popis_matice)
    prima = sprintf('     Přímý chod. Rozšířená matice je %s.\n', popis_matice);
end
if m == 1
    prima = sprintf('     Soustava je jediná rovnice, takže přímý chod nic nemění.\n');
end
text = [prima, kroky{:}, sprintf('     Zpětná substituce.\n'), zalom([radky{:}])];
end

function [x_i, vahy, nasobek] = uzly_kvadratury(metoda, a, b, n)
% UZLY_KVADRATURY vrátí body, váhy a násobek součtu obdélníkové, lichoběžníkové nebo
% Simpsonovy metody pro n podintervalů.
h = (b - a)/n;
switch metoda
    case 'obdelnik'
        x_i = a + h/2 + (0:n-1)*h;
        vahy = ones(1, n);
        nasobek = h;
    case 'lichobeznik'
        x_i = a + (0:n)*h;
        vahy = [1/2, ones(1, n - 1), 1/2];
        nasobek = h;
    case 'simpson'
        x_i = a + (0:n)*h;
        vahy = 2*ones(1, n + 1);
        vahy(2:2:end) = 4;
        vahy([1, end]) = 1;
        nasobek = h/3;
end
end

function text = clen_kvadratury(vaha, hodnota)
% CLEN_KVADRATURY zapíše člen součtu kvadratury: f(x_0)/2 pro váhu 1/2, 4*f(x_1) pro váhu 4.
if vaha == 1
    text = hodnota;
elseif vaha == 0.5
    text = [hodnota, '/2'];
else
    text = sprintf('%g*%s', vaha, hodnota);
end
end

function [I, soucet, f_i] = soucet_kvadratury(f, x_i, vahy, nasobek)
% SOUCET_KVADRATURY vrátí přibližnou hodnotu integrálu, vážený součet a funkční hodnoty.
% Hodnotu a součet na úrovni šumu zaokrouhlení zapíše jako nulu. Když f v některém bodě
% nemá reálnou konečnou hodnotu, vrátí I = NaN.
f_i = arrayfun(f, x_i);
if ~all(isfinite(f_i) & imag(f_i) == 0)
    I = NaN;
    soucet = NaN;
    return;
end
f_i(abs(f_i) <= 1e2*eps*max(abs(f_i))) = 0;
soucet = sum(vahy.*f_i);
if abs(soucet) <= 1e2*eps*sum(abs(vahy.*f_i))
    soucet = 0;
end
I = nasobek*soucet;
end

function text = zapis_polynom(koef, cleny, c)
% ZAPIS_POLYNOM zapíše polynom jako zapis_soucet, ale vynechá členy s nulovým koeficientem
% a koeficient 1 u mocniny x napíše jen jako znaménko, tedy x^2 místo 1*x^2.
k = find(koef ~= 0);
if isempty(k)
    text = c(0);
    return;
end
text = regexprep(zapis_soucet(koef(k), cleny(k), c), '(^|[ -])1\*', '$1');
end

function text = dosad_mocniny(koef, x, c, z)
% DOSAD_MOCNINY zapíše součet koef(1) + koef(2)*x + koef(3)*x^2 + ... s dosazeným číslem x.
cleny = [{'', ['*', z(x)]}, arrayfun(@(p) sprintf('*%s^%d', z(x), p), 2:numel(koef)-1, 'UniformOutput', false)];
text = zapis_polynom(koef, cleny, c);
end

function text = zavorka_x(t, c)
% ZAVORKA_X zapíše činitel x - t: pro t = 0 jen x a pro záporné t jako (x + |t|).
if t == 0
    text = 'x';
elseif t < 0
    text = sprintf('(x + %s)', c(-t));
else
    text = sprintf('(x - %s)', c(t));
end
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
info = functions(h);
text = func2str(h);
if strcmp(info.type, 'simple')
    text = [text, '(x)'];
    return;
end
casti = regexp(text, '^@\((\w+)\)\s*(.*)$', 'tokens', 'once');
if ~isempty(casti)
    text = regexprep(casti{2}, ['\<', casti{1}, '\>'], 'x');
end
end

function text = dosad_x(vyraz, val_c, val_z)
% DOSAD_X dosadí číslo do předpisu funkce v proměnné x bez zbytečných závorek u (x).
text = regexprep(vyraz, '\(\s*x\s*\)', ['(', val_c, ')']);
text = regexprep(text, '\<x\>', val_z);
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
    text = cislo(v, max(mist, max(mist, 1) - 1 - r));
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

function text = na_papir(text)
% NA_PAPIR přepíše vzorce v textu pro papír do zápisu, který uživatel zvolil 2026-12-09:
% e^x, ln x, √2, x², π, 5x, a · b a znaménko −. Indexy jako x_(i+1), čísla jako 1e-06 a
% spojovník ve slově jako Je-li zůstanou beze změny. Řádek, který převod prodlouží přes
% 90 znaků, znovu rozdělí funkcí zalom. Řádky POZOR, KONTROLA a SKRIPT DO WORKSHEETU
% tato funkce nedostane, protože ukazují, co se píše do MATLABu.
% Převádí se celý text najednou, protože funkce zalom mohla vzorec rozdělit na dva řádky.
% Převod žádný konec řádku nepřidá ani neubere, takže řádky lze porovnat po jednom.
stare = regexp(text, '\n', 'split');
radky = regexp(papir_text(text), '\n', 'split');
for k = find(cellfun(@numel, stare) <= 90 & cellfun(@numel, radky) > 90)
    radky{k} = zalom(radky{k});
end
text = strjoin(radky, newline);
end

function t = papir_text(t)
% PAPIR_TEXT převede text pro funkci na_papir. Části, které se měnit nemají, nahradí
% značkou char(2) číslo char(3) a na konci je vrátí. Tečka před operátorem z
% vektorového zápisu funkce (x.^2, 1./x) se vynechá.
pismeno = '[a-zA-ZáčďéěíňóřšťúůýžÁČĎÉĚÍŇÓŘŠŤÚŮÝŽ]';
t = regexprep(t, '\.(?=[\^*/])', '');
t = regexprep(t, '(?<![\w.])pi(?!\w)', 'π');
[t, schovane] = schovej(t, '_\([^()]*\)', {});
[t, schovane] = schovej(t, '(?<![\w.])\d+(\.\d+)?[eE][+-]?\d+', schovane);
[t, schovane] = schovej(t, ['(?<=', pismeno, '{2})-(?=', pismeno, ')'], schovane);
% Znaménko za operandem je binární a dostane mezery, jinak je to unární minus. Závorka
% uvnitř [] v lookbehind a lookahead musí mít zpětné lomítko, protože regexprep
% v MATLABu R2026b jinak vzor bez chyby přeskočí.
operand = sprintf('(?<=[\\w\\)''²³|π%c])', 3);
t = regexprep(t, [operand, '- *'], ' - ');
t = strrep(strrep(t, ' - ', ' − '), '-', '−');
t = regexprep(t, [operand, '\+(?=[\w\(π−', char(2), '])'], ' + ');
t = papir_funkce(t);
t = regexprep(t, '\^2(?!\d|\.\d)', '²');
t = regexprep(t, '\^3(?!\d|\.\d)', '³');
% Násobek, který začíná číslem, se píše bez tečky před jednopísmennou proměnnou nebo
% funkcí (5x, 4f(x_1), 2e^x, 2√3) a s mezerou před goniometrickou funkcí a ln (8 ln x).
% Před delším názvem jako abs nebo Inf a před samotným e zůstane tečka. Číslo za ^, /
% nebo uvnitř názvu násobkem není.
cislo_vzor = sprintf('(?<![\\w.^/²³%c%c])(\\d+(\\.\\d+)?)\\*', 2, 3);
t = regexprep(t, [cislo_vzor, '(?=(ln|sinh|cosh|tanh|asin|acos|atan|sin|cos|tan|cot)[ \(])'], '$1 ');
t = regexprep(t, [cislo_vzor, '(?=[a-df-zA-Z](?![a-zA-Z])|e\^|√)'], '$1');
t = regexprep(t, ' *\* *', ' · ');
for k = numel(schovane):-1:1
    t = strrep(t, sprintf('%c%d%c', 2, k, 3), schovane{k});
end
end

function [t, schovane] = schovej(t, vzor, schovane)
% SCHOVEJ nahradí každý výskyt vzoru značkou char(2) číslo char(3) a text výskytu
% připojí na konec seznamu schovane.
[nalezy, casti] = regexp(t, vzor, 'match', 'split');
if isempty(nalezy)
    return;
end
znacky = arrayfun(@(k) sprintf('%c%d%c', 2, numel(schovane) + k, 3), 1:numel(nalezy), 'UniformOutput', false);
t = strjoin(casti, znacky);
schovane = [schovane, nalezy];
end

function t = papir_funkce(t)
% PAPIR_FUNKCE přepíše exp, sqrt, log a goniometrické funkce. Argument z jednoho čísla
% nebo jedné proměnné ztratí závorky (cos x, e^0.5, √2), jinak závorky zůstanou. Za
% funkcí s mocninou a ve funkci v exponentu se celý zápis uzavře do závorek, protože
% cos x^2, √x² nebo 2^e^x by znamenaly něco jiného. Funkce se přepisují odzadu, takže vnořená funkce je už přepsaná, když se posuzuje
% argument vnější funkce.
zacatky = regexp(t, '(?<![\w.])(asinh|acosh|atanh|asin|acos|atan|sinh|cosh|tanh|sqrt|exp|log|sin|cos|tan|cot)\(', 'start');
jeden = sprintf('^(\\d+(\\.\\d+)?|[a-zA-Z]\\w*(%c\\d+%c)?)$', 2, 3);
for k = numel(zacatky):-1:1
    otevreno = zacatky(k) + find(t(zacatky(k):end) == '(', 1) - 1;
    hloubka = cumsum((t(otevreno:end) == '(') - (t(otevreno:end) == ')'));
    zavreno = otevreno + find(hloubka == 0, 1) - 1;
    if isempty(zavreno)
        continue;
    end
    jmeno = t(zacatky(k):otevreno - 1);
    vnitrek = t(otevreno + 1:zavreno - 1);
    zbytek = t(zavreno + 1:end);
    if isempty(regexp(vnitrek, jeden, 'once'))
        argument = ['(', vnitrek, ')'];
    else
        argument = vnitrek;
    end
    switch jmeno
        case 'exp'
            novy = ['e^', argument];
        case 'sqrt'
            novy = ['√', argument];
        otherwise
            if strcmp(jmeno, 'log')
                jmeno = 'ln';
            end
            if argument(1) == '('
                novy = [jmeno, argument];
            else
                novy = [jmeno, ' ', argument];
            end
    end
    mocnina = startsWith(zbytek, '^') && ~(novy(end) == ')' && ~any(strcmp(jmeno, {'exp', 'sqrt'})));
    v_exponentu = zacatky(k) > 1 && t(zacatky(k) - 1) == '^';
    if mocnina || v_exponentu
        t = [t(1:zacatky(k) - 1), '(', novy, ')', zbytek];
    else
        t = [t(1:zacatky(k) - 1), novy, zbytek];
    end
end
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


%% ========================================================================
%  SAMOSTATNÝ SKRIPT DO WORKSHEETU
% =========================================================================
function vypis_skript(kod)
% VYPIS_SKRIPT vypíše samostatný spustitelný skript pro zkopírování do vlastního souboru.
fprintf('\n================ SKRIPT DO WORKSHEETU ================\n');
fprintf('%s', kod);
fprintf('======================================================\n');
end

function text = kod_cislo(v)
% KOD_CISLO zapíše číslo v jako přesný literál MATLABu s co nejméně číslicemi.
if isnan(v)
    text = 'NaN';
elseif isinf(v)
    if v > 0
        text = 'Inf';
    else
        text = '-Inf';
    end
elseif v == 0
    text = '0';
else
    text = sprintf('%.15g', v);
    if str2double(text) ~= v
        text = sprintf('%.17g', v);
    end
end
end

function text = kod_vektor(v)
% KOD_VEKTOR zapíše vektor čísel jako řádkový literál MATLABu.
v = v(:).';
text = ['[', strjoin(arrayfun(@kod_cislo, v, 'UniformOutput', false), ', '), ']'];
end

function text = kod_matice(A)
% KOD_MATICE zapíše dvourozměrnou reálnou matici jako literál MATLABu.
if isempty(A)
    text = sprintf('zeros(%d, %d)', size(A, 1), size(A, 2));
    return;
end
radky = arrayfun(@(i) strjoin(arrayfun(@kod_cislo, A(i, :), 'UniformOutput', false), ', '), 1:size(A, 1), 'UniformOutput', false);
text = ['[', strjoin(radky, '; '), ']'];
end

function text = kod_hodnota(val)
% KOD_HODNOTA zapíše zachycenou proměnnou jako spustitelný literál MATLABu, nebo prázdný text.
text = '';
if isnumeric(val) && isreal(val)
    if isscalar(val)
        text = kod_cislo(val);
    elseif ismatrix(val)
        text = kod_matice(val);
    end
elseif isnumeric(val) && isscalar(val)
    text = sprintf('%s + (%s)*1i', kod_cislo(real(val)), kod_cislo(imag(val)));
elseif islogical(val) && isscalar(val)
    if val
        text = 'true';
    else
        text = 'false';
    end
elseif ischar(val) && (isrow(val) || isempty(val)) && size(val, 1) <= 1
    text = ['''', strrep(val, '''', ''''''), ''''];
elseif isstring(val) && isscalar(val) && ~ismissing(val)
    text = ['"', strrep(char(val), '"', '""'), '"'];
end
end

function [text, zapsano] = kod_funkce(jmeno, h, zapsano)
% KOD_FUNKCE převede handle funkce h na spustitelné řádky MATLABu včetně zachycených
% proměnných z pracovního prostoru anonymní funkce.
if nargin < 3
    zapsano = struct();
end
info = functions(h);
if ~strcmp(info.type, 'anonymous')
    text = sprintf('%s = @(x) %s(x);\n', jmeno, info.function);
    zapsano.(jmeno) = h;
    return;
end
vyraz = regexprep(func2str(h), '^(@\(\w+\))(\S)', '$1 $2');
radky_h = {};
radky_v = {};
if isfield(info, 'workspace') && ~isempty(info.workspace)
    pocet = sum(cellfun(@(w) isstruct(w)*numel(fieldnames(w)), info.workspace));
    radky_h = cell(1, pocet);
    radky_v = cell(1, pocet);
    qh = 0;
    qv = 0;
    % Nejprve se zapíšou vnořené funkce a teprve potom vlastní proměnné funkce h,
    % aby vnořená funkce nepřepsala hodnotu stejně pojmenované proměnné vnější funkce.
    for k = 1:numel(info.workspace)
        ws = info.workspace{k};
        if ~isstruct(ws)
            continue;
        end
        pole = fieldnames(ws);
        for p = 1:numel(pole)
            fn = pole{p};
            if isempty(regexp(vyraz, ['\<', fn, '\>'], 'once'))
                continue;
            end
            val = ws.(fn);
            if isa(val, 'function_handle')
                if isfield(zapsano, fn) && isequaln(zapsano.(fn), val)
                    continue;
                end
                qh = qh + 1;
                [radky_h{qh}, zapsano] = kod_funkce(fn, val, zapsano);
            end
        end
    end
    for k = 1:numel(info.workspace)
        ws = info.workspace{k};
        if ~isstruct(ws)
            continue;
        end
        pole = fieldnames(ws);
        for p = 1:numel(pole)
            fn = pole{p};
            if isempty(regexp(vyraz, ['\<', fn, '\>'], 'once'))
                continue;
            end
            val = ws.(fn);
            if isa(val, 'function_handle')
                continue;
            end
            if isfield(zapsano, fn) && isequaln(zapsano.(fn), val)
                continue;
            end
            lit = kod_hodnota(val);
            if ~isempty(lit)
                qv = qv + 1;
                radky_v{qv} = sprintf('%s = %s;\n', fn, lit);
                zapsano.(fn) = val;
            end
        end
    end
    radky_h = radky_h(1:qh);
    radky_v = radky_v(1:qv);
end
text = [radky_h{:}, radky_v{:}, sprintf('%s = %s;\n', jmeno, vyraz)];
zapsano.(jmeno) = h;
end

function text = uklid_vestavene(zapsano, vynechat)
% UKLID_VESTAVENE vymaže zachycené pomocné proměnné, které by ve skriptu zastínily
% vestavěné funkce MATLABu (například sum, max, min nebo norm).
vestavene = {'sum', 'max', 'min', 'norm', 'abs', 'linspace', 'poly', 'polyval', 'conv', 'diff', ...
    'sort', 'disp', 'reshape', 'zeros', 'ones', 'numel', 'ceil', 'floor', 'round', ...
    'real', 'imag', 'isfinite', 'all', 'any', 'find', 'fprintf', 'arrayfun', 'cellfun', ...
    'fminbnd', 'optimset', 'num2str', 'diag', 'fliplr', 'prod', 'eps', 'Inf', 'NaN'};
koliduji = intersect(setdiff(fieldnames(zapsano), vynechat), vestavene);
if isempty(koliduji)
    text = '';
else
    text = sprintf('clear %s;\n', strjoin(koliduji, ' '));
end
end

function kod = skript_integral(f, a, b, n, tol, metoda, dkf, M, rad, konst, mist)
% SKRIPT_INTEGRAL sestaví samostatný skript MATLABu pro úlohu 1.
[f_kod, zapsano] = kod_funkce('f', f);
ma_chybu = any(strcmp(metoda, {'obdelnik', 'lichobeznik', 'simpson'})) && ~isempty(dkf) && isfinite(M);
dkf_kod = '';
vynechat = {'f'};
if ma_chybu
    jmeno_d = sprintf('d%df', rad);
    [dkf_kod, zapsano] = kod_funkce(jmeno_d, dkf, zapsano);
    vynechat = {'f', jmeno_d};
end
uklid = uklid_vestavene(zapsano, vynechat);
kod = sprintf('%% Výpočet integrálu (%s)\nclear;\n%s%s%sa = %s;\nb = %s;\n', metoda, f_kod, dkf_kod, uklid, kod_cislo(a), kod_cislo(b));
if any(strcmp(metoda, {'obdelnik', 'lichobeznik', 'simpson'}))
    kod = [kod, sprintf('n = %d;\n\n%% 1) Délka podintervalu, body, funkční hodnoty a přibližná hodnota integrálu\nh = (b - a)/n;\n', n)];
    switch metoda
        case 'obdelnik'
            bod_j = 's_i';
            uzly_kod = sprintf('s_i = a + h/2 + (0:n-1)*h;\nvahy = ones(1, n);\nf_i = arrayfun(f, s_i);\nf_i(abs(f_i) <= 1e2*eps*max(abs(f_i))) = 0;\nI = h*sum(vahy.*f_i);\n');
        case 'lichobeznik'
            bod_j = 'x_i';
            uzly_kod = sprintf('x_i = a + (0:n)*h;\nvahy = [1/2, ones(1, n - 1), 1/2];\nf_i = arrayfun(f, x_i);\nf_i(abs(f_i) <= 1e2*eps*max(abs(f_i))) = 0;\nI = h*sum(vahy.*f_i);\n');
        case 'simpson'
            bod_j = 'x_i';
            uzly_kod = sprintf('x_i = a + (0:n)*h;\nvahy = 2*ones(1, n + 1);\nvahy(2:2:end) = 4;\nvahy([1, end]) = 1;\nf_i = arrayfun(f, x_i);\nf_i(abs(f_i) <= 1e2*eps*max(abs(f_i))) = 0;\nI = (h/3)*sum(vahy.*f_i);\n');
    end
    kod = [kod, uzly_kod, sprintf('fprintf(''  i %12s %12s   váha\\n'');\n', bod_j, sprintf('f(%s)', bod_j))];
    if n <= 20
        kod = [kod, sprintf('for k = 1:numel(%s)\n    fprintf(''%%3d %%12.%df %%12.%df %%6g\\n'', k - 1, %s(k), f_i(k), vahy(k));\nend\n', bod_j, mist, mist, bod_j)];
    else
        kod = [kod, sprintf('for k = [1:3, numel(%s)-2:numel(%s)]\n    fprintf(''%%3d %%12.%df %%12.%df %%6g\\n'', k - 1, %s(k), f_i(k), vahy(k));\nend\n', bod_j, bod_j, mist, mist, bod_j)];
    end
    kod = [kod, sprintf('fprintf(''h = %%.10g, I = %%.10g\\n'', h, I);\n')];
    if ma_chybu
        if rad == 4
            n_radek = 'n_tol = max(2, 2*ceil(n_presne/2));';
        else
            n_radek = 'n_tol = max(1, ceil(n_presne));';
        end
        kod = [kod, sprintf('\n%% 2) Maximum derivace řádu %d, odhad chyby a potřebné n\ntol = %s;\n', rad, kod_cislo(tol))];
        kod = [kod, sprintf('x_sit = linspace(a, b, 2001);\n[M, kde] = max(abs(arrayfun(%s, x_sit)));\n', jmeno_d)];
        kod = [kod, sprintf('[~, minus_M] = fminbnd(@(t) -abs(%s(t)), x_sit(max(kde - 1, 1)), x_sit(min(kde + 1, end)), optimset(''TolX'', 1e-12*max(1, abs(x_sit(kde))), ''Display'', ''off''));\nM = max(M, -minus_M);\n', jmeno_d)];
        kod = [kod, sprintf('if M > 0 && M < 1e10 && isfinite(M*10^%d)\n    M = ceil(M*10^%d*(1 - 4*eps))/10^%d;\nend\n', mist, mist, mist)];
        kod = [kod, sprintf('chyba = (b - a)/%d*M*h^%d;\nn_presne = ((b - a)^%d*M/(%d*tol))^(1/%d);\n%s\n', konst, rad, rad + 1, konst, rad, n_radek)];
        kod = [kod, sprintf('fprintf(''M%d = %%.10g, |chyba| <= %%.10g, n_tol = %%d\\n'', M, chyba, n_tol);\n', rad)];
        uzly_tol = regexprep(uzly_kod, {'\<n\>', '\<h\>', '\<I\>'}, {'n_tol', 'h_tol', 'I_tol'});
        uzly_tol_ods = ['    ', strrep(uzly_tol(1:end-1), newline, [newline, '    ']), newline];
        kod = [kod, sprintf('\n%% 3) Integrál pro n = n_tol\nif isfinite(n_tol) && n_tol <= 1e6\n    h_tol = (b - a)/n_tol;\n%s    fprintf(''I pro n_tol = %%.10g\\n'', I_tol);\nend\n', uzly_tol_ods)];
    end
elseif strcmp(metoda, 'zdvojovani') || strcmp(metoda, 'zdvojovani_obdelnik')
    kod = [kod, sprintf('tol = %s;\n\n%% Zdvojnásobování počtu podintervalů\n', kod_cislo(tol))];
    if strcmp(metoda, 'zdvojovani_obdelnik')
        kod = [kod, sprintf('Q = (b - a)*f((a + b)/2);\nk = 0;\nrozdil = Inf;\nwhile rozdil > tol && k < 20\n    k = k + 1;\n    h_k = (b - a)/2^k;\n    Q_nove = h_k*sum(arrayfun(f, a + (1:2:2^(k+1)-1)*h_k/2));\n    rozdil = abs(Q_nove - Q);\n    Q = Q_nove;\n    if ~isfinite(rozdil)\n        break;\n    end\nend\nI = Q;\nfprintf(''I = %%.10g (k = %%d, podintervalů = %%d, rozdíl = %%.2e)\\n'', I, k, 2^k, rozdil);\n')];
    else
        kod = [kod, sprintf('Q = (b - a)*(f(a) + f(b))/2;\nk = 0;\nrozdil = Inf;\nwhile rozdil > tol && k < 20\n    k = k + 1;\n    h_k = (b - a)/2^k;\n    Q_nove = Q/2 + h_k*sum(arrayfun(f, a + (1:2:2^k-1)*h_k));\n    rozdil = abs(Q_nove - Q);\n    Q = Q_nove;\n    if ~isfinite(rozdil)\n        break;\n    end\nend\nI = Q;\nfprintf(''I = %%.10g (k = %%d, podintervalů = %%d, rozdíl = %%.2e)\\n'', I, k, 2^k, rozdil);\n')];
    end
else
    kod = [kod, sprintf('tol = %s;\n\n%% Rombergova metoda\nR = zeros(20, 20);\nR(1, 1) = (b - a)*(f(a) + f(b))/2;\ni = 1;\nrozdil = Inf;\nwhile rozdil >= tol && i < 20\n    i = i + 1;\n    h_i = (b - a)/2^(i - 1);\n    R(i, 1) = R(i - 1, 1)/2 + h_i*sum(arrayfun(f, a + (1:2:2^(i-1)-1)*h_i));\n    for k = 2:i\n        R(i, k) = R(i, k - 1) + (R(i, k - 1) - R(i - 1, k - 1))/(4^(k - 1) - 1);\n    end\n    rozdil = abs(R(i, i) - R(i - 1, i - 1));\n    if ~isfinite(rozdil)\n        break;\n    end\nend\nI = R(i, i);\nfprintf(''I = %%.10g (řádků = %%d, podintervalů = %%d, rozdíl = %%.2e)\\n'', I, i, 2^(i - 1), rozdil);\n', kod_cislo(tol))];
end
end

function kod = skript_interpolace(x_uzly, y_uzly, ma_y, f_vstup, ma_cil, x_cil, volba)
% SKRIPT_INTERPOLACE sestaví samostatný skript MATLABu pro úlohu 2.
kod = sprintf('%% Interpolace (%s)\nclear;\n', volba);
if ~ma_y && ~isempty(f_vstup)
    [f_kod, zapsano] = kod_funkce('f', f_vstup);
    kod = [kod, f_kod, uklid_vestavene(zapsano, {'f'})];
    kod = [kod, sprintf('x_uzly = %s;\ny_uzly = arrayfun(f, x_uzly);\n', kod_vektor(x_uzly))];
else
    kod = [kod, sprintf('x_uzly = %s;\ny_uzly = %s;\n', kod_vektor(x_uzly), kod_vektor(y_uzly))];
end
if ma_cil
    kod = [kod, sprintf('x_cil = %s;\n', kod_cislo(x_cil))];
end
switch volba
    case 'vandermonde'
        kod = [kod, sprintf('\n%% 1) Vandermondova matice a řešení soustavy V*a = y\nn = numel(x_uzly) - 1;\nV = x_uzly(:).^(0:n);\na = (V\\y_uzly(:)).'';\nvaha = max(abs(x_uzly)).^(0:n);\na_c = a.*(abs(a).*vaha >= 1e-12*max(abs(a).*vaha));\nif max(abs(polyval(fliplr(a_c), x_uzly) - y_uzly)) <= 1e-9*max(abs(y_uzly))\n    a = a_c;\nend\nfprintf(''Koeficienty a_0..a_%%d: %%s\\n'', n, num2str(a, ''%%.10g ''));\n')];
        if ma_cil
            kod = [kod, sprintf('\n%% 2) Hornerovo schéma v bodě x_cil\np_cil = a(end);\nfor k = n:-1:1\n    p_cil = p_cil*x_cil + a(k);\nend\nfprintf(''p(%%.10g) = %%.10g\\n'', x_cil, p_cil);\n')];
        end
    case 'lagrange'
        kod = [kod, sprintf('\n%% 1) Koeficienty polynomu (přes poměrné diference bez ztráty přesnosti)\nm = numel(x_uzly);\nD = zeros(m, m);\nD(:, 1) = y_uzly(:);\nfor k = 2:m\n    for i = k:m\n        D(i, k) = (D(i, k - 1) - D(i - 1, k - 1))/(x_uzly(i) - x_uzly(i - k + 1));\n    end\nend\nc = diag(D).'';\nstupen = 0;\nfor k = 1:m-1\n    if c(k + 1) ~= 0 && abs(c(k + 1))*(max(x_uzly) - min(x_uzly))^k >= 1e-12*max(abs(y_uzly))\n        stupen = k;\n    end\nend\nc_s = c.*((0:m-1) <= stupen);\na = c_s(m);\nfor k = m-1:-1:1\n    a = conv(a, [1, -x_uzly(k)]);\n    a(end) = a(end) + c_s(k);\nend\na = fliplr(a);\nvaha = max(abs(x_uzly)).^(0:m-1);\na = a.*((0:m-1) <= stupen & abs(a).*vaha >= 1e-12*max(abs(a).*vaha));\nfprintf(''Koeficienty a_0..a_%%d: %%s\\n'', m - 1, num2str(a, ''%%.10g ''));\n')];
        if ma_cil
            kod = [kod, sprintf('\n%% 2) Hodnota polynomu v bodě x_cil Lagrangeovými bázovými polynomy\nl = zeros(1, m);\nfor j = 1:m\n    ostatni = x_uzly([1:j-1, j+1:m]);\n    l(j) = prod(x_cil - ostatni)/prod(x_uzly(j) - ostatni);\nend\np_cil = sum(y_uzly.*l);\nfprintf(''p(%%.10g) = %%.10g\\n'', x_cil, p_cil);\n')];
        end
    case 'newton'
        kod = [kod, sprintf('\n%% 1) Tabulka poměrných diferencí\nm = numel(x_uzly);\nD = zeros(m, m);\nD(:, 1) = y_uzly(:);\nfor k = 2:m\n    for i = k:m\n        D(i, k) = (D(i, k - 1) - D(i - 1, k - 1))/(x_uzly(i) - x_uzly(i - k + 1));\n    end\nend\nc = diag(D).'';\n')];
        if ma_cil
            kod = [kod, sprintf('\n%% 2) Hodnota v bodě x_cil Hornerovým schématem\np_cil = c(m);\nfor k = m-1:-1:1\n    p_cil = p_cil*(x_cil - x_uzly(k)) + c(k);\nend\nfprintf(''p(%%.10g) = %%.10g\\n'', x_cil, p_cil);\n')];
        end
        kod = [kod, sprintf('\n%% Převod Newtonova tvaru na koeficienty a_0..a_n\nstupen = 0;\nfor k = 1:m-1\n    if c(k + 1) ~= 0 && abs(c(k + 1))*(max(x_uzly) - min(x_uzly))^k >= 1e-12*max(abs(y_uzly))\n        stupen = k;\n    end\nend\nc_s = c.*((0:m-1) <= stupen);\na = c_s(m);\nfor k = m-1:-1:1\n    a = conv(a, [1, -x_uzly(k)]);\n    a(end) = a(end) + c_s(k);\nend\na = fliplr(a);\nvaha = max(abs(x_uzly)).^(0:m-1);\na = a.*((0:m-1) <= stupen & abs(a).*vaha >= 1e-12*max(abs(a).*vaha));\nfprintf(''Koeficienty a_0..a_%%d: %%s\\n'', m - 1, num2str(a, ''%%.10g ''));\n')];
    case 'splajn'
        kod = [kod, sprintf('\n%% 1) Soustava pro koeficienty přirozeného kubického splajnu\n[x_uzly, poradi] = sort(x_uzly);\ny_uzly = y_uzly(poradi);\nm = numel(x_uzly);\nn = m - 1;\nA_s = zeros(4*n);\nr_s = zeros(4*n, 1);\nradek = 0;\nfor j = 1:n\n    sl = 4*(j - 1) + (1:4);\n    for t = [j, j + 1]\n        radek = radek + 1;\n        A_s(radek, sl) = x_uzly(t).^(0:3);\n        r_s(radek) = y_uzly(t);\n    end\nend\nfor j = 2:n\n    t = x_uzly(j);\n    sl = 4*(j - 2) + (1:8);\n    radek = radek + 1;\n    A_s(radek, sl) = [0, 1, 2*t, 3*t^2, 0, -1, -2*t, -3*t^2];\n    radek = radek + 1;\n    A_s(radek, sl) = [0, 0, 2, 6*t, 0, 0, -2, -6*t];\nend\nA_s(radek + 1, 1:4) = [0, 0, 2, 6*x_uzly(1)];\nA_s(radek + 2, end-3:end) = [0, 0, 2, 6*x_uzly(m)];\nkoef = reshape(A_s\\r_s, 4, n).'';\nvahy = (max(abs([x_uzly(1:n); x_uzly(2:m)])).'').^(0:3);\nkoef = koef.*(abs(koef).*vahy >= 1e-12*max(abs(koef).*vahy, [], 2));\nfor j = 1:n\n    fprintf(''s_%%d(x) na <%%.10g, %%.10g>: a = %%.10g, b = %%.10g, c = %%.10g, d = %%.10g\\n'', j - 1, x_uzly(j), x_uzly(j + 1), koef(j, 1), koef(j, 2), koef(j, 3), koef(j, 4));\nend\n')];
        if ma_cil
            kod = [kod, sprintf('\n%% 2) Hodnota splajnu v bodě x_cil\nusek = min(max(sum(x_uzly <= x_cil), 1), n);\nscitance = koef(usek, :).*(x_cil.^(0:3));\ns_cil = sum(scitance);\nif abs(s_cil) <= 1e2*eps*sum(abs(scitance))\n    s_cil = 0;\nend\nfprintf(''s(%%.10g) = %%.10g\\n'', x_cil, s_cil);\n')];
        end
    case 'linearni'
        kod = [kod, sprintf('\n%% 1) Koeficienty úseků lineárního splajnu s_j(x) = a_j + b_j*x\n[x_uzly, poradi] = sort(x_uzly);\ny_uzly = y_uzly(poradi);\nn = numel(x_uzly) - 1;\nb_u = diff(y_uzly)./diff(x_uzly);\na_u = y_uzly(1:n) - b_u.*x_uzly(1:n);\nfor j = 1:n\n    fprintf(''s_%%d(x) na <%%.10g, %%.10g>: a = %%.10g, b = %%.10g\\n'', j - 1, x_uzly(j), x_uzly(j + 1), a_u(j), b_u(j));\nend\n')];
        if ma_cil
            kod = [kod, sprintf('\n%% 2) Hodnota splajnu v bodě x_cil\nusek = min(max(sum(x_uzly <= x_cil), 1), n);\nscitance = [a_u(usek), b_u(usek)*x_cil];\ns_cil = sum(scitance);\nif abs(s_cil) <= 1e2*eps*sum(abs(scitance))\n    s_cil = 0;\nend\nfprintf(''s(%%.10g) = %%.10g\\n'', x_cil, s_cil);\n')];
        end
end
end

function kod = skript_hledat_interval(f, hledat_od, hledat_do, hledat_krok)
% SKRIPT_HLEDAT_INTERVAL sestaví samostatný skript MATLABu pro hledání intervalu s kořenem.
[f_kod, zapsano] = kod_funkce('f', f);
uklid = uklid_vestavene(zapsano, {'f'});
kod = sprintf('%% Hledání intervalu se změnou znaménka funkce f\nclear;\n%s%shledat_od = %s;\nhledat_do = %s;\nhledat_krok = %s;\n\n%% 1) Tabelace funkce f\nx_h = hledat_od:hledat_krok:hledat_do;\nif x_h(end) < hledat_do - 1e-9*hledat_krok\n    x_h = [x_h, hledat_do];\nend\nf_h = arrayfun(f, x_h);\nplatne = imag(f_h) == 0 & isfinite(f_h);\nfprintf(''%%10s %%14s\\n'', ''x'', ''f(x)'');\nfor k = 1:numel(x_h)\n    if platne(k)\n        fprintf(''%%10.6g %%14.6g\\n'', x_h(k), real(f_h(k)));\n    else\n        fprintf(''%%10.6g\\n'', x_h(k));\n    end\nend\n\n%% 2) Nalezení změn znaménka\nfor k = 1:numel(x_h)-1\n    if platne(k) && platne(k + 1) && real(f_h(k))*real(f_h(k + 1)) < 0\n        fprintf(''Změna znaménka v intervalu <%%.10g, %%.10g>\\n'', x_h(k), x_h(k + 1));\n    end\nend\nfor k = find(platne & real(f_h) == 0)\n    fprintf(''Přesný kořen x = %%.10g\\n'', x_h(k));\nend\n', ...
    f_kod, uklid, kod_cislo(hledat_od), kod_cislo(hledat_do), kod_cislo(hledat_krok));
end

function kod = skript_rovnice(f, a, b, tol, volba, x0, df, d2f, g, dg, sestrojena)
% SKRIPT_ROVNICE sestaví samostatný skript MATLABu pro úlohu 3.
[f_kod, zapsano] = kod_funkce('f', f);
kod = sprintf('%% Nelineární rovnice f(x) = 0 (%s)\nclear;\n%s', volba, f_kod);
switch volba
    case 'puleni'
        kod = [kod, uklid_vestavene(zapsano, {'f'}), sprintf('a = %s;\nb = %s;\ntol = %s;\n\n%% Metoda půlení intervalu\ntol_p = tol*(1 + 1e-12);\nkroku = 0;\nwhile true\n    x = (a + b)/2;\n    fx = f(x);\n    kroku = kroku + 1;\n    if ~isfinite(fx) || imag(fx) ~= 0 || (b - a)/2 <= tol_p || fx == 0 || x == a || x == b\n        break;\n    end\n    if f(a)*fx < 0\n        b = x;\n    else\n        a = x;\n    end\nend\nfprintf(''x = %%.10g (počet kroků: %%d)\\n'', x, kroku);\n', ...
            kod_cislo(a), kod_cislo(b), kod_cislo(tol))];
    case 'newton'
        [df_kod, zapsano] = kod_funkce('df', df, zapsano);
        [d2f_kod, zapsano] = kod_funkce('d2f', d2f, zapsano);
        kod = [kod, df_kod, d2f_kod, uklid_vestavene(zapsano, {'f', 'df', 'd2f'}), sprintf('a = %s;\nb = %s;\ntol = %s;\nx = %s;\n\n%% 1) Ověření Fourierových podmínek na <a, b>\nx_sit = linspace(a, b, 2001);\ndf_s = arrayfun(df, x_sit);\nd2f_s = arrayfun(d2f, x_sit);\nfx0 = f(x);\nd2fx0 = d2f(x);\nfourier = f(a)*f(b) < 0 && all(isfinite(df_s) & imag(df_s) == 0) && all(isfinite(d2f_s) & imag(d2f_s) == 0) && min(df_s)*max(df_s) > 0 && min(d2f_s)*max(d2f_s) >= 0 && x >= a && x <= b && isfinite(fx0) && imag(fx0) == 0 && isfinite(d2fx0) && imag(d2fx0) == 0 && fx0*d2fx0 > 0;\nfprintf(''Fourierovy podmínky: %%d\\n'', fourier);\n\n%% 2) Newtonova metoda\nkroku = 0;\nrozdil = Inf;\nwhile rozdil > tol && kroku < 100\n    fx = f(x);\n    dfx = df(x);\n    if isfinite(fx) && imag(fx) == 0 && fx == 0 && isfinite(dfx) && imag(dfx) == 0 && dfx == 0\n        break;\n    end\n    if ~isfinite(fx) || ~isfinite(dfx) || imag(fx) ~= 0 || imag(dfx) ~= 0 || dfx == 0\n        break;\n    end\n    x_nove = x - fx/dfx;\n    if ~isfinite(x_nove) || imag(x_nove) ~= 0\n        break;\n    end\n    rozdil = abs(x_nove - x);\n    x = x_nove;\n    kroku = kroku + 1;\nend\nfprintf(''x = %%.10g (počet kroků: %%d)\\n'', x, kroku);\n', ...
            kod_cislo(a), kod_cislo(b), kod_cislo(tol), kod_cislo(x0))];
    case 'iterace'
        if sestrojena
            [df_kod, zapsano] = kod_funkce('df', df, zapsano);
            kod = [kod, df_kod, uklid_vestavene(zapsano, {'f', 'df'}), sprintf('a = %s;\nb = %s;\ntol = %s;\nx = %s;\n\n%% 1) Sestrojení funkce g(x) = x - lambda*f(x) a ověření kontrakce\nx_sit = linspace(a, b, 2001);\ndf_s = arrayfun(df, x_sit);\nlambda = 2/(min(df_s) + max(df_s));\ng = @(x) x - lambda*f(x);\ndg = @(x) 1 - lambda*df(x);\n', ...
                kod_cislo(a), kod_cislo(b), kod_cislo(tol), kod_cislo(x0))];
        else
            [g_kod, zapsano] = kod_funkce('g', g, zapsano);
            [dg_kod, zapsano] = kod_funkce('dg', dg, zapsano);
            kod = [kod, g_kod, dg_kod, uklid_vestavene(zapsano, {'f', 'g', 'dg'}), sprintf('a = %s;\nb = %s;\ntol = %s;\nx = %s;\n\n%% 1) Ověření podmínek konvergence na <a, b>\nx_sit = linspace(a, b, 2001);\n', ...
                kod_cislo(a), kod_cislo(b), kod_cislo(tol), kod_cislo(x0))];
        end
        kod = [kod, sprintf('g_s = arrayfun(g, x_sit);\ndg_s = arrayfun(dg, x_sit);\nif all(isfinite(g_s) & imag(g_s) == 0) && all(isfinite(dg_s) & imag(dg_s) == 0)\n    fprintf(''g(<a,b>) v <a,b>: %%d, max |g''''(x)| = %%.10g\\n'', min(g_s) >= a && max(g_s) <= b, max(abs(dg_s)));\nend\n\n%% 2) Metoda prosté iterace\nkroku = 0;\nrozdil = Inf;\nwhile rozdil > tol && kroku < 500\n    x_nove = g(x);\n    if ~isfinite(x_nove) || imag(x_nove) ~= 0\n        break;\n    end\n    rozdil = abs(x_nove - x);\n    x = x_nove;\n    kroku = kroku + 1;\nend\nfprintf(''x = %%.10g (počet kroků: %%d, |f(x)| = %%.2e)\\n'', x, kroku, abs(f(x)));\n')];
    case 'regula'
        kod = [kod, uklid_vestavene(zapsano, {'f'}), sprintf('a = %s;\nb = %s;\ntol = %s;\n\n%% Metoda regula falsi\nx_minule = NaN;\nkroku = 0;\nwhile kroku < 200\n    x = (a*f(b) - b*f(a))/(f(b) - f(a));\n    if ~isfinite(x) || imag(x) ~= 0\n        break;\n    end\n    fx = f(x);\n    kroku = kroku + 1;\n    if ~isfinite(fx) || imag(fx) ~= 0 || abs(x - x_minule) <= tol || fx == 0\n        break;\n    end\n    if f(a)*fx < 0\n        b = x;\n    else\n        a = x;\n    end\n    x_minule = x;\nend\nfprintf(''x = %%.10g (počet kroků: %%d)\\n'', x, kroku);\n', ...
            kod_cislo(a), kod_cislo(b), kod_cislo(tol))];
end
end

function kod = skript_mnc(x, y, ma_bazi, baze, stupen, ma_cil, x_cil)
% SKRIPT_MNC sestaví samostatný skript MATLABu pro úlohu 4.
kod = sprintf('%% Metoda nejmenších čtverců\nclear;\n');
if ma_bazi
    zapsano = struct();
    jmena = cell(1, numel(baze));
    f_radky = cell(1, numel(baze));
    for j = 1:numel(baze)
        jmena{j} = sprintf('f_%d', j);
        [f_radky{j}, zapsano] = kod_funkce(jmena{j}, baze{j}, zapsano);
    end
    kod = [kod, f_radky{:}, uklid_vestavene(zapsano, jmena), sprintf('baze = {%s};\nx = %s;\ny = %s;\nm = numel(baze);\n\n%% 1) Matice přibližných rovnic A\nA = zeros(numel(x), m);\nfor j = 1:m\n    A(:, j) = arrayfun(baze{j}, x);\nend\n', strjoin(jmena, ', '), kod_vektor(x), kod_vektor(y))];
else
    kod = [kod, sprintf('x = %s;\ny = %s;\nstupen = %d;\nm = stupen + 1;\n\n%% 1) Matice přibližných rovnic A\nA = x(:).^(0:stupen);\n', kod_vektor(x), kod_vektor(y), stupen)];
end
kod = [kod, sprintf('\n%% 2) Normální rovnice A''*A*a = A''*y a Gaussova eliminace s částečnou pivotací\nG = [A.''*A, A.''*y(:)];\nfor k = 1:m-1\n    [~, p] = max(abs(G(k:m, k)));\n    p = p + k - 1;\n    if p ~= k\n        G([k, p], :) = G([p, k], :);\n    end\n    l = G(k+1:m, k)/G(k, k);\n    G(k+1:m, :) = G(k+1:m, :) - l*G(k, :);\n    G(k+1:m, k) = 0;\nend\na = zeros(m, 1);\nfor j = m:-1:1\n    a(j) = (G(j, m + 1) - G(j, j+1:m)*a(j+1:m, 1))/G(j, j);\nend\nfprintf(''Koeficienty a_1..a_%%d: %%s\\n'', m, num2str(a.'', ''%%.10g ''));\n')];
if ma_cil
    if ma_bazi
        kod = [kod, sprintf('\n%% 3) Hodnota v bodě x_cil\nx_cil = %s;\nf_cil = cellfun(@(g) g(x_cil), baze);\ny_cil = f_cil*a;\nfprintf(''y(%%.10g) = %%.10g\\n'', x_cil, y_cil);\n', kod_cislo(x_cil))];
    else
        kod = [kod, sprintf('\n%% 3) Hodnota v bodě x_cil\nx_cil = %s;\ny_cil = (x_cil.^(0:stupen))*a;\nfprintf(''y(%%.10g) = %%.10g\\n'', x_cil, y_cil);\n', kod_cislo(x_cil))];
    end
end
kod = [kod, sprintf('\n%% Reziduum\nr = y(:) - A*a;\nfprintf(''||r|| = %%.10g, ||r||^2 = %%.10g\\n'', norm(r), sum(r.^2));\n')];
end

