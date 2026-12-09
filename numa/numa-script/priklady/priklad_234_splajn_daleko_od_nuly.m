% PŘÍKLAD 234: kubický splajn pro uzly daleko od nuly
% Koeficienty úseků v mocninách x jsou velká čísla, která se navzájem ruší. Zaokrouhlené
% na 6 desetinných míst už v bodě 101.6 nedávají vypsanou hodnotu splajnu. Skript to má
% ohlásit řádkem POZOR.
clear;
x_uzly = [100, 101, 102, 103];
y_uzly = [1, 3, 2, 5];
x_cil = 101.6;
metoda = 'splajn';
NUMA_Script
% Očekávaný výstup: s(101.6) = 2.272 a řádek, který začíná „POZOR: Vypsané koeficienty
%                   dávají v bodě x = 101.6 hodnotu 1.922443 místo 2.272“ a radí posunout
%                   uzly i x_cil tak, aby první uzel byl 0.
