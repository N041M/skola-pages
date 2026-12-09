% PŘÍKLAD 322: funkce nemá na celém intervalu reálné hodnoty
% Funkce sqrt(x^2 - 0.25) + x - 0.5 má pro x mezi -0.5 a 0.5 komplexní hodnoty. V krajních
% bodech intervalu <-1, 1> je reálná a má opačná znaménka. Skript má ohlásit, že Bolzanova
% věta tu neplatí.
clear;
f = @(x) sqrt(x^2 - 0.25) + x - 0.5;
a = -1;
b = 1;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: poslední aproximace x = 0 a řádek „POZOR: Funkce f nemá na <-1, 1>
%                   všude reálné konečné hodnoty. Není tam spojitá, takže Bolzanova věta
%                   neplatí. Zvolte jiný interval.“
% Metoda půlení intervalu skončí v x_0 = 0, protože f(0) = −0.5 + 0.5i není reálné číslo.
% Bod x = 0.5 kořenem je, protože f(0.5) = 0.
