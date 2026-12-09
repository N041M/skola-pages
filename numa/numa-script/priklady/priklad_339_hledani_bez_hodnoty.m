% PŘÍKLAD 339: hledání intervalu u funkce, která nemá všude hodnotu
% Funkce 1/(x - 1) nemá v bodě 1 konečnou hodnotu a kolem něj mění znaménko. Kořen
% tam není. Skript má říct, co znamená prázdné pole v tabulce.
clear;
f = @(x) 1/(x - 1);
hledat_interval = true;
NUMA_Script
% Očekávaný výstup: tabulka s prázdným polem u x = 1 a řádky „V řádku s prázdným polem
%                   nemá f reálnou konečnou hodnotu. Změna znaménka přes takový bod se
%                   nepočítá.“ a „Mezi sousedními hodnotami v tabulce se znaménko nemění.
%                   Zmenšete hledat_krok nebo změňte hledat_od a hledat_do.“
