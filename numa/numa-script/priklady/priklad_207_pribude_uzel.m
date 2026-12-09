% PŘÍKLAD 207: k tabulce přibude uzel
% Zadání říká, že k tabulce později přibude další uzel. Skript má zvolit Newtonův tvar a
% zdůvodnit to.
clear;
x_uzly = [0, 1, 2];
y_uzly = [1, 3, 7];
x_cil = 1.5;
pribude_uzel = true;
NUMA_Script
% Očekávaný výstup: metoda Newtonův tvar s poměrnými diferencemi, důvod začíná slovy „Po
%                   přidání uzlu“, koeficienty a_0, ..., a_2: 1, 1, 1, p(1.5) = 4.75.
% Tabulku splňuje polynom x^2 + x + 1. Proto p(1.5) = 4.75.
