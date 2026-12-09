% PŘÍKLAD 238: postup Gaussovy eliminace u Vandermondovy matice
% Sestrojte interpolační polynom pro zadanou tabulku pomocí Vandermondovy matice s postupem
% Gaussovy eliminace a odhadněte hodnotu v bodě x = 1.5.
clear;
x_uzly = [-1, 0, 2, 3];
y_uzly = [3, 1, 2.5, 5];
x_cil = 1.5;
metoda = 'vandermonde';
NUMA_Script
% Očekávaný výstup: p(x) = 1 − 0.916667x + x² − 0.083333x³, koeficienty a_0, ...,
%                   a_3: 1, −0.916667, 1, −0.083333, p(1.5) = 1.59375, cond(V) = 38.39.
%                   Krok 3 v POSTUP obsahuje přímý chod Gaussovy eliminace matice [V | y]
%                   s částečnou pivotací a zpětnou substituci pro a_3 až a_0.
