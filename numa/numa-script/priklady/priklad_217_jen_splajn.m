% PŘÍKLAD 217: zadání chce jen splajn
% Tabulka z příkladu 201 bez bodu x_cil a metoda 'splajn'. Skript má vypsat úseky splajnu
% a postup bez kroku, který počítá hodnotu v bodě.
clear;
x_uzly = [-1, 0, 1, 2];
y_uzly = [2, 1, 0, 5];
metoda = 'splajn';
NUMA_Script
% Očekávaný výstup: úseky s_0(x) = 1 − 1.8x − 1.2x² − 0.4x³ na <−1, 0>,
%                   s_1(x) = 1 − 1.8x − 1.2x² + 2x³ na <0, 1> a
%                   s_2(x) = 4.6 − 12.6x + 9.6x² − 1.6x³ na <1, 2>, žádný řádek
%                   s hodnotou v bodě a postup se čtyřmi kroky.
