% PŘÍKLAD 355: rovnice x = tg x z ukázkové zkoušky metodou regula falsi
% Na <pi, 3*pi/2> je v pravém krajním bodě pól. Hodnota f(b) vyjde v pohyblivé řádové
% čárce asi -5.4e15, takže metoda regula falsi se od bodu pi téměř nepohne. Kořen je
% 4.493409. Skript má ohlásit, že výsledek kořen není.
clear;
f = @(x) x - tan(x);
a = pi;
b = 3*pi/2;
tol = 1e-5;
metoda = 'regula';
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: kořen x = 3.141593 ± 1e-05, počet kroků: 2 a řádek, který začíná
%                   „POZOR: Funkce f mezi x - tol a x + tol nemění znaménko“.
