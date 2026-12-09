% PŘÍKLAD 302: metoda půlení intervalu
% Rovnici z příkladu 301 řešte metodou půlení intervalu.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0.5e-4;
metoda = 'puleni';
g = [];
df = @(x) 1 + sin(x);
d2f = @(x) cos(x);
NUMA_Script
% Očekávaný výstup: kořen x = 0.739105 ± 5e-05, počet kroků: 15.
% Kořen je 0.739085.
