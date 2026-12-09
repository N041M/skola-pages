% PŘÍKLAD 337: prostá iterace skončí od kořene dál, než je přesnost
% Rovnice exp(x) - 3*x = 0 s g(x) = exp(x)/3 a přesností 1e-3. Poslední dvě aproximace
% se liší o méně než tol, ale chyba výsledku je větší. Skript to má ohlásit řádkem
% POZOR.
clear;
f = @(x) exp(x) - 3*x;
a = 0;
b = 1;
tol = 1e-3;
metoda = 'iterace';
g = @(x) exp(x)/3;
dg = @(x) exp(x)/3;
NUMA_Script
% Očekávaný výstup: kořen x = 0.617686 ± 0.001 a řádek „POZOR: Funkce f mezi x - tol a x +
%                   tol nemění znaménko, takže kořen leží od výsledku dál, než je přesnost
%                   0.001. Pravidlo |x_i - x_(i-1)| <= tol takovou chybu nevylučuje.
%                   Zvolte menší tol nebo jinou metodu.“
