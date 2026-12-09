% PŘÍKLAD 108: chybí derivace
% Lichoběžníková metoda bez zadané druhé derivace. Bez Symbolic Math Toolboxu má výpočet
% skončit chybou, která říká, co doplnit.
clear;
f = @(x) log(x);
a = 1;
b = 2;
n = 4;
tol = 1e-4;
metoda = 'lichobeznik';
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „Úloha 1: chybí derivace řádu 2. Zadejte ji
%                   jako d2f.“
