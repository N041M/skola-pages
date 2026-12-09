% PŘÍKLAD 361: max |g'(x)| = 0.6 v důvodu volby metody
% Skript sestrojí g(x) = x - λ*f(x) s max |g'(x)| = 0.6. Důvod volby metody má vypsat
% stejné číslo 0.6 jako postup.
clear;
f = @(x) x^3 + x - 1;
df = @(x) 3*x^2 + 1;
a = 0;
b = 1;
tol = 1e-6;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: metoda půlení intervalu a důvod s „max |g'(x)| = 0.6 je větší než
%                   0.5“.
