% PŘÍKLAD 206: polynom kmitá a skript volí splajn
% Funkce 1/(1 + 25*x^2) je dána v 9 rovnoměrně rozložených uzlech na <-1, 1>. Polynom
% stupně 8 mezi uzly kmitá (Rungeho jev), takže skript má sám zvolit kubický splajn.
clear;
x_uzly = -1:0.25:1;
y_uzly = 1./(1 + 25*x_uzly.^2);
x_cil = 0.9;
NUMA_Script
% Očekávaný výstup: metoda přirozený kubický splajn, polynom stupně 8 nabývá hodnot od
%                   −1.000048 do 1, s(0.9) = 0.0455.
% Funkce má v bodě 0.9 hodnotu 1/21.25 = 0.047059.
