% PŘÍKLAD 333: graf zadaný jako text
% V graf je text 'ne' místo false. Výpočet má skončit chybou.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
metoda = 'puleni';
graf = 'ne';
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: graf musí být true nebo false.“
