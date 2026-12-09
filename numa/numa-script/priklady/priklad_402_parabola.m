% PŘÍKLAD 402: proložení dat parabolou
% Data z příkladu 2 ve cvičení cviceni_06.m. Hledá se y = a_1 + a_2*x + a_3*x^2.
clear;
x_uzly = [-0.04, 0.93, 1.95, 2.90, 3.83, 5.00, 5.98, 7.05, 8.21, 9.08, 10.09];
y_uzly = [-8.66, -6.44, -4.36, -3.27, -0.88, 0.87, 3.31, 4.63, 6.19, 7.40, 8.85];
stupen = 2;
NUMA_Script
% Očekávaný výstup: y(x) = −8.570057 + 2.151217x − 0.041971x² a reziduum
%                   ||r|| = 0.879618.
