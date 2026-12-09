% PŘÍKLAD 209: uzly zapsané do sloupce
% Tabulka z příkladu 201 s uzly a hodnotami zapsanými do sloupce. Výsledek má být stejný
% jako v příkladu 203.
clear;
x_uzly = [-1; 0; 1; 2];
y_uzly = [2; 1; 0; 5];
x_cil = 0.5;
metoda = 'lagrange';
NUMA_Script
% Očekávaný výstup: metoda Lagrangeův tvar, koeficienty a_0, ..., a_3: 1, −2, 0, 1,
%                   p(0.5) = 0.125.
