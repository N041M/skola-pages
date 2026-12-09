% PŘÍKLAD 309: skript volí metodu půlení intervalu
% Řešte rovnici x^3 - sin(x) = 0 na intervalu <-1, -0.5> s přesností 1e-6. První
% derivace na intervalu mění znaménko, takže Fourierovy podmínky neplatí a skript funkci
% g nesestrojí. Má zvolit metodu půlení intervalu.
clear;
f = @(x) x^3 - sin(x);
a = -1;
b = -0.5;
tol = 1e-6;
g = [];
df = @(x) 3*x^2 - cos(x);
d2f = @(x) 6*x + sin(x);
NUMA_Script
% Očekávaný výstup: metoda půlení intervalu, kořen x = −0.9286261 ± 1e-06, počet kroků:
%                   19.
