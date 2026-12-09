% PŘÍKLAD 301: metodu vybere skript
% Řešte rovnici x - cos(x) = 0 na intervalu <0, 1> s přesností na 4 desetinná místa.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0.5e-4;
g = @(x) cos(x);
df = @(x) 1 + sin(x);
d2f = @(x) cos(x);
dg = @(x) -sin(x);
NUMA_Script
% Očekávaný výstup: metoda Newtonova metoda, počáteční aproximace x_0 = 1, kořen x =
%                   0.739085 ± 5e-05, počet kroků: 3.
% Kořen je 0.739085.
