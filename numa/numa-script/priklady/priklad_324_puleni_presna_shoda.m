% PŘÍKLAD 324: polovina intervalu se rovná přesnosti přesně
% Rovnice x^2 = 0.3 na intervalu <0, 0.8> s přesností 0.05. V řádku i = 3 je
% (b_3 - a_3)/2 = 0.8/16 = 0.05, tedy přesně tol. Odhad předem má vyjít i = 3 a tabulka
% má skončit řádkem i = 3.
clear;
f = @(x) x^2 - 0.3;
a = 0;
b = 0.8;
tol = 0.05;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: kořen x = 0.55 ± 0.05, v kroku 3 postupu „tedy i = 3“ a počet kroků 4.
