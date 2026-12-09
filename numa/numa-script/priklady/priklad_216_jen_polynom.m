% PŘÍKLAD 216: zadání chce jen polynom
% Tabulka z příkladu 201 bez bodu x_cil. Skript má vypsat polynom a postup bez kroku,
% který počítá hodnotu v bodě.
clear;
x_uzly = [-1, 0, 1, 2];
y_uzly = [2, 1, 0, 5];
NUMA_Script
% Očekávaný výstup: p(x) = 1 − 2x + x³, žádný řádek s hodnotou v bodě a postup
%                   se čtyřmi kroky, z nichž poslední je „4) Koeficienty po roznásobení“.
