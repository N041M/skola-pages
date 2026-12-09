% PŘÍKLAD 325: přesnost jemnější než výpis
% Rovnice z příkladu 301 Newtonovou metodou s přesností 1e-10 a výpisem na 6 desetinných
% míst. Vypsaný kořen takovou přesnost mít nemůže. Skript to má ohlásit řádkem POZOR.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 1e-10;
metoda = 'newton';
df = @(x) 1 + sin(x);
d2f = @(x) cos(x);
NUMA_Script
% Očekávaný výstup: kořen x = 0.7390851332 ± 1e-10 a řádek „POZOR: Výpis s mist = 6
%                   zaokrouhluje hruběji, než je přesnost 1e-10. Nastavte větší mist.“
