% PŘÍKLAD 104: zdvojnásobování počtu kroků
% Vypočtěte integrál funkce 4/(1 + x^2) od 0 do 1 lichoběžníkovou metodou se
% zdvojnásobováním počtu kroků s přesností 1e-4.
clear;
f = @(x) 4/(1 + x^2);
a = 0;
b = 1;
tol = 1e-4;
metoda = 'zdvojovani';
NUMA_Script
% Očekávaný výstup: I ~ 3.141582, počet zdvojnásobení k = 7, tedy 128 podintervalů, |T_7
%                   − T_6| = 3.05e-05.
% Přesná hodnota integrálu je pi = 3.141593.
