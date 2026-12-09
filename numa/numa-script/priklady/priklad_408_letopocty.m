% PŘÍKLAD 408: parabola pro data v letopočtech
% Koncentrace CO2 na observatoři Mauna Loa v letech 2000 až 2010, z příkladu 3 ve cvičení
% cviceni_06.m. U letopočtů je normální rovnice špatně podmíněná a Gaussova eliminace
% ztrácí číslice. Skript to má ohlásit řádkem POZOR.
clear;
x_uzly = 2000:2010;
y_uzly = [369.71, 371.32, 373.45, 375.98, 377.70, 379.98, 382.09, 384.02, 385.83, 387.64, 390.10];
stupen = 2;
NUMA_Script
% Očekávaný výstup: y(x) = −33145.658024 + 31.397928x − 0.00732x² a řádek, který
%                   začíná „POZOR: Normální rovnice je špatně podmíněná, cond(A'*A) =
%                   9.893e+21“ a uvádí přesnější
%                   koeficienty a_1 = -33142.304196, a_2 = 31.394583, a_3 = -0.007319
%                   a reziduum ||r|| = 0.652563.
