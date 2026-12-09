% PŘÍKLAD 213: překlep ve jméně proměnné
% Bod je zadaný jako X_cil místo x_cil. Skript má překlep ohlásit řádkem POZOR. Protože
% x_cil chybí, vypíše jen polynom bez hodnoty v bodě.
clear;
x_uzly = [0, 1, 2];
y_uzly = [1, 3, 2];
X_cil = 0.5;
NUMA_Script
% Očekávaný výstup: řádek „POZOR: Proměnnou X_cil skript nepoužil. Nemá se jmenovat
%                   x_cil?“ a polynom p(x) = 1 + 3.5x − 1.5x² bez řádku s hodnotou.
