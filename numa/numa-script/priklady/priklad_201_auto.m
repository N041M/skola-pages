% PŘÍKLAD 201: metodu vybere skript
% Funkce je dána tabulkou. Sestrojte interpolační polynom a určete jeho hodnotu v bodě x
% = 0.5.
clear;
x_uzly = [-1, 0, 1, 2];
y_uzly = [2, 1, 0, 5];
x_cil = 0.5;
NUMA_Script
% Očekávaný výstup: metoda Newtonův tvar s poměrnými diferencemi, koeficienty a_0, ...,
%                   a_3: 1, −2, 0, 1, p(0.5) = 0.125.
% Tabulku splňuje polynom x^3 - 2*x + 1. Proto p(0.5) = 0.125.
