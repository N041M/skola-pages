% PŘÍKLAD 414: body, které leží přesně na přímce y = 2*x
% Absolutní člen přímky je nula. Výpis ho má ukázat jako 0, ne jako šum zaokrouhlení,
% a bez řádku POZOR.
clear;
x_uzly = [0.1, 0.2, 0.3, 0.4];
y_uzly = [0.2, 0.4, 0.6, 0.8];
stupen = 1;
NUMA_Script
% Očekávaný výstup: y(x) = 0 + 2x, koeficienty a_1 = 0, a_2 = 2, reziduum
%                   ||r|| = 0, v postupu řádek „a_1 = (2 − 1 · 2)/4 = 0“ a žádný řádek
%                   POZOR.
