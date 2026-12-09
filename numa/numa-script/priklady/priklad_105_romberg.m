% PŘÍKLAD 105: Rombergova metoda
% Integrál z příkladu 104 vypočtěte Rombergovou metodou s přesností 1e-6.
clear;
f = @(x) 4/(1 + x^2);
a = 0;
b = 1;
tol = 1e-6;
metoda = 'romberg';
NUMA_Script
% Očekávaný výstup: I ~ 3.141593, počet řádků tabulky 6, tedy 32 podintervalů, |R(6, 6)
%                   − R(5, 5)| = 1.16e-08.
% Přesná hodnota integrálu je pi = 3.141593.
