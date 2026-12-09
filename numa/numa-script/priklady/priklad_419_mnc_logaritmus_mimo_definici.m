% PŘÍKLAD 419: model s log(x) a hodnota v záporném bodě
% Logaritmus nemá v bodě -2 reálnou hodnotu. Skript má skončit chybou.
clear;
x_uzly = [1, 2, 3, 4];
y_uzly = [0.5, 1.4, 2.1, 2.4];
baze = {@(x) 1, @(x) log(x)};
x_cil = -2;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „Úloha 4: f_2(x) = log(x) nemá v bodě
%                   x_cil = -2 reálnou konečnou hodnotu.“
