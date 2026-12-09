% PŘÍKLAD 331: interval zapsaný do jedné proměnné
% Oba krajní body jsou v proměnné a. Výpočet má skončit chybou, která říká, že a je jedno
% číslo.
clear;
f = @(x) x - cos(x);
a = [0 1];
b = 1;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: a musí být jedno číslo.“
