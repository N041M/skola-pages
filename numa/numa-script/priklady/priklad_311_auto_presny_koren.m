% PŘÍKLAD 311: metodu vybere skript, střed intervalu je přesný kořen
% Rovnici z příkladu 310 řešte metodou, kterou vybere skript. Metoda půlení intervalu tu
% má 1 krok, protože už první krok vypočte střed intervalu a ten je přesný kořen.
clear;
f = @(x) x^2 - 4;
a = 1;
b = 3;
tol = 1e-6;
g = [];
df = @(x) 2*x;
d2f = @(x) 2;
NUMA_Script
% Očekávaný výstup: metoda Newtonova metoda, kořen x = 2 ± 1e-06, počet kroků: 5. Důvod
%                   končí větou „Počet kroků Newtonovy metody je 5, metody půlení
%                   intervalu 1.“
% Kořen je 2.
