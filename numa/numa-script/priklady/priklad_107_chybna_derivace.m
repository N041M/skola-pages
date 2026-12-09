% PŘÍKLAD 107: chyba ve vzorci derivace
% Integrál funkce cos(x)/x od 1 do 3 obdélníkovou metodou. Druhá derivace má u členu
% 2*x*sin(x) chybně znaménko minus. Skript má chybu ohlásit řádkem POZOR.
clear;
f = @(x) cos(x)/x;
a = 1;
b = 3;
n = 10;
tol = 1e-6;
metoda = 'obdelnik';
d2f = @(x) ((2 - x^2)*cos(x) - 2*x*sin(x))/x^3;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: M2 = 1.20427 v bodě x = 1.110197 a řádek „POZOR: Zadaná derivace se od
%                   numerické derivace liší až o 3.347669. Zkontrolujte její vzorec.“ Se
%                   správnou derivací je M2 = 2.223245.
% Řádek pouzit_syms = false je tu proto, že se Symbolic Math Toolboxem skript zadané
% derivace nepoužije.
