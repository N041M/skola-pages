% PŘÍKLAD 330: počet desetinných míst není celé číslo
% V mist je 2.5. Výpočet má skončit chybou.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
mist = 2.5;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: mist musí být celé nezáporné
%                   číslo.“
