syms t s
alpha = 10;
beta = 7;
gama = 9;
%Sinal de x(t)
x = gama * exp(-alpha*t) * cos (beta*t);
%Transformada de Laplace
x = laplace (x, t, s);
%Numerador e denominador
[num, den] = numden(x);
%Encontrar zeros
zeros = solve (num, s);
%Encontrar polos
polos = solve(den, s);
%plotar no plano complexo
pzmap(tf(sym2poly(num), sym2poly(den)))
grid on
title('polos e zeros no plano')