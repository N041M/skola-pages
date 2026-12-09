% PŘÍKLAD 204: přirozený kubický splajn
% Najděte přirozený kubický splajn pro tabulku z příkladu 2.1 přednášky NUMA_05a a
% určete jeho hodnotu v bodě x = 1.5.
clear;
x_uzly = [0, 1, 2, 3];
y_uzly = [1, 2, 1, 3];
x_cil = 1.5;
metoda = 'splajn';
NUMA_Script
% Očekávaný výstup: s_0(x) = 1 + 1.733333x − 0.733333x³, s_1(x) = −1.4 +
%                   8.933333x − 7.2x² + 1.666667x³, s_2(x) = 19.4 − 22.266667x +
%                   8.4x² − 0.933333x³, s(1.5) = 1.425.
% Přednáška uvádí a_0 = 1, b_0 = 26/15, c_0 = 0, d_0 = -11/15, a_1 = -7/5, b_1 = 134/15,
% c_1 = -36/5, d_1 = 5/3, a_2 = 97/5, b_2 = -334/15, c_2 = 42/5, d_2 = -14/15.
