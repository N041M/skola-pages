% PŘÍKLAD 401: proložení dat přímkou metodou nejmenších čtverců
% Data z příkladu 1 ve cvičení cviceni_06.m. Hledá se přímka y = a_1 + a_2*x a její
% hodnota v bodě 2.
clear;
x_uzly = [0, 1, 2, 2.5, 3];
y_uzly = [2.9, 3.7, 4.1, 4.4, 5.0];
stupen = 1;
x_cil = 2;
NUMA_Script
% Očekávaný výstup: y(x) = 2.926724 + 0.643103x, y(2) = 4.212931 a reziduum
%                   ||r|| = 0.263105. Cvičení cviceni_06.m vypisuje zaokrouhleně
%                   y = 0.64x + 2.93.
