function xStar = study_model_v_equilibrium(p)
% 沿用組員的共存平衡公式。只回傳數值，方便在掃描迴圈中使用。
% 狀態順序為 [xs; xu; y; m]。
mStar = p.m0+p.tau_m*p.k_R*p.R0;
A = p.alpha0+p.K_alpha*mStar;
B = p.beta/(1+p.k_beta*mStar);

xsStar = p.c/(p.d-p.c*p.h);
Q = xsStar+p.K*(A/p.alpha-1);
xuStar = (-Q+sqrt(Q^2+4*B*p.K*xsStar/p.alpha))/2;
yStar = p.d/(p.b*p.c)*(A*xuStar-B*xsStar);

xStar = [xsStar;xuStar;yStar;mStar];
end
