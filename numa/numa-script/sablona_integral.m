% ŠABLONA: VÝPOČET INTEGRÁLU
% Přepište hodnoty daty ze zadání a soubor spusťte tlačítkem Run.
% Řádek, který začíná znakem %, je nepovinný. Když ho potřebujete, smažte znak % na jeho
% začátku a hodnotu přepište.
% Funkce pište s operátory * / ^ bez teček.
% POZOR: Soubor musí ležet ve stejné složce jako NUMA_Script.m.
clear;
f = @(x) cos(x)/x;                 % integrovaná funkce
a = 1;                             % dolní mez
b = 3;                             % horní mez
% Metoda je 'obdelnik', 'lichobeznik', 'simpson', 'zdvojovani' (lichoběžníková metoda se
% zdvojnásobováním počtu kroků), 'zdvojovani_obdelnik' (obdélníková metoda se
% zdvojnásobováním počtu kroků) nebo 'romberg'.
metoda = 'obdelnik';
% Metody se zdvojnásobováním a metoda 'romberg' nepoužívají n a počítají, dokud nedosáhnou
% přesnosti tol.
n = 10;                            % počet podintervalů
tol = 1e-6;                        % požadovaná přesnost
% Derivace počítá Symbolic Math Toolbox. Na počítači bez něj je zadejte zde.
% Obdélníková a lichoběžníková metoda potřebují d2f, Simpsonova metoda d4f.
d2f = @(x) ((2 - x^2)*cos(x) + 2*x*sin(x))/x^3;   % druhá derivace
% d4f = [];                        % čtvrtá derivace, zapisuje se jako d2f
% mist = 6;                        % počet desetinných míst ve výpisu
% radku = 6;                       % nejvýš tolik řádků tabulky, jinak se vypíšou všechny
% graf = false;                    % bez grafu
% pouzit_syms = false;             % když výpočet skončí chybou u příkazu sym
NUMA_Script
% Očekávaný výstup: I ~ −0.220171, M2 = 2.223245 v bodě x = 1, |chyba| <= 0.007411,
%                   n pro přesnost 1e-06 je 861, funkce integral dává -0.217774.
