% PŘÍKLAD 212: kubický splajn v bodě mimo uzly a uzly v jiném pořadí
% Uzly nejsou seřazené a bod x = 5 leží za posledním uzlem. Skript má uzly seřadit, říct
% to v postupu a hodnotu spočítat z krajního úseku.
clear;
x_uzly = [2, 0, 1, 4];
y_uzly = [0, 1, 2, 3];
x_cil = 5;
metoda = 'splajn';
NUMA_Script
% Očekávaný výstup: s(5) = 5.608696, řádek POZOR o extrapolaci a v postupu řádky „Uzly
%                   seřazené vzestupně jsou x_0, ..., x_3 = 0, 1, 2, 4.“ a „Bod leží mimo
%                   uzly, proto se dosadí do krajního úseku s_2.“
