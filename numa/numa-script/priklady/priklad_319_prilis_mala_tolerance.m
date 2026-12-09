% PŘÍKLAD 319: přesnost menší, než dovolí čísla s pohyblivou řádovou čárkou
% Rovnice e^x = 150 má kořen u x = 5.01. Sousední čísla s pohyblivou řádovou čárkou jsou
% tam od sebe dál než 2*tol, takže metoda půlení intervalu přesnosti 1e-16 dosáhnout
% nemůže. Výpočet má skončit a říct to.
clear;
f = @(x) exp(x) - 150;
a = 4;
b = 6;
tol = 1e-16;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: poslední aproximace x = 5.010635, počet kroků 52 a řádek „POZOR:
%                   Přesnost 1e-16 je menší než vzdálenost sousedních čísel s pohyblivou
%                   řádovou čárkou u kořene. Zvolte větší tol.“
