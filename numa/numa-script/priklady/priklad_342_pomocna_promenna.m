% PŘÍKLAD 342: pomocná proměnná se jménem podobným proměnné úlohy
% Konstanta G je použitá ve funkci f. Od proměnné g se liší jen velikostí písmene. Skript
% ji nemá hlásit jako překlep.
clear;
G = 9.81;
f = @(x) G*x - 5;
a = 0;
b = 2;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: řádek „kořen x = 0.5096846 ± 1e-06“ a žádný řádek POZOR.
