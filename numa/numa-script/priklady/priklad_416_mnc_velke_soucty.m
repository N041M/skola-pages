% PŘÍKLAD 416: parabola pro body kolem 10^4
% Součty x_i^4 v normální rovnici mají přes 15 číslic. Výpis je má ukázat jen
% s platnými číslicemi a ne s číslicemi, které double nemá.
clear;
x_uzly = [12345, 23456, 34567, 45678, 56789];
y_uzly = [1, 2, 3, 4, 5.5];
stupen = 2;
NUMA_Script
% Očekávaný výstup: v normální rovnici prvek 1.65076213722569e+19 a koeficienty
%                   a_1 = 0.226311, a_2 = 0.000059, a_3 = 5.79e-10.
