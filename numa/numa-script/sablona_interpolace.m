% ŠABLONA: INTERPOLACE
% Přepište hodnoty daty ze zadání a soubor spusťte tlačítkem Run.
% Řádek, který začíná znakem %, je nepovinný. Když ho potřebujete, smažte znak % na jeho
% začátku a hodnotu přepište.
% POZOR: Soubor musí ležet ve stejné složce jako NUMA_Script.m.
clear;
x_uzly = [1, 2, 2.5, 4];           % uzly x_0, x_1, ..., x_n
% Místo y_uzly můžete zadat funkci, například f = @(x) exp(x). Skript pak hodnoty
% v uzlech spočítá sám.
y_uzly = [2, 1.5, 0.8, 2.8];       % funkční hodnoty v uzlech
% Když zadání hodnotu v bodě nechce, řádek x_cil smažte. Skript vypíše jen polynom.
x_cil = 3;                         % bod, ve kterém zadání chce hodnotu
% Metoda je 'auto', 'vandermonde', 'lagrange', 'newton', 'splajn' nebo 'linearni'.
% S 'auto' skript metodu vybere sám a ve výsledcích vypíše důvod.
metoda = 'auto';
% pribude_uzel = true;             % když zadání k tabulce později přidá další uzel
% mist = 6;                        % počet desetinných míst ve výpisu
% graf = false;                    % bez grafu
NUMA_Script
% Očekávaný výstup: metoda Newtonův tvar s poměrnými diferencemi, p(3) = 0.455556,
%                   koeficienty -1.977778, 7.527778, -4.205556, 0.655556.
