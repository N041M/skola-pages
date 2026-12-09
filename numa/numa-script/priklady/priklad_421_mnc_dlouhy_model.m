% PŘÍKLAD 421: model se čtyřmi funkcemi
% Řádek s modelem v postupu je delší než 90 znaků a má se zalomit.
clear;
x_uzly = [0, 0.5, 1, 1.5, 2, 2.5];
y_uzly = [1, 1.6, 1.4, 0.9, 1.2, 1.8];
baze = {@(x) 1, @(x) exp(-x), @(x) sin(2*x), @(x) cos(2*x)};
NUMA_Script
% Očekávaný výstup: y(x) = 2.041438 − 1.75143e^(−x) + 0.281066 sin(2x) +
%                   0.714547 cos(2x) a v postupu žádný textový řádek delší než 90
%                   znaků.
