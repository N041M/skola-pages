% PŘÍKLAD 364: zaokrouhlení čísla, které leží přesně v polovině
% Sedmý střed intervalu je 0.0078125. Na 6 desetinných míst se zaokrouhlí jako ručně,
% na 0.007813.
clear;
f = @(x) x - 0.007;
a = 0;
b = 1;
tol = 1e-3;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: kořen x = 0.006836 ± 0.001 a v tabulce kroků řádek 6 s x_i = 0.007813.
