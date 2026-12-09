% PŘÍKLAD 303: Newtonova metoda se zadanou počáteční aproximací
% Řešte rovnici x^2 - 2 = 0 na intervalu <1, 2> Newtonovou metodou s počáteční
% aproximací x_0 = 2 a s přesností 1e-6.
clear;
f = @(x) x^2 - 2;
a = 1;
b = 2;
tol = 1e-6;
metoda = 'newton';
x0 = 2;
g = [];
df = @(x) 2*x;
d2f = @(x) 2;
NUMA_Script
% Očekávaný výstup: kořen x = 1.414214 ± 1e-06, počet kroků: 5.
% Kořen je odmocnina ze 2, tedy 1.414214.
