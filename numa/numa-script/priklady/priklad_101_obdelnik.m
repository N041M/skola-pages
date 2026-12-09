% PŘÍKLAD 101: obdélníková metoda
% Vypočtěte integrál funkce e^x od 0 do 1 obdélníkovou metodou s n = 4 podintervaly.
% Odhadněte chybu a určete počet podintervalů pro přesnost 1e-4.
clear;
f = @(x) exp(x);
a = 0;
b = 1;
n = 4;
tol = 1e-4;
metoda = 'obdelnik';
d2f = @(x) exp(x);
NUMA_Script
% Očekávaný výstup: I ~ 1.713815, M2 = 2.718282 v bodě x = 1, |chyba| <= 0.007079, n pro
%                   přesnost 0.0001 je 34, funkce integral dává 1.718282. POSTUP značí
%                   středy podintervalů s_i = x_i + h/2 a píše I ~ h · (f(s_0) + ... +
%                   f(s_(n-1))).
% Přesná hodnota integrálu je e - 1 = 1.718282.
