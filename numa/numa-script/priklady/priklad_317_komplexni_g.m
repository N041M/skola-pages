% PŘÍKLAD 317: funkce g má komplexní hodnoty
% Řešte rovnici x^3 - sin(x) = 0 na intervalu <0.7, 1> metodou prosté iterace. Zadaná g
% patří k zápornému kořenu a na tomto intervalu má komplexní hodnoty. Skript to má
% ohlásit řádkem POZOR.
clear;
f = @(x) x^3 - sin(x);
a = 0.7;
b = 1;
tol = 1e-6;
metoda = 'iterace';
g = @(x) -(-sin(x))^(1/3);
df = @(x) 3*x^2 - cos(x);
d2f = @(x) 6*x + sin(x);
dg = @(x) cos(x)/(3*(-sin(x))^(2/3));
NUMA_Script
% Očekávaný výstup: poslední aproximace x = 0.85, počet kroků: 0 a řádek „POZOR: Funkce
%                   g nebo g' nemá na <0.7, 1> reálné konečné hodnoty. Zkontrolujte
%                   úpravu rovnice na tvar x = g(x).“
