% PŘÍKLAD 357: hledání intervalu, když hledat_do neleží na kroku
% Tabulka od 0 do 1 s krokem 0.3 má body 0, 0.3, 0.6 a 0.9. Funkce x - 0.95 mění
% znaménko až mezi 0.9 a 1, takže tabulka musí mít i bod 1.
clear;
f = @(x) x - 0.95;
hledat_interval = true;
hledat_od = 0;
hledat_do = 1;
hledat_krok = 0.3;
NUMA_Script
% Očekávaný výstup: poslední řádek tabulky „1   0.05“ a řádek „Funkce mění znaménko
%                   v intervalu <0.9, 1>.“
