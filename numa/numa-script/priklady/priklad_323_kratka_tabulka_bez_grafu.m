% PŘÍKLAD 323: zkrácená tabulka kroků a výpočet bez grafu
% Rovnice z příkladu 302 metodou půlení intervalu. Tabulka kroků má 15 řádků. S radku = 6
% má skript vypsat první tři a poslední tři. S graf = false nemá otevřít okno s grafem.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0.5e-4;
metoda = 'puleni';
radku = 6;
graf = false;
NUMA_Script
% Očekávaný výstup: kořen x = 0.739105 ± 5e-05, v tabulce kroků řádky 0, 1, 2, 12, 13
%                   a 14 s řádkem „... (počet vynechaných řádků 9)“ mezi nimi a žádné
%                   okno s grafem.
