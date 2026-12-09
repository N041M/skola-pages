% PŘÍKLAD 304: metoda prosté iterace se zadanou funkcí g
% Rovnici z příkladu 301 řešte metodou prosté iterace s g(x) = cos(x).
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0.5e-4;
metoda = 'iterace';
g = @(x) cos(x);
df = @(x) 1 + sin(x);
d2f = @(x) cos(x);
dg = @(x) -sin(x);
NUMA_Script
% Očekávaný výstup: počáteční aproximace x_0 = 0.5, kořen x = 0.739069 ± 5e-05, počet
%                   kroků: 24.
% Kořen je 0.739085.
