% PŘÍKLAD 221: velké uzly a Vandermondova matice
% Čtyři uzly od 0 do 60000. Koeficient u x^3 je malý, ale jeho člen na uzlech malý není.
% Skript ho nemá nahradit nulou, jinak vyjde špatná hodnota v bodě x_cil.
clear;
x_uzly = [0 20000 40000 60000];
y_uzly = [1 2 0 3];
x_cil = 30000;
metoda = 'vandermonde';
NUMA_Script
% Očekávaný výstup: řádky „p(30000) = 0.875“ a „koeficienty a_0, ..., a_3: 1, 0.000258,
%                   −1.38e-08, 1.67e-13“.
