% PŘÍKLAD 363: tg x na <1, 2> s pólem v pi/2
% Funkce nemá v intervalu kořen, metody konvergují k pólu. Přehled počtů kroků nemá
% uvádět metody, které skončily v pólu, a správná derivace nemá dostat řádek POZOR.
clear;
f = @(x) tan(x);
a = 1;
b = 2;
metoda = 'puleni';
df = @(x) 1/cos(x)^2;
d2f = @(x) 2*sin(x)/cos(x)^3;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: poslední aproximace x = 1.570796, řádek „počty kroků všech metod:
%                   kořen v intervalu <1, 2> nenašla žádná metoda“ a žádný řádek POZOR
%                   o derivaci.
