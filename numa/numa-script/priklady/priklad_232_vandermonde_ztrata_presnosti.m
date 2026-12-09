% PŘÍKLAD 232: Vandermondova matice se sedmi uzly od 5 do 5.6
% Číslo podmíněnosti je asi 9.4e13, takže řešení soustavy ztrácí přesnost na šestém
% desetinném místě. Skript to má ohlásit řádkem POZOR.
clear;
x_uzly = [5, 5.1, 5.2, 5.3, 5.4, 5.5, 5.6];
y_uzly = [-1.24, 9.15, 6.27, -9.58, 2.48, 0.03, 6.3];
x_cil = 5.351;
metoda = 'vandermonde';
NUMA_Script
% Očekávaný výstup: p(5.351) = −5.780255 a řádek, který začíná „POZOR: Vandermondova
%                   matice je téměř singulární, cond(V) = 9.366e+13“. KONTROLA dává
%                   p(5.351) = -5.780227.
