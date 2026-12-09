% PŘÍKLAD 236: Newtonův tvar s výpisem na 2 desetinná místa
% Koeficienty polynomu stupně 7 zaokrouhlené na 2 místa dávají v bodě 3 jinou hodnotu
% než -5. Skript to má ohlásit řádkem POZOR.
clear;
x_uzly = [0, 2, 3, 4, 5, 7, 9, 10];
y_uzly = [9, 1, -5, -4, -5, 7, 7, -4];
x_cil = 3;
metoda = 'newton';
mist = 2;
NUMA_Script
% Očekávaný výstup: p(3) = −5 a řádek „POZOR: Vypsané koeficienty dávají v bodě x = 3
%                   hodnotu -9.2 místo -5. Na papír opište vypsanou hodnotu.“
