% PŘÍKLAD 358: radku = 1
% Rovnice x^2 - 2 = 0 na <1, 2> metodou půlení intervalu. Z tabulky kroků se má
% vypsat jen poslední řádek, ve kterém je výsledek.
clear;
f = @(x) x^2 - 2;
a = 1;
b = 2;
metoda = 'puleni';
radku = 1;
NUMA_Script
% Očekávaný výstup: v tabulce kroků řádek „... (počet vynechaných řádků 19)“ a pod ním
%                   řádek kroku 19 s x_i = 1.414214.
