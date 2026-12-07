% ŠABLONA: NELINEÁRNÍ ROVNICE
% Přepište hodnoty daty ze zadání a soubor spusťte tlačítkem Run.
% Řádek, který začíná znakem %, je nepovinný. Když ho potřebujete, smažte znak % na jeho
% začátku a hodnotu přepište.
% Funkce pište s operátory * / ^ bez teček.
% POZOR: Soubor musí ležet ve stejné složce jako NUMA_Script.m.
clear;
f = @(x) x^3 - sin(x);             % levá strana rovnice f(x) = 0
a = -1;                            % levý krajní bod intervalu s kořenem
b = -0.7;                          % pravý krajní bod intervalu s kořenem
% Zadání „s přesností na p desetinných míst“ znamená ve cvičení tol = 0.5*10^(-p).
tol = 1e-6;                        % požadovaná přesnost
% Metoda je 'auto', 'puleni', 'newton', 'iterace' nebo 'regula'.
% S 'auto' skript metodu vybere sám a ve výsledcích vypíše důvod.
metoda = 'auto';
% Derivace počítá Symbolic Math Toolbox. Na počítači bez něj je zadejte zde.
df = @(x) 3*x^2 - cos(x);          % první derivace f
d2f = @(x) 6*x + sin(x);           % druhá derivace f
% Prostá iterace potřebuje rovnici upravenou na tvar x = g(x). Když řádky g a dg smažete,
% skript sestrojí g sám jako x - λ*f(x), pokud f' na intervalu nemění znaménko.
g = @(x) -(-sin(x))^(1/3);                % funkce g
dg = @(x) cos(x)/(3*(-sin(x))^(2/3));     % první derivace g
% x0 = -1;                         % počáteční aproximace, jinak ji skript zvolí sám
% Když interval s kořenem neznáte, smažte % na dalším řádku. Skript vypíše tabulku hodnot
% f(x) a intervaly, ve kterých f mění znaménko, nakreslí graf a skončí.
% hledat_interval = true;
% hledat_od = -3;                  % začátek tabulky
% hledat_do = 3;                   % konec tabulky
% hledat_krok = 0.5;               % krok tabulky
% mist = 6;                        % počet desetinných míst ve výpisu
% radku = 6;                       % nejvýš tolik řádků tabulky, jinak se vypíšou všechny
% graf = false;                    % bez grafu
% pouzit_syms = false;             % když výpočet skončí chybou u příkazu sym
NUMA_Script
% Očekávaný výstup: metoda Newtonova metoda, x_0 = -1, kořen x = -0.928626 ± 1e-06,
%                   počet kroků 4.
