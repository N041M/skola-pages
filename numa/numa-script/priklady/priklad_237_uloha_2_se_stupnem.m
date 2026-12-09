% PŘÍKLAD 237: uloha = 2 vedle řádku stupen
% Úloha je určená ručně jako interpolace, takže stupen skript nepoužije. Má to ohlásit
% řádkem POZOR.
clear;
x_uzly = [0, 1, 2, 3];
y_uzly = [1, 3, 2, 5];
stupen = 1;
uloha = 2;
NUMA_Script
% Očekávaný výstup: první řádek „POZOR: S uloha = 2 skript nepoužije stupen ani baze.
%                   Smažte řádek uloha.“ a polynom
%                   p(x) = 1 + 5.833333x − 5x² + 1.166667x³.
