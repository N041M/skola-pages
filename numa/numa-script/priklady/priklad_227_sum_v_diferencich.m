% PŘÍKLAD 227: zaokrouhlovací šum v tabulce poměrných diferencí
% Hodnoty 0.1, 0.2, 0.3, 0.4 leží na přímce. Diference řádu 2 a 3 jsou nula, ale počítač
% je spočítá jako čísla kolem 1e-17. Skript je má vypsat jako 0.
clear;
x_uzly = [0 1 2 3];
y_uzly = [0.1 0.2 0.3 0.4];
x_cil = 1.5;
metoda = 'newton';
NUMA_Script
% Očekávaný výstup: řádky „f[x_0, ..., x_2] = (0.1 − 0.1)/(2 − 0) = 0“ a
%                   „p(x) = 0.1 + 0.1x + 0x · (x − 1) + 0x · (x − 1) · (x − 2)“.
