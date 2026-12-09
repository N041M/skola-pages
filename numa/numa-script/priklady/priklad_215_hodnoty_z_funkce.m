% PŘÍKLAD 215: hodnoty v uzlech spočítá skript z funkce
% Interpolujte funkci e^x v uzlech 0, 0.5 a 1 a určete hodnotu polynomu v bodě 0.25.
% Místo y_uzly je zadaná funkce f. Skript má hodnoty v uzlech spočítat sám.
clear;
f = @(x) exp(x);
x_uzly = [0, 0.5, 1];
x_cil = 0.25;
NUMA_Script
% Očekávaný výstup: řádek „hodnoty y_i = f(x_i), kde f(x) = e^x“, hodnoty 1, 1.648721,
%                   2.718282, p(x) = 1 + 0.876603x + 0.841679x² a p(0.25) = 1.271756.
