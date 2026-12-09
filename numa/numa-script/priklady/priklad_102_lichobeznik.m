% PŘÍKLAD 102: lichoběžníková metoda
% Vypočtěte integrál funkce ln(x) od 1 do 2 lichoběžníkovou metodou s n = 4
% podintervaly. Odhadněte chybu a určete počet podintervalů pro přesnost 1e-4.
clear;
f = @(x) log(x);
a = 1;
b = 2;
n = 4;
tol = 1e-4;
metoda = 'lichobeznik';
d2f = @(x) -1/x^2;
NUMA_Script
% Očekávaný výstup: I ~ 0.3837, M2 = 1 v bodě x = 1, |chyba| <= 0.005209, n pro přesnost
%                   0.0001 je 29, funkce integral dává 0.386294.
% Přesná hodnota integrálu je 2*ln(2) - 1 = 0.386294.
