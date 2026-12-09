% PŘÍKLAD 336: prostá iterace s max |g'(x)| nad 0.5
% Rovnice x^3 - 2 = 0 na <1.2, 3> s počáteční aproximací 1.3 a bez druhé derivace.
% Prostá iterace potřebuje méně kroků než půlení intervalu, ale skončí od kořene dál,
% než je přesnost. Volba 'auto' má vybrat metodu půlení intervalu.
clear;
f = @(x) x^3 - 2;
df = @(x) 3*x^2;
a = 1.2;
b = 3;
x0 = 1.3;
tol = 1e-3;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: metoda půlení intervalu, kořen x = 1.260645 ± 0.001 a počet kroků 11.
%                   Důvod obsahuje větu „Metoda prosté iterace konverguje, ale max |g'(x)|
%                   = 0.724138 je větší než 0.5 a pravidlo |x_i − x_(i-1)| <= tol pak
%                   přesnost nezaručuje.“ Řádek s počty kroků uvádí u metody prosté
%                   iterace 8.
