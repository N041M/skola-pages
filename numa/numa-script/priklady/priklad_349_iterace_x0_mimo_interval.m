% PŘÍKLAD 349: prostá iterace s počáteční aproximací mimo interval
% Rovnice x^2 - 2 = 0 na <1, 2> s g(x) = (x + 2/x)/2 a x0 = 5. Obě podmínky pro g platí,
% ale x0 v intervalu neleží. Postup má říct, proč řádek POZOR hlásí, že podmínky neplatí.
clear;
f = @(x) x^2 - 2;
a = 1;
b = 2;
metoda = 'iterace';
g = @(x) (x + 2/x)/2;
dg = @(x) (1 - 2/x^2)/2;
x0 = 5;
NUMA_Script
% Očekávaný výstup: řádek „x_0 = 5 neleží v <1, 2>, takže věta o konvergenci pro tuto
%                   počáteční aproximaci neplatí.“
