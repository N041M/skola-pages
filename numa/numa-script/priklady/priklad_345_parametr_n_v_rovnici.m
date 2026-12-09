% PŘÍKLAD 345: parametr n ve funkci f
% Rovnice x^n - 2 = 0 s parametrem n = 3. Proměnná n jinak znamená počet podintervalů
% integrálu. Funkce f ji používá, takže skript má úlohu řešit jako rovnici.
clear;
n = 3;
f = @(x) x^n - 2;
a = 0;
b = 2;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: řádky „metoda: metoda půlení intervalu“ a „kořen x = 1.2599211 ±
%                   1e-06“.
