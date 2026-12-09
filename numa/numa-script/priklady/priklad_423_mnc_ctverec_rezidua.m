% PŘÍKLAD 423: čtverec normy rezidua u metody nejmenších čtverců
% Proložte body přímkou y = a_1 + a_2*x, určete hodnotu v bodě x = 2.5, normu rezidua
% ||r|| a čtverec normy rezidua ||r||^2.
clear;
x_uzly = [0, 1, 2, 3, 4];
y_uzly = [2.1, 3.0, 3.8, 5.1, 6.2];
stupen = 1;
x_cil = 2.5;
NUMA_Script
% Očekávaný výstup: y(x) = 1.98 + 1.03x, y(2.5) = 4.555, reziduum ||r|| = 0.288097,
%                   ||r||² = 0.083, cond(B) = 22.46. Krok 4 v POSTUP vypíše řádky
%                   ||r||² = 0.12² + (−0.01)² + (−0.24)² + 0.03² + 0.1² = 0.083
%                   a ||r|| = √0.083 = 0.288097.
