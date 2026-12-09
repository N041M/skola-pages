% PŘÍKLAD 341: dvojnásobný kořen
% Rovnice (x - 1)^2*(x - 3) = 0 Newtonovou metodou z počáteční aproximace 0.5. Výpočet
% konverguje ke kořeni x = 1, ve kterém funkce nemění znaménko. Skript nemá hlásit, že
% výsledek leží od kořene dál, než je přesnost.
clear;
f = @(x) (x - 1)^2*(x - 3);
df = @(x) 2*(x - 1)*(x - 3) + (x - 1)^2;
d2f = @(x) 2*(x - 3) + 4*(x - 1);
a = 0;
b = 4;
tol = 1e-4;
metoda = 'newton';
x0 = 0.5;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: kořen x = 0.999925 ± 0.0001, počet kroků 13 a jediný řádek POZOR,
%                   „POZOR: Fourierovy podmínky na <0, 4> neplatí, takže konvergence
%                   Newtonovy metody není zaručená. Zmenšete interval nebo zvolte jinou
%                   metodu.“
