% PŘÍKLAD 224: proměnná jiné úlohy u interpolace
% V souboru je konstanta g, která u rovnice znamená funkci g(x). Interpolace ji nepoužívá
% a skript ji nemá kontrolovat.
clear;
g = 9.81;
x_uzly = [0 1 2 4];
y_uzly = [1 2 0 3];
x_cil = 1.5;
NUMA_Script
% Očekávaný výstup: řádek „p(1.5) = 1.125“ a žádná chyba.
