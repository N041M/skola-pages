% PŘÍKLAD 219: výpis zaokrouhlí uzly ze zadání
% Uzly, jedna hodnota a bod x_cil mají 3 desetinná místa a výpis jen 2. Skript to má
% ohlásit řádkem POZOR.
clear;
x_uzly = [0.125 0.5 1];
y_uzly = [1.005 2 3];
x_cil = 0.875;
mist = 2;
NUMA_Script
% Očekávaný výstup: p(0.88) = 2.79 a řádek „POZOR: Výpis s mist = 2 zaokrouhluje i čísla
%                   ze zadání, například 0.125 na 0.13. Nastavte větší mist.“
