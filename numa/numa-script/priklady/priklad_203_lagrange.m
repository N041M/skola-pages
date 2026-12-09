% PŘÍKLAD 203: Lagrangeův tvar
% Tabulku z příkladu 201 interpolujte Lagrangeovým interpolačním polynomem.
clear;
x_uzly = [-1, 0, 1, 2];
y_uzly = [2, 1, 0, 5];
x_cil = 0.5;
metoda = 'lagrange';
NUMA_Script
% Očekávaný výstup: metoda Lagrangeův tvar, koeficienty a_0, ..., a_3: 1, −2, 0, 1,
%                   p(0.5) = 0.125.
% Tabulku splňuje polynom x^3 - 2*x + 1. Proto p(0.5) = 0.125.
