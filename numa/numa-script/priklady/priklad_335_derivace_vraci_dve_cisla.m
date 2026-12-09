% PŘÍKLAD 335: derivace vrací dvě čísla
% V df je čárka, takže df(x) je vektor. Výpočet má skončit chybou.
clear;
f = @(x) x^3 - x - 1;
a = 1;
b = 2;
metoda = 'newton';
df = @(x) [3*x^2, -1];
d2f = @(x) 6*x;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: df(x) musí pro jedno číslo x
%                   vrátit jedno číslo.“
