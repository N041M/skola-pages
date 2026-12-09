% PŘÍKLAD 122: integrál s přesností tol bez řádku n
% Ukázkový test (D_zkouska/ukazka_NUMA.pdf, úloha 3): integrál z exp(x)*cos(x) od 0 do pi/2
% obdélníkovou metodou s chybou nejvýš 1e-3. Řádek n chybí, takže skript počítá s n = 10 a
% má ohlásit, že taková chyba je větší než tol.
clear;
f = @(x) exp(x)*cos(x);
a = 0;
b = pi/2;
tol = 1e-3;
metoda = 'obdelnik';
NUMA_Script
% Očekávaný výstup: I ~ 1.911207, |chyba| <= 0.015537, n pro přesnost 0.001 je 40,
%                   „I pro n = 40 je 1.905612 ± 0.001“ a řádek „POZOR: Řádek n chybí,
%                   skript proto počítá s n = 10. Odhad chyby 0.015537 je větší než
%                   tol = 0.001. Pro tuto přesnost platí I pro n = 40.“
