% PŘÍKLAD 351: klesající g a max |g'(x)| větší než 0.5
% Rovnice x = 0.6 - 0.8*(x - 0.5)^3 na <0, 1> s přesností 1e-6. Derivace
% g'(x) = -2.4*(x - 0.5)^2 je na celém intervalu nekladná a max |g'(x)| = 0.6. Kořen
% proto leží vždy mezi dvěma po sobě jdoucími aproximacemi a pravidlo |x_i - x_(i-1)| <= tol
% zaručuje chybu nejvýš tol i pro max |g'(x)| > 0.5.
clear;
f = @(x) x - 0.6 + 0.8*(x - 0.5)^3;
g = @(x) 0.6 - 0.8*(x - 0.5)^3;
dg = @(x) -2.4*(x - 0.5)^2;
a = 0;
b = 1;
tol = 1e-6;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: metoda prosté iterace, kořen x = 0.599219 ± 1e-06, počet kroků: 4.
%                   Důvod obsahuje větu „Protože g'(x) <= 0, leží kořen mezi dvěma po sobě
%                   jdoucími aproximacemi a pravidlo |x_i − x_(i-1)| <= tol zaručuje chybu
%                   nejvýš tol.“
% Kořen je 0.599218607.
