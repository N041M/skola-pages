% PŘÍKLAD 340: hledání intervalu s výpisem na 1 desetinné místo
% Krok tabulky je 0.25 a výpis má 1 desetinné místo, takže tabulka píše bod 1.25 jako 1.3.
% Skript to má ohlásit řádkem POZOR, protože interval z tabulky se opisuje do a a b.
clear;
f = @(x) x^3 - x - 1;
hledat_interval = true;
hledat_krok = 0.25;
mist = 1;
NUMA_Script
% Očekávaný výstup: řádky „POZOR: Výpis s mist = 1 zaokrouhluje i čísla ze zadání,
%                   například -2.75 na -2.8. Nastavte větší mist.“ a „Funkce mění znaménko
%                   v intervalu <1.3, 1.5>.“
