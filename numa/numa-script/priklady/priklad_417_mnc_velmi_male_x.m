% PŘÍKLAD 417: parabola pro body kolem 10^(-4)
% Pivot při eliminaci je menší než 10^(-9). Výpis ho má ukázat s mist platnými
% číslicemi, aby šel řádek zpětné substituce přepočítat.
clear;
x_uzly = [0.0001, 0.0002, 0.0003, 0.0004, 0.0005];
y_uzly = [1.2, 1.9, 3.1, 3.9, 5.2];
stupen = 2;
NUMA_Script
% Očekávaný výstup: řádek „a_3 = 0.000000008/1.4e-15 = 5714285.714286“.
