% PŘÍKLAD 344: konstanta pojmenovaná g
% Rovnice g*x - 5 = 0 s konstantou g = 9.81. Jméno g má skript vyhrazené pro funkci
% x = g(x). Výpočet má skončit chybou, která radí konstantu přejmenovat.
clear;
g = 9.81;
f = @(x) g*x - 5;
a = 0;
b = 2;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: g musí být funkce zapsaná jako g =
%                   @(x) výraz. Číslo pod jménem g přejmenujte.“
