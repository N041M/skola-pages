% PŘÍKLAD 418: hodnota v bodě pro data v letopočtech
% Data příkladu 408 a hodnota v roce 2015. Koeficienty z normální rovnice jsou
% nepřesné, proto má řádek POZOR uvést i hodnotu a reziduum z přesnějšího výpočtu.
clear;
x_uzly = 2000:2010;
y_uzly = [369.71, 371.32, 373.45, 375.98, 377.70, 379.98, 382.09, 384.02, 385.83, 387.64, 390.10];
stupen = 2;
x_cil = 2015;
NUMA_Script
% Očekávaný výstup: y(2015) = 399.583002 a řádek POZOR, který končí „y(2015) = 399.583077
%                   a reziduum ||r|| = 0.652563.“
