% PŘÍKLAD 404: parabola dvěma body
% Parabola má tři neznámé koeficienty, ale body jsou jen dva. Výpočet má skončit
% chybou.
clear;
x_uzly = [0, 1];
y_uzly = [1, 3];
stupen = 2;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „Úloha 4: neznámých koeficientů je 3, ale bodů
%                   jen 2. Zadejte menší stupen nebo víc bodů.“
