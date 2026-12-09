% PŘÍKLAD 354: Fourierovy podmínky pro strmou funkci
% f(x) = exp(24*x) - 100 na <0, 1>. Derivace f'(x) = 24*exp(24*x) je na celém intervalu
% aspoň 24 a f''(x) = 576*exp(24*x) je kladná, takže Fourierovy podmínky platí.
clear;
f = @(x) exp(24*x) - 100;
df = @(x) 24*exp(24*x);
d2f = @(x) 576*exp(24*x);
a = 0;
b = 1;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: metoda Newtonova metoda, kořen x = 0.191882 ± 1e-06 a řádek
%                   „f'(x) = 24e^(24x) nabývá hodnot od 24 do 6.357389e+11, je
%                   nenulová a nemění znaménko: ano“.
