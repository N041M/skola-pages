% PŘÍKLAD 111: jméno metody s velkým písmenem
% Metoda je zadaná jako 'Simpson'. Skript má velikost písmen ve jménu metody přehlédnout
% a počítat Simpsonovou metodou jako v příkladu 103.
clear;
f = @(x) log(x);
a = 1;
b = 2;
n = 4;
tol = 1e-4;
metoda = 'Simpson';
d4f = @(x) -6/x^4;
NUMA_Script
% Očekávaný výstup: metoda Simpsonova metoda a I ~ 0.38626 jako v příkladu 103.
