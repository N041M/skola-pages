% PŘÍKLAD 120: integrál z 1/sqrt(x) od 0 do 1 obdélníkovou metodou
% Druhá derivace nemá u nuly konečné maximum a f(0) neexistuje. Řádek POZOR má poradit
% metodu, která krajní body nepotřebuje.
clear;
f = @(x) 1/sqrt(x);
a = 0;
b = 1;
n = 10;
metoda = 'obdelnik';
d2f = @(x) 0.75*x^(-2.5);
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: I ~ 1.808922, M2 není konečné a řádek POZOR, který radí metodu
%                   'zdvojovani_obdelnik'.
