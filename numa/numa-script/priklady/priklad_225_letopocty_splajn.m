% PŘÍKLAD 225: kubický splajn s uzly v letopočtech
% Soustava pro koeficienty splajnu je u takových uzlů téměř singulární. Skript to má
% ohlásit svým řádkem POZOR a nemá vypsat varování MATLABu.
clear;
x_uzly = [2000 2010 2020 2030 2040];
y_uzly = [5.2 5.9 6.1 6.8 7.4];
x_cil = 2025;
metoda = 'splajn';
NUMA_Script
% Očekávaný výstup: řádek „s(2025) = 6.407143“, řádek, který začíná „POZOR: Soustava pro
%                   koeficienty splajnu je téměř singulární“, a žádné varování MATLABu se
%                   slovem Warning.
