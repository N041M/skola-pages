% PŘÍKLAD 106: Simpsonova metoda a polynom stupně 3
% Vypočtěte integrál funkce x^3 od 0 do 2 Simpsonovou metodou s n = 4 podintervaly.
% Čtvrtá derivace je nulová, takže odhad chyby má vyjít 0.
clear;
f = @(x) x^3;
a = 0;
b = 2;
n = 4;
tol = 1e-4;
metoda = 'simpson';
d4f = @(x) 0;
NUMA_Script
% Očekávaný výstup: I ~ 4, M4 = 0 v bodě x = 0, |chyba| <= 0, n pro přesnost 0.0001 je
%                   2. Výpis nemá žádný řádek POZOR.
% Přesná hodnota integrálu je 4.
