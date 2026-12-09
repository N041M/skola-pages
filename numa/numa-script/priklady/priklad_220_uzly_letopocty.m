% PŘÍKLAD 220: uzly jsou letopočty
% Pět hodnot v letech 1990 až 2010 Newtonovým tvarem. Koeficient u x^4 je 0.003333,
% zatímco absolutní člen je řádu 10^10. Skript ho nemá nahradit nulou.
clear;
x_uzly = [1990 1995 2000 2005 2010];
y_uzly = [100 120 150 180 250];
x_cil = 2003;
metoda = 'newton';
NUMA_Script
% Očekávaný výstup: řádek „p(2003) = 166.56“ a polynom po roznásobení, který končí členem
%                   „+ 0.003333x^4“.
