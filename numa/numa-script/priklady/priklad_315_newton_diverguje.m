% PŘÍKLAD 315: Newtonova metoda diverguje
% Řešte rovnici arctg(x) = 0 na intervalu <-1, 2> Newtonovou metodou. Fourierovy
% podmínky neplatí a z bodu x_0 = 2 se aproximace od kořene vzdalují. Skript má obojí
% ohlásit řádky POZOR.
clear;
f = @(x) atan(x);
a = -1;
b = 2;
tol = 1e-6;
metoda = 'newton';
g = [];
df = @(x) 1/(1 + x^2);
d2f = @(x) -2*x/(1 + x^2)^2;
NUMA_Script
% Očekávaný výstup: poslední aproximace x = −6.999943e+168, počet kroků: 9 a tři řádky
%                   POZOR. Říkají, že Fourierovy podmínky na <-1, 2> neplatí, že
%                   přesnost 1e-06 nebyla dosažena ani po 9 krocích a že výsledek leží
%                   mimo interval.
% Kořen je 0.
