% PŘÍKLAD 118: obdélníková metoda se zdvojnásobováním počtu kroků
% Ukázkový test, úloha 3c: Vypočtěte integrál funkce e^x*cos(x) od 0 do pi/2 obdélníkovou
% metodou. Postupně zdvojnásobujte počet kroků, dokud se dva po sobě jdoucí výsledky
% neliší nejvýš o 1e-3.
clear;
f = @(x) exp(x)*cos(x);
a = 0;
b = pi/2;
tol = 1e-3;
metoda = 'zdvojovani_obdelnik';
NUMA_Script
% Očekávaný výstup: I ~ 1.905385, počet zdvojnásobení k = 6, tedy 64 podintervalů, |I_6
%                   − I_5| = 4.37e-04.
% Přesná hodnota integrálu je (e^(pi/2) - 1)/2 = 1.905239.
