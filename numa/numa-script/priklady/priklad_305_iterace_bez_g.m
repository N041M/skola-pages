% PŘÍKLAD 305: metoda prosté iterace, funkci g sestrojí skript
% Rovnici z příkladu 301 řešte metodou prosté iterace. Funkci g nechte sestrojit skript.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0.5e-4;
metoda = 'iterace';
g = [];
df = @(x) 1 + sin(x);
d2f = @(x) cos(x);
NUMA_Script
% Očekávaný výstup: g(x) = x − 0.703861 · (x − cos x), kořen x = 0.73908 ± 5e-05, počet
%                   kroků: 6.
% Kořen je 0.739085.
