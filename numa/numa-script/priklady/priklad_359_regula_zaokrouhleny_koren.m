% PŘÍKLAD 359: regula falsi s výsledkem zaokrouhleným na 3 místa
% Kořen rovnice x^2 - 0.68403 = 0 je 0.827061. Poslední aproximace regula falsi je od něj
% blíž než tol, ale vypsané zaokrouhlené číslo už ne. Skript to má ohlásit řádkem POZOR.
clear;
f = @(x) x^2 - 0.68403;
a = 0.3;
b = 3;
tol = 0.005;
mist = 3;
metoda = 'regula';
NUMA_Script
% Očekávaný výstup: kořen x = 0.822 ± 0.005 a řádek, který začíná „POZOR: Funkce f mezi
%                   x - tol a x + tol nemění znaménko“.
