% PŘÍKLAD 222: Lagrangeův tvar s uzly v letopočtech
% Osm uzlů 2000 až 2007 a hodnoty na přímce y = 3*x - 5000. Polynom po roznásobení má
% vyjít -5000 + 3*x. Součet roznásobených bázových polynomů dával u takových uzlů
% koeficienty zkažené zaokrouhlením.
clear;
x_uzly = 2000:2007;
y_uzly = 3*x_uzly - 5000;
x_cil = 2003.5;
metoda = 'lagrange';
NUMA_Script
% Očekávaný výstup: řádky „p(2003.5) = 1010.5“ a „p(x) = −5000 + 3x“.
