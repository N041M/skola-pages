% PŘÍKLAD 327: rovnice zapsaná se znakem ==
% Rovnice x = cos(x) je zapsaná jako x == cos(x). Taková funkce vrací jen pravdu nebo
% nepravdu. Výpočet má skončit chybou, která říká, jak rovnici zapsat.
clear;
f = @(x) x == cos(x);
a = 0;
b = 1;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: f vrací pravdivostní hodnotu.
%                   Rovnici pište jako f = @(x) levá strana - pravá strana, bez znaku ==.“
