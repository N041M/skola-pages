% PŘÍKLAD 352: pól místo kořene a Bolzanova věta
% Funkce tg(x) má na intervalu <1, 2> v krajních bodech opačná znaménka. V bodě x = pi/2
% není spojitá, takže Bolzanovu větu nelze použít. Metoda půlení intervalu s přesností
% 1e-4 skončí u bodu pi/2, který není kořen.
clear;
f = @(x) tan(x);
a = 1;
b = 2;
tol = 1e-4;
metoda = 'puleni';
graf = false;
NUMA_Script
% Očekávaný výstup: poslední aproximace x = 1.57074, počet kroků: 14 a řádek POZOR
%                   „V bodě 1.57074 je |f(x)| = 17673.870749, víc než v obou krajních bodech
%                   intervalu.“ Krok 1 v bloku POSTUP končí větou „Funkce f tam nejspíš není
%                   spojitá, takže Bolzanovu větu nelze použít.“ Krok 5 končí větou „Funkce f
%                   tam nejspíš není spojitá a bod není kořen.“
