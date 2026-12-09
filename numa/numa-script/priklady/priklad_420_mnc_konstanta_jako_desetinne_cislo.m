% PŘÍKLAD 420: konstantní funkce modelu zapsaná jako 1.0
% Člen a_1*f_1(x) s f_1(x) = 1 se má zapsat jako a_1, i když je funkce zadaná jako 1.0.
clear;
x_uzly = [0, 1, 2, 3];
y_uzly = [1, 3, 2, 5];
baze = {@(x) 1.0, @(x) x};
NUMA_Script
% Očekávaný výstup: model: y = a_1 + a_2 · x a y(x) = 1.1 + 1.1x.
