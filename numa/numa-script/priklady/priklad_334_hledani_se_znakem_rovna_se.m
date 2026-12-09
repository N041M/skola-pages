% PŘÍKLAD 334: hledání intervalu u rovnice se znakem ==
% Rovnice x^3 = x + 1 je zapsaná s == a interval se teprve hledá. Výpočet má skončit
% chybou.
clear;
f = @(x) x^3 == x + 1;
hledat_interval = true;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: f vrací pravdivostní hodnotu.
%                   Rovnici pište jako f = @(x) levá strana - pravá strana, bez znaku ==.“
