% ŠABLONA: METODA NEJMENŠÍCH ČTVERCŮ
% Přepište hodnoty daty ze zadání a soubor spusťte tlačítkem Run.
% Řádek, který začíná znakem %, je nepovinný. Když ho potřebujete, smažte znak % na jeho
% začátku a hodnotu přepište.
% POZOR: Soubor musí ležet ve stejné složce jako NUMA_Script.m.
clear;
x_uzly = [0, 1, 2, 2.5, 3];        % body x_1, ..., x_n
y_uzly = [2.9, 3.7, 4.1, 4.4, 5.0];  % naměřené hodnoty y_1, ..., y_n
% Stupeň polynomu: 1 je přímka, 2 parabola. Pro jiný model řádek stupen smažte
% a zadejte funkce, například baze = {@(x) 1, @(x) exp(x)} pro y = a_1 + a_2*exp(x).
stupen = 1;
% baze = {@(x) 1, @(x) exp(x)};    % funkce f_1, ..., f_m modelu
% Když zadání hodnotu v bodě nechce, řádek x_cil smažte.
x_cil = 2;                         % bod, ve kterém zadání chce hodnotu
% mist = 6;                        % počet desetinných míst ve výpisu
% graf = false;                    % bez grafu
NUMA_Script
% Očekávaný výstup: y(x) = 2.926724 + 0.643103*x, y(2) = 4.212931 a reziduum
%                   ||r|| = 0.263105.
