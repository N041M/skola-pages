% PŘÍKLAD 348: derivace, která se nuly jen dotkne
% Rovnice x^3 - 2 = 0 na <-1, 2> Newtonovou metodou. Derivace 3*x^2 je v bodě 0 nulová
% a znaménko nemění. Skript má u Fourierových podmínek napsat, že f' není nenulová.
clear;
f = @(x) x^3 - 2;
df = @(x) 3*x^2;
d2f = @(x) 6*x;
a = -1;
b = 2;
metoda = 'newton';
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: řádek „f'(x) = 3x² nabývá hodnot od 0 do 12, je nenulová a nemění
%                   znaménko: ne“.
