% PŘÍKLAD 318: funkce g vede do bodu, kde f není reálná
% Rovnice ln(x) = 0 na intervalu <0.5, 2> s chybně zadanou funkcí g(x) = -1. Iterace
% skončí v bodě x = -1, kde má f komplexní hodnotu. Skript má tu hodnotu vypsat celou.
clear;
f = @(x) log(x);
a = 0.5;
b = 2;
metoda = 'iterace';
g = @(x) -1 + 0*x;
dg = @(x) 0*x;
NUMA_Script
% Očekávaný výstup: poslední aproximace x = −1, řádek POZOR s textem „v bodě -1 je
%                   f(x) = 0 + 3.141593i“ a v bloku KONTROLA řádek „Hodnota f v nalezeném
%                   bodě je 0 + 3.141593i (není reálná).“
