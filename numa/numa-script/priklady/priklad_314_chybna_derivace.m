% PŘÍKLAD 314: chyba ve vzorci derivace
% Rovnice z příkladu 301 s první derivací zadanou jako 1 - sin(x) místo 1 + sin(x).
% Skript má chybu ohlásit řádkem POZOR.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0.5e-4;
g = [];
df = @(x) 1 - sin(x);
d2f = @(x) cos(x);
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: metoda půlení intervalu, kořen x = 0.739105 ± 5e-05 a řádek „POZOR:
%                   Zadaná derivace f' se od numerické derivace liší až o 1.680777.
%                   Zkontrolujte její vzorec.“
% Řádek pouzit_syms = false je tu proto, že se Symbolic Math Toolboxem skript zadané
% derivace nepoužije.
