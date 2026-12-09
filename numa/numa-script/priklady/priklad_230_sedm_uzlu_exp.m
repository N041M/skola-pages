% PŘÍKLAD 230: tabulka funkce exp se sedmi uzly
% Uzly 0, 0.01, ..., 0.06 a hodnoty y_i = exp(x_i). Poměrná diference 6. řádu je
% přesně 1/720 = 0.001389 krát exp(xi) pro nějaké xi z <0, 0.06>, tedy asi 0.00143.
clear;
x_uzly = 0:0.01:0.06;
f = @(x) exp(x);
x_cil = 0.025;
metoda = 'newton';
NUMA_Script
% Očekávaný výstup: řádek „f[x_0, ..., x_6] = (0.00863 − 0.008545)/(0.06 − 0) = 0.001428“,
%                   p(x) = 1 + x + 0.5x² + 0.166667x³ + 0.041667x^4 + 0.00833x^5
%                   + 0.001428x^6 a p(0.025) = 1.025315.
