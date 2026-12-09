% PŘÍKLAD 114: výpis zaokrouhlí mez ze zadání
% Integrál z exp(x) od 0.125 do 1 lichoběžníkovou metodou s výpisem na 2 desetinná
% místa. Výpis píše dolní mez jako 0.12. Skript to má ohlásit řádkem POZOR.
clear;
f = @(x) exp(x);
a = 0.125;
b = 1;
n = 4;
metoda = 'lichobeznik';
d2f = @(x) exp(x);
mist = 2;
NUMA_Script
% Očekávaný výstup: I ~ 1.59 a řádek „POZOR: Výpis s mist = 2 zaokrouhluje i čísla ze
%                   zadání, například 0.125 na 0.13. Nastavte větší mist.“
