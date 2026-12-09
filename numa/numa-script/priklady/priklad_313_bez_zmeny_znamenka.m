% PŘÍKLAD 313: funkce na intervalu nemění znaménko
% Rovnice x^2 + 1 = 0 na intervalu <0, 1> nemá kořen. Výpočet má skončit chybou, která
% říká, co s intervalem dělat.
clear;
f = @(x) x^2 + 1;
a = 0;
b = 1;
tol = 1e-6;
g = [];
df = @(x) 2*x;
d2f = @(x) 2;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „Úloha 3: f(a) = 1 a f(b) = 2 nemají opačná
%                   znaménka. Zvolte jiný interval. S hledat_interval = true ho skript
%                   pomůže najít.“
