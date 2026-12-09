% PŘÍKLAD 229: kubický splajn v uzlu s nulovou hodnotou
% Bod x_cil je uzel, ve kterém je y = 0. Skript má vypsat s(2) = 0 a ne číslo kolem 1e-15.
clear;
x_uzly = [0 1 2 4];
y_uzly = [1 2 0 3];
x_cil = 2;
metoda = 'splajn';
NUMA_Script
% Očekávaný výstup: řádek „s(2) = 0“.
