% PŘÍKLAD 343: kořen, ve kterém funkce nemění znaménko
% Rovnice (x - 1)^2 = 0 metodou prosté iterace s g(x) = (x + 1)/2. Funkce fzero bez změny
% znaménka kořen nenajde. Blok KONTROLA to má říct jednou větou.
clear;
f = @(x) (x - 1)^2;
a = 0.5;
b = 2;
metoda = 'iterace';
g = @(x) (x + 1)/2;
dg = @(x) 0.5 + 0*x;
x0 = 1.5;
NUMA_Script
% Očekávaný výstup: řádek „kořen x = 1.000001 ± 1e-06“ a v bloku KONTROLA řádek „Funkce
%                   MATLABu fzero nenašla změnu znaménka funkce f, takže výsledek nemá s
%                   čím porovnat.“
