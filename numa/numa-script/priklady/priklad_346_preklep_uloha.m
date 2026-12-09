% PŘÍKLAD 346: překlep ve jméně proměnné uloha
% Místo uloha = 3 je v souboru Uloha = 3. Skript to má ohlásit řádkem POZOR.
clear;
Uloha = 3;
f = @(x) x - cos(x);
a = 0;
b = 1;
metoda = 'puleni';
NUMA_Script
% Očekávaný výstup: řádky „POZOR: Proměnnou Uloha skript nepoužil. Nemá se jmenovat
%                   uloha?“ a „kořen x = 0.7390852 ± 1e-06“.
