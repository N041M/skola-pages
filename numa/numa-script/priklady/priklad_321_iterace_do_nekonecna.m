% PŘÍKLAD 321: prostá iterace, která uteče do nekonečna
% Rovnice x^2 + 1 = 0 nemá reálný kořen a iterace s g(x) = x^2 + x + 1 roste nade všechny
% meze. Výpočet má doběhnout až na konec bloku KONTROLA.
clear;
f = @(x) x^2 + 1;
a = 0;
b = 1;
metoda = 'iterace';
g = @(x) x^2 + x + 1;
dg = @(x) 2*x + 1;
NUMA_Script
% Očekávaný výstup: poslední aproximace x = 3.882861e+206, tři řádky POZOR a v bloku
%                   KONTROLA řádek „Funkce MATLABu fzero se nespustila, protože f v
%                   nalezeném bodě nemá reálnou konečnou hodnotu.“
