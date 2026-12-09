% PŘÍKLAD 338: výpis zaokrouhlí interval ze zadání
% Krajní body 1.125 a 1.875 mají 3 desetinná místa a výpis jen 2. Skript to má ohlásit
% řádkem POZOR.
clear;
f = @(x) x^3 - x - 1;
a = 1.125;
b = 1.875;
tol = 1e-2;
mist = 2;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: kořen x = 1.33 ± 0.01 a řádek „POZOR: Výpis s mist = 2 zaokrouhluje i
%                   čísla ze zadání, například 1.125 na 1.13. Nastavte větší mist.“
