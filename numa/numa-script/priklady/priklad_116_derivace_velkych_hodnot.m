% PŘÍKLAD 116: správná derivace funkce s velkými hodnotami
% Integrál z x^3 od 0 do 100 Simpsonovou metodou. Čtvrtá derivace je 0 a je zadaná
% správně. Numerická derivace má u hodnot kolem 10^6 chybu ze zaokrouhlení. Skript kvůli
% ní nemá hlásit špatný vzorec derivace.
clear;
f = @(x) x^3;
a = 0;
b = 100;
n = 4;
metoda = 'simpson';
d4f = @(x) 0*x;
NUMA_Script
% Očekávaný výstup: I ~ 25000000, řádek „|chyba| <= 0“ a žádný řádek POZOR.
