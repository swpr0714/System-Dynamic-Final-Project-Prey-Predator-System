function dx = model_v(t,x,p,rainfall)
% 四條狀態方程：地表／地下遷移只改變位置，總數不因遷移而改變。
xs = x(1); xu = x(2); y = x(3); m = x(4);
growth = p.alpha*xu*(1-(xs+xu)/p.K); % 只有地下繁殖，總族群限制成長
up = (p.alpha0+p.K_alpha*m)*xu;     % 越濕越容易上移
down = p.beta*xs/(1+p.k_beta*m);    % 越濕越不容易下移
predation = p.b*xs*y/(1+p.h*xs);   % Holling Type II：地表捕食損失
dx = [up-down-predation; ...
      growth+down-up; ...
      p.d*xs*y/(1+p.h*xs)-p.c*y; ...
      p.k_R*rainfall(t)-(m-p.m0)/p.tau_m];
end