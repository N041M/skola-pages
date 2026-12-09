% PŘÍKLAD 117: maximum derivace je přesné desetinné číslo
% Integrál z 0.035*x^2 lichoběžníkovou metodou s výpisem na 2 desetinná místa. Druhá
% derivace je 0.07. Zaokrouhlení nahoru ji nemá zvětšit na 0.08.
clear;
f = @(x) 0.035*x^2;
a = 0;
b = 1;
n = 4;
metoda = 'lichobeznik';
d2f = @(x) 0.07 + 0*x;
mist = 2;
NUMA_Script
% Očekávaný výstup: řádek VÝSLEDKŮ začíná „M2 = 0.07 v bodě“.
