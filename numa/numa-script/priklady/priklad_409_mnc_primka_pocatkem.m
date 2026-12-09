% PŘÍKLAD 409: přímka y = a_1*x procházející počátkem
% Model má jedinou funkci f_1(x) = x, takže normální rovnice je jedna rovnice o jedné
% neznámé a Gaussova eliminace nemá žádný sloupec k vynulování.
clear;
x_uzly = [0, 1, 2, 3];
y_uzly = [1, 3, 2, 5];
baze = {@(x) x};
NUMA_Script
% Očekávaný výstup: y(x) = 1.571429x, reziduum ||r|| = 2.104417 a v postupu řádky
%                   „Soustava je jediná rovnice, takže přímý chod nic nemění.“ a
%                   „a_1 = 22/14 = 1.571429“.
