% PŘÍKLAD 223: hodnoty na přímce a uzly v letopočtech
% Osm uzlů 2000 až 2007 a hodnoty 3.1*x - 5000.7 Newtonovým tvarem. Poměrné diference
% od řádu 2 jsou jen zaokrouhlovací šum. Polynom po roznásobení má vyjít -5000.7 + 3.1*x.
clear;
x_uzly = 2000:2007;
y_uzly = 3.1*x_uzly - 5000.7;
x_cil = 2003.5;
metoda = 'newton';
NUMA_Script
% Očekávaný výstup: řádky „p(2003.5) = 1210.15“ a „p(x) = −5000.7 + 3.1x“.
