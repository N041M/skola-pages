% PŘÍKLAD 115: odhad chyby těsně nad posledním desetinným místem výpisu
% Integrál z x^4 od 0 do 1 Simpsonovou metodou s n = 10. Odhad chyby je 1.3333e-05.
% Výpis na 6 desetinných míst by ho zaokrouhlil dolů na 0.000013, pod skutečnou chybu.
% Skript ho má vypsat zaokrouhlený nahoru.
clear;
f = @(x) x^4;
a = 0;
b = 1;
n = 10;
metoda = 'simpson';
d4f = @(x) 24 + 0*x;
NUMA_Script
% Očekávaný výstup: I ~ 0.200013 a řádky „|chyba| <= 0.0000134“ a „Skutečná chyba |I -
%                   integral| je 1.33e-05.“
