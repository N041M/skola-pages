% PŘÍKLAD 329: desetinná čárka v přesnosti
% Přesnost 0,5e-4 je zapsaná s desetinnou čárkou, takže MATLAB do tol uloží nulu. Výpočet
% má skončit chybou, která čárku připomene.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0,5e-4;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: MATLAB nejdřív vypíše „tol = 0“ a výpočet skončí chybou „Úloha 3:
%                   přesnost tol musí být kladná. Desetinná čísla pište s tečkou,
%                   například 0.5e-4.“
% Hlášení „Add a semicolon“, které k řádku s tol vypíše checkcode, patří k chybě, kterou
% příklad ukazuje.
