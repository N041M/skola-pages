% PŘÍKLAD 110: přesnost jemnější než výpis
% Rombergova metoda s přesností 1e-10 a výpisem na 6 desetinných míst. Vypsaný výsledek
% takovou přesnost mít nemůže. Skript to má ohlásit řádkem POZOR.
clear;
f = @(x) exp(x);
a = 0;
b = 1;
tol = 1e-10;
metoda = 'romberg';
NUMA_Script
% Očekávaný výstup: I ~ 1.718282 a řádek „POZOR: Výpis s mist = 6 zaokrouhluje hruběji,
%                   než je přesnost 1e-10. Nastavte větší mist.“
