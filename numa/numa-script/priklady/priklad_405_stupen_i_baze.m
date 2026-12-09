% PŘÍKLAD 405: stupen i baze zároveň
% Model se zadává buď stupněm polynomu, nebo funkcemi. Výpočet má skončit chybou.
clear;
x_uzly = [0, 1, 2, 3];
y_uzly = [1, 3, 2, 5];
stupen = 1;
baze = {@(x) 1, @(x) x};
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „Úloha 4: zadejte buď stupen, nebo baze.
%                   Například stupen = 1 pro přímku.“
