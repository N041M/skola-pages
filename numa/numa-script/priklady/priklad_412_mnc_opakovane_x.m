% PŘÍKLAD 412: parabola pro data s opakovaným bodem x
% Bod 4.6 je změřen dvakrát. Parabola prochází krajními body přesně, takže složky
% rezidua r_1 a r_4 jsou nulové.
clear;
x_uzly = [3.7, 4.6, 4.6, 4.7];
y_uzly = [4.4, 4.8, 4.7, 4.3];
stupen = 2;
NUMA_Script
% Očekávaný výstup: složky rezidua 0, 0.05, −0.05, 0.
