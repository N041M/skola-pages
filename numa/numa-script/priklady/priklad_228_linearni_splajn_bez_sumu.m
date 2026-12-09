% PŘÍKLAD 228: lineární splajn, který prochází počátkem
% Body leží na přímce y = 3*x, takže absolutní člen každého úseku je nula. Skript ho má
% vynechat a nevypsat místo něj číslo kolem 1e-16.
clear;
x_uzly = [0.3 0.6 0.9];
y_uzly = [0.9 1.8 2.7];
x_cil = 0.45;
metoda = 'linearni';
NUMA_Script
% Očekávaný výstup: řádek „s_0(x) = 0.9 + (1.8 − 0.9)/(0.6 − 0.3) · (x − 0.3) = 3x na
%                   <0.3, 0.6>“.
