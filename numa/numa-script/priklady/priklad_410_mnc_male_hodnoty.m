% PŘÍKLAD 410: parabola pro body s malými hodnotami x
% Při eliminaci vzniknou prvky menší než 0.001. Postup je má vypsat s tolika platnými
% číslicemi, aby šel každý řádek zpětné substituce přepočítat z vypsaných čísel.
clear;
x_uzly = [0.1, 0.2, 0.3];
y_uzly = [0.52, 0.42, 0.05];
stupen = 2;
NUMA_Script
% Očekávaný výstup: y(x) = 0.35 + 3.05x − 13.5x² a v postupu řádek
%                   „a_3 = (−0.0009)/0.0000666667 = −13.5“.
