% PŘÍKLAD 328: přesnost zadaná jako počet desetinných míst
% Zadání chce přesnost na 4 desetinná místa a v tol je číslo 4 místo 0.5e-4. Skript má
% chybu ohlásit řádkem POZOR.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 4;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: x = 0.5 ± 4 a řádek „POZOR: Přesnost tol = 4 je neobvykle velká.
%                   Přesnost na p desetinných míst se zadává jako tol = 0.5*10^(-p).“
