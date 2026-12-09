% PŘÍKLAD 218: hodnota v uzlu není konečné číslo
% Hodnoty jsou 1/x a jeden uzel je 0, takže y_uzly obsahuje Inf. Výpočet má skončit
% chybou.
clear;
x_uzly = [0 1 2 4];
y_uzly = 1./x_uzly;
x_cil = 1.5;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: y_uzly obsahuje hodnotu Inf nebo
%                   NaN. Zadejte konečná čísla.“
