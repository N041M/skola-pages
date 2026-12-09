% PŘÍKLAD 202: Vandermondova matice
% Tabulku z příkladu 201 interpolujte pomocí Vandermondovy matice.
clear;
x_uzly = [-1, 0, 1, 2];
y_uzly = [2, 1, 0, 5];
x_cil = 0.5;
metoda = 'vandermonde';
NUMA_Script
% Očekávaný výstup: metoda Vandermondova matice a Hornerovo schéma, koeficienty a_0,
%                   ..., a_3: 1, −2, 0, 1, p(0.5) = 0.125.
% Tabulku splňuje polynom x^3 - 2*x + 1. Proto p(0.5) = 0.125.
