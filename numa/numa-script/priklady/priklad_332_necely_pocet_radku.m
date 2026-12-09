% PŘÍKLAD 332: počet řádků tabulky není celé číslo
% V radku je 2.5. Výpočet má skončit chybou.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
metoda = 'puleni';
radku = 2.5;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: radku musí být celé kladné číslo
%                   nebo Inf.“
