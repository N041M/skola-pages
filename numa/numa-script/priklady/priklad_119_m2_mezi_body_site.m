% PŘÍKLAD 119: maximum druhé derivace mezi body sítě
% Lichoběžníková metoda pro f(x) = 1/(1 + x^2) na <-1, 2> s n = 10. Druhá derivace
% f''(x) = (6*x^2 - 2)/(1 + x^2)^3 má největší absolutní hodnotu 2 v bodě x = 0, který
% mezi body sítě 2001 bodů na <-1, 2> není.
clear;
f = @(x) 1/(1 + x^2);
d2f = @(x) (6*x^2 - 2)/(1 + x^2)^3;
a = -1;
b = 2;
n = 10;
metoda = 'lichobeznik';
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: M2 = 2 v bodě x = 0, I ~ 1.8876 a |chyba| <= 0.045.
