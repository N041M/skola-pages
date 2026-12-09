% PŘÍKLAD 350: počet kroků metody půlení intervalu
% Najděte kořen rovnice x - cos(x) = 0 na <0, 1> metodou půlení intervalu s přesností na
% 4 desetinná místa. Funkce puleni.m, mybisect.m a bisect.m ze cvičení vrátí pro toto
% zadání 15 kroků a x = 0.73910522.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0.5e-4;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: kořen x = 0.739105 ± 5e-05, počet kroků: 15, v kroku 3 postupu
%                   „tedy i = 14“ a „Počet kroků je i + 1 = 15, protože první krok počítá
%                   x_0.“
% Kořen je 0.739085.
