% PŘÍKLAD 326: funkce zapsaná v jiné proměnné než x
% Funkce je zadaná v proměnné t. Výpis má všude psát x, tedy f(x) = x^2-2.
clear;
f = @(t) t^2 - 2;
a = 1;
b = 2;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: první řádek výsledků „rovnice f(x) = 0, kde f(x) = x² − 2“ a kořen
%                   x = 1.4142141 ± 1e-06.
