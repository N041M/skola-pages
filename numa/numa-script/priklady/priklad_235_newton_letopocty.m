% PŘÍKLAD 235: Newtonův tvar pro uzly v letopočtech
% Koeficienty polynomu po roznásobení zaokrouhlené na 6 desetinných míst dávají v bodě
% 2001.6 úplně jinou hodnotu než Newtonův tvar. Skript to má ohlásit řádkem POZOR.
clear;
x_uzly = [2000, 2001, 2002, 2003];
y_uzly = [1, 3, 2, 5];
x_cil = 2001.6;
metoda = 'newton';
NUMA_Script
% Očekávaný výstup: p(2001.6) = 2.312 a řádek, který začíná „POZOR: Vypsané koeficienty
%                   dávají v bodě x = 2001.6 hodnotu 2675.38312 místo 2.312“ a radí
%                   posunout uzly i x_cil tak, aby první uzel byl 0.
