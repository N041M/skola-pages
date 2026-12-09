% PŘÍKLAD 310: střed intervalu je přesný kořen
% Řešte rovnici x^2 - 4 = 0 na intervalu <1, 3> metodou půlení intervalu. Střed
% intervalu je přesný kořen, takže výpočet má skončit hned v prvním bodě.
clear;
f = @(x) x^2 - 4;
a = 1;
b = 3;
tol = 1e-6;
metoda = 'puleni';
g = [];
df = @(x) 2*x;
d2f = @(x) 2;
NUMA_Script
% Očekávaný výstup: kořen x = 2 ± 1e-06, počet kroků: 1 a v bloku POSTUP řádek „f(x_0) =
%                   0, kořen je přesný: x = x_0 = 2 ± 1e-06“.
% Kořen je 2.
