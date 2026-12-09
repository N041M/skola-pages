% PŘÍKLAD 226: uzly zapsané jako matice
% V x_uzly a y_uzly jsou matice 2 x 2. Výpočet má skončit chybou.
clear;
x_uzly = [0 1; 2 4];
y_uzly = [1 2; 0 3];
x_cil = 1.5;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: x_uzly musí být řádek nebo sloupec
%                   čísel, ne matice.“
