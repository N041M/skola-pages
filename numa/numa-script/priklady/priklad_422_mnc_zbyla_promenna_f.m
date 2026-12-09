% PŘÍKLAD 422: číslo f, které v pracovním prostoru zbylo z jiného výpočtu
% Metoda nejmenších čtverců funkci f nepoužívá, takže číslo f výpočet nezastaví.
clear;
f = 5;
x_uzly = [0, 1, 2, 3];
y_uzly = [1, 3, 2, 5];
stupen = 1;
NUMA_Script
% Očekávaný výstup: y(x) = 1.1 + 1.1x a reziduum ||r|| = 1.643168.
