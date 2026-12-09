% PŘÍKLAD 411: přímka pro data v letopočtech
% Koncentrace CO2 v letech 2000 až 2008. Gaussova eliminace normální rovnice ztratí
% číslice a koeficient a_1 se od přesného -3615.33844444 liší v posledním vypsaném místě.
% Skript to má ohlásit řádkem POZOR.
clear;
x_uzly = 2000:2008;
y_uzly = [369.6, 371.22, 374.66, 377.58, 377.39, 379.85, 381.64, 383.61, 386.14];
stupen = 1;
NUMA_Script
% Očekávaný výstup: y(x) = −3615.338445 + 1.992667x a řádek, který začíná „POZOR:
%                   Normální rovnice je špatně podmíněná, cond(A'*A) = 2.419e+12“ a uvádí
%                   přesnější koeficienty a_1 = -3615.338444, a_2 = 1.992667 a reziduum
%                   ||r|| = 2.093417.
