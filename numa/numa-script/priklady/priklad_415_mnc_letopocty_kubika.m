% PŘÍKLAD 415: kubický polynom pro data v letopočtech
% Šest různých let stačí na polynom stupně 3. Sloupce matice A s mocninami letopočtů jsou
% skoro rovnoběžné, ale lineárně závislé nejsou, takže skript nemá skončit chybou.
clear;
x_uzly = 2000:2005;
y_uzly = [369.71, 371.32, 373.45, 375.98, 377.70, 379.98];
stupen = 3;
NUMA_Script
% Očekávaný výstup: žádná chyba o lineární závislosti a řádek, který začíná „POZOR:
%                   Normální rovnice je špatně podmíněná, cond(A'*A) = 5.781e+28“ a uvádí
%                   přesnější koeficienty a_1 = 255146367.3698, a_2 = -382184.533241.
