% PŘÍKLAD 360: počet desetinných míst výsledku v postupu
% Kořen 0.5 se vypíše s 7 desetinnými místy. Výsledek v bloku POSTUP má mít stejný počet
% míst jako v bloku VÝSLEDKY.
clear;
f = @(x) x - 0.5 + 1.2*(x - 0.5)^3;
a = 0.05;
b = 1;
tol = 1e-6;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: kořen x = 0.4999992 ± 1e-06 a v postupu řádek „(b_19 − a_19)/2 =
%                   9.06e-07 <= 1e-06, tedy x = x_19 = 0.4999992 ± 1e-06“.
