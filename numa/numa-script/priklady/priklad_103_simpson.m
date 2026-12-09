% PŘÍKLAD 103: Simpsonova metoda
% Integrál z příkladu 102 vypočtěte Simpsonovou metodou s n = 4 podintervaly.
clear;
f = @(x) log(x);
a = 1;
b = 2;
n = 4;
tol = 1e-4;
metoda = 'simpson';
d4f = @(x) -6/x^4;
NUMA_Script
% Očekávaný výstup: I ~ 0.38626, M4 = 6 v bodě x = 1, |chyba| <= 0.000131, n pro
%                   přesnost 0.0001 je 6, funkce integral dává 0.386294.
% Přesná hodnota integrálu je 2*ln(2) - 1 = 0.386294.
