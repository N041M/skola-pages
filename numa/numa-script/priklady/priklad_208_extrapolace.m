% PŘÍKLAD 208: bod mimo uzly
% Tabulka z příkladu 201 a bod x = 3, který leží mimo uzly. Skript má ohlásit
% extrapolaci řádkem POZOR.
clear;
x_uzly = [-1, 0, 1, 2];
y_uzly = [2, 1, 0, 5];
x_cil = 3;
NUMA_Script
% Očekávaný výstup: p(3) = 22 a řádek „POZOR: Bod 3 leží mimo uzly. Jde o extrapolaci a
%                   výsledek je nespolehlivý.“
% Tabulku splňuje polynom x^3 - 2*x + 1. Proto p(3) = 22.
