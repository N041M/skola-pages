% PŘÍKLAD 347: víc desetinných míst, než čísla v MATLABu mají
% V mist je 20. Výpočet má skončit chybou.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
metoda = 'puleni';
mist = 20;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: mist může být nejvýš 15, protože
%                   čísla v MATLABu mají asi 16 platných číslic.“
