% PŘÍKLAD 312: metoda regula falsi a lineární funkce
% Řešte rovnici 2*x - 1 = 0 na intervalu <0, 2> metodou regula falsi. Funkce je
% lineární, takže první bod je přesný kořen.
clear;
f = @(x) 2*x - 1;
a = 0;
b = 2;
tol = 1e-6;
metoda = 'regula';
g = [];
df = @(x) 2;
d2f = @(x) 0;
NUMA_Script
% Očekávaný výstup: kořen x = 0.5 ± 1e-06, počet kroků: 1 a v bloku POSTUP řádek „f(x_0)
%                   = 0, kořen je přesný: x = x_0 = 0.5 ± 1e-06“.
% Kořen je 0.5.
