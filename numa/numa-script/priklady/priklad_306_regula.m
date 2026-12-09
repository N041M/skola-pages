% PŘÍKLAD 306: metoda regula falsi
% Řešte rovnici x^3 - x - 1 = 0 na intervalu <1, 2> metodou regula falsi s přesností
% 1e-4.
clear;
f = @(x) x^3 - x - 1;
a = 1;
b = 2;
tol = 1e-4;
metoda = 'regula';
g = [];
df = @(x) 3*x^2 - 1;
d2f = @(x) 6*x;
NUMA_Script
% Očekávaný výstup: kořen x = 1.324685 ± 0.0001, počet kroků: 11, funkce fzero dává x =
%                   1.324718.
