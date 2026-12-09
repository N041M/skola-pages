% PŘÍKLAD 403: proložení dat funkcí y = a_1 + a_2*exp(x)
% Model z přednášky NUMA_06a, část 2: y = a_1*f_1(x) + a_2*f_2(x) s f_1(x) = 1 a
% f_2(x) = exp(x).
clear;
x_uzly = [0, 0.5, 1, 1.5, 2];
y_uzly = [3.1, 4.2, 6.5, 9.9, 15.8];
baze = {@(x) 1, @(x) exp(x)};
x_cil = 1.2;
NUMA_Script
% Očekávaný výstup: y(x) = 1.017325 + 1.996396e^x, y(1.2) = 7.645594 a reziduum
%                   ||r|| = 0.16599.
