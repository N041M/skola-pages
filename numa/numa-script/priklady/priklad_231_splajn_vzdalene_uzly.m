% PŘÍKLAD 231: kubický splajn s uzly vzdálenými 10000
% Uzly 0, 10000, 20000 a 30000 s hodnotami 10, 11, 9 a 12. Splajn prochází uzly, takže
% s(10000) = 11.
clear;
x_uzly = [0, 10000, 20000, 30000];
y_uzly = [10, 11, 9, 12];
x_cil = 10000;
metoda = 'splajn';
NUMA_Script
% Očekávaný výstup: s_0(x) = 10 + 0.000213x − 1.13e-12 · x³ na <0, 10000>
%                   a s(10000) = 11.
