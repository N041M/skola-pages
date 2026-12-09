% PŘÍKLAD 121: samostatný skript do worksheetu včetně zachycené konstanty
% Integrál funkce h*x^2 od 0 do 1 obdélníkovou metodou s n = 4 podintervaly, kde h = 2
% je konstanta v zadání. Blok SKRIPT DO WORKSHEETU musí konstantu h zachytit ve funkcích f
% a d2f před přiřazením kroku h = (b - a)/n.
clear;
h = 2;
f = @(x) h*x^2;
a = 0;
b = 1;
n = 4;
tol = 1e-4;
metoda = 'obdelnik';
d2f = @(x) 2*h;
NUMA_Script
% Očekávaný výstup: I ~ 0.65625, M2 = 4 v bodě x = 0, |chyba| <= 0.010417, n pro přesnost
%                   0.0001 je 41. Blok SKRIPT DO WORKSHEETU definuje h = 2 a f = @(x) h*x^2
%                   před řádkem h = (b - a)/n a po zkopírování bez NUMA_Script.m vypíše
%                   I = 0.65625, M2 = 4, |chyba| <= 0.01041666667 a n_tol = 41.
