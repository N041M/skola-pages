% PŘÍKLAD 109: z dlouhé tabulky jen první a poslední řádky
% Lichoběžníková metoda pro integrál funkce e^x od 0 do 1 s n = 20 podintervaly. Tabulka
% bodů má 21 řádků. S radku = 4 má skript vypsat jen první dva a poslední dva.
clear;
f = @(x) exp(x);
a = 0;
b = 1;
n = 20;
metoda = 'lichobeznik';
d2f = @(x) exp(x);
radku = 4;
NUMA_Script
% Očekávaný výstup: I ~ 1.71864, |chyba| <= 0.000567 a v tabulce bodů řádky 0, 1, 19 a 20
%                   s řádkem „... (počet vynechaných řádků 17)“ mezi nimi.
