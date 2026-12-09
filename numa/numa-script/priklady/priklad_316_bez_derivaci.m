% PŘÍKLAD 316: zadaná je jen funkce, interval a přesnost
% Rovnice z příkladu 301 zadaná jen funkcí f, intervalem a přesností. Bez derivací a bez
% Symbolic Math Toolboxu má skript zvolit metodu půlení intervalu.
clear;
f = @(x) x - cos(x);
a = 0;
b = 1;
tol = 0.5e-4;
pouzit_syms = false;
NUMA_Script
% Očekávaný výstup: metoda půlení intervalu, kořen x = 0.739105 ± 5e-05, počet kroků:
%                   15. Výpis nemá žádný řádek POZOR.
% Kořen je 0.739085.
