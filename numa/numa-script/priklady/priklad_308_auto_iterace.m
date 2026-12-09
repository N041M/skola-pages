% PŘÍKLAD 308: skript volí metodu prosté iterace
% Řešte rovnici (x - 1)^3 + x - 1.2 = 0 na intervalu <0.5, 1.5> s přesností 1e-6. Druhá
% derivace mění v bodě x = 1 znaménko, takže Fourierovy podmínky neplatí. Skript má
% sestrojit g a zvolit metodu prosté iterace.
clear;
f = @(x) (x - 1)^3 + x - 1.2;
a = 0.5;
b = 1.5;
tol = 1e-6;
g = [];
df = @(x) 3*(x - 1)^2 + 1;
d2f = @(x) 6*(x - 1);
NUMA_Script
% Očekávaný výstup: metoda prosté iterace, λ = 2/(m + M) = 2/(1 + 1.75) = 0.727273, kořen
%                   x = 1.19283 ± 1e-06, počet kroků: 9. Metoda půlení intervalu má 20 kroků.
