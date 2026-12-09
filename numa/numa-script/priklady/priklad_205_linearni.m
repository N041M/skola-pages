% PŘÍKLAD 205: lineární splajn
% Tabulku z příkladu 204 interpolujte lineárním splajnem a určete jeho hodnotu v bodě x
% = 1.5.
clear;
x_uzly = [0, 1, 2, 3];
y_uzly = [1, 2, 1, 3];
x_cil = 1.5;
metoda = 'linearni';
NUMA_Script
% Očekávaný výstup: s_1(x) = 3 − x na <1, 2>, s(1.5) = 1.5.
% Bod leží uprostřed mezi uzly (1, 2) a (2, 1), proto s(1.5) = 1.5.
