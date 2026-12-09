% PŘÍKLAD 112: Simpsonova metoda se zadanou jen druhou derivací
% Simpsonova metoda potřebuje čtvrtou derivaci. Bez Symbolic Math Toolboxu má výpočet
% skončit chybou, která říká, kterou proměnnou doplnit.
clear;
f = @(x) log(x);
a = 1;
b = 2;
n = 4;
metoda = 'simpson';
d2f = @(x) -1/x^2;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „Úloha 1: chybí derivace řádu 4. Zadejte ji
%                   jako d4f.“
