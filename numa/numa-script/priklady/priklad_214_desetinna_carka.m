% PŘÍKLAD 214: desetinná čárka v uzlech
% Uzly 0,5 a 1,5 jsou zapsané s desetinnou čárkou, takže MATLAB přečte šest uzlů místo
% čtyř. Výpočet má skončit chybou, která oba počty vypíše a čárku připomene.
clear;
x_uzly = [0,5 1 1,5 2];
y_uzly = [1 2 0 3];
x_cil = 1.2;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „Úloha 2: uzlů je 6 a funkčních hodnot 4. Počty
%                   se musí rovnat. Desetinná čísla pište s tečkou.“
