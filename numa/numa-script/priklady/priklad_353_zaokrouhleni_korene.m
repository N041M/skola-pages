% PŘÍKLAD 353: zaokrouhlení kořene a přesnost
% Rovnice x^2 - 1.0871 = 0 na <1, 3> metodou půlení intervalu s přesností 1e-6. Kořen je
% 1.042640878. Zaokrouhlení výsledku na šest míst ho posune o víc, než dovolí rozdíl
% tol - (b_i - a_i)/2, takže skript vypíše kořen s jedním místem navíc.
clear;
f = @(x) x^2 - 1.0871;
a = 1;
b = 3;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: kořen x = 1.0426416 ± 1e-06.
