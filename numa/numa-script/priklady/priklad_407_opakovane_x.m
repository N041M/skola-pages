% PŘÍKLAD 407: opakované měření ve stejném bodě
% Metoda nejmenších čtverců dovoluje víc hodnot y v jednom bodě x, interpolace ne.
clear;
x_uzly = [1, 1, 2, 2, 3];
y_uzly = [1.9, 2.1, 3.8, 4.1, 6.2];
stupen = 1;
NUMA_Script
% Očekávaný výstup: y(x) = −0.121429 + 2.078571x a reziduum ||r|| = 0.301188.
