% PŘÍKLAD 211: hodnota ve dvou bodech najednou
% Zadání chce hodnotu polynomu v bodech 0.5 a 1.5. Skript počítá jeden bod na jedno
% spuštění. Výpočet má skončit chybou, která to říká.
clear;
x_uzly = [0, 1, 2];
y_uzly = [1, 3, 2];
x_cil = [0.5, 1.5];
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „Úloha 2: x_cil musí být jedno číslo. Pro další
%                   bod spusťte skript znovu.“
