% PŘÍKLAD 356: přirozený logaritmus zapsaný jako ln
% MATLAB zná přirozený logaritmus jen jako log. Výpočet má skončit chybou, která to
% řekne česky.
clear;
f = @(x) ln(x) - 1;
a = 2;
b = 3;
NUMA_Script
% Očekávaný výstup: výpočet skončí chybou „NUMA_Script: funkci f nejde vyhodnotit:
%                   Undefined function 'ln' for input arguments of type 'double'.“ a na
%                   dalším řádku „Přirozený logaritmus pište log(x), tangens tan(x), e^x jako
%                   exp(x).“
