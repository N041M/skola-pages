% PŘÍKLAD 362: max |g'(x)| o zlomek větší než 0.5
% Derivace g je 0.5 + 2.2e-16. Důvod volby metody nemá vypsat „0.5 je větší než 0.5“.
clear;
q = 0.5 + 2*eps(0.5);
f = @(x) x - q*x - 1;
g = @(x) q*x + 1;
dg = @(x) q + 0*x;
a = 0;
b = 4;
x0 = 1;
tol = 1e-4;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: metoda půlení intervalu a důvod s „max |g'(x)| = 0.500001 je větší
%                   než 0.5“.
