% PŘÍKLAD 113: funkce zapsaná jako text
% Funkce je v apostrofech místo zápisu @(x). Výpočet má skončit chybou, která říká, jak
% funkci zapsat.
clear;
f = 'exp(x)';
a = 0;
b = 1;
n = 4;
metoda = 'lichobeznik';
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: f musí být funkce zapsaná jako
%                   f = @(x) výraz.“
