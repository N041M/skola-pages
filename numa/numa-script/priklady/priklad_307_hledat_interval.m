% PŘÍKLAD 307: hledání intervalu s kořenem
% Interval s kořenem rovnice x^3 - x - 1 = 0 není znám. Skript má vypsat tabulku hodnot
% f a interval, ve kterém f mění znaménko.
clear;
f = @(x) x^3 - x - 1;
hledat_interval = true;
NUMA_Script
% Očekávaný výstup: tabulka hodnot f od x = −3 do x = 3 a řádek „Funkce mění znaménko v
%                   intervalu <1, 1.5>.“
