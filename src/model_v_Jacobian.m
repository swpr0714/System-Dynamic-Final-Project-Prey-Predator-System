function J = model_v_Jacobian(x,p)
% 固定外部降雨下，依 [xs,xu,y,m] 順序計算解析 Jacobian。
xs = x(1); xu = x(2); y = x(3); m = x(4);
A = p.alpha0+p.K_alpha*m;
B = p.beta/(1+p.k_beta*m);
C = p.K_alpha*xu+p.beta*p.k_beta*xs/(1+p.k_beta*m)^2;
S = 1+p.h*xs;
J = [-B-p.b*y/S^2, A, -p.b*xs/S, C; ...
     B-p.alpha*xu/p.K, p.alpha*(1-(xs+2*xu)/p.K)-A, 0, -C; ...
     p.d*y/S^2, 0, p.d*xs/S-p.c, 0; ...
     0, 0, 0, -1/p.tau_m];
end
