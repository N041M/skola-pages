% PŘÍKLAD 233: data polynomu x^3 - 3*x v pěti uzlech
% Interpolační polynom je x^3 - 3*x, má tedy stupeň 3, i když uzlů je 5. Mezi uzly -1.7
% a 1.7 kmitá od -2 do 2, takže 'auto' zvolí splajn.
clear;
x_uzly = [-1.8, -1.7, 1.7, 1.8, 1.85];
y_uzly = [-0.432, 0.187, -0.187, 0.432, 0.781625];
x_cil = 0;
NUMA_Script
% Očekávaný výstup: metoda přirozený kubický splajn a důvod, který začíná „Polynom
%                   stupně 3 mezi uzly kmitá: nabývá hodnot od −1.999999 do 1.999999“.
