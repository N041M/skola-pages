% PŘÍKLAD 406: překlep Stupen
% Proměnná Stupen s velkým S není stupen, takže skript řeší interpolaci. Má to ohlásit
% řádkem POZOR.
clear;
x_uzly = [0, 1, 2, 3];
y_uzly = [1, 3, 2, 5];
Stupen = 1;
NUMA_Script
% Očekávaný výstup: první řádek „POZOR: Proměnnou Stupen skript nepoužil. Nemá se jmenovat
%                   stupen?“ a pod ním interpolace Newtonovým tvarem.
