% PŘÍKLAD 320: funkce mění znaménko v bodě, kde není spojitá
% Funkce tg(x) má na intervalu <1, 2> v krajních bodech opačná znaménka, ale kořen tam
% nemá. V bodě x = pi/2 není spojitá. Skript má ohlásit, že nalezený bod není kořen.
clear;
f = @(x) tan(x);
a = 1;
b = 2;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: poslední aproximace x = 1.570796 a řádek POZOR, který končí „Funkce f tam nejspíš není
%                   spojitá a bod není kořen. Zvolte jiný interval.“
