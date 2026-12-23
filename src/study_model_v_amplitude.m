function [Kfine,eqFine,starH,Klc,lower,upper] = study_model_v_amplitude(p,Kvalues,KH,endTime)
% 圖 2：06_bifurcation_diagram.png
% 用末段最大值與最小值畫出極限環上下分支。

nK = length(Kvalues);
maxVals   = zeros(nK,3);
minVals   = zeros(nK,3);
isStable  = false(nK,1);

for i = 1:nK
    pCase = p;
    pCase.K = Kvalues(i);
    star = study_model_v_equilibrium(pCase);
    
    lambda = eig(model_v_Jacobian(star,pCase));
    if max(real(lambda)) < 0
        % 穩定平衡分支：振幅為 0，極值皆收斂於平衡點
        isStable(i) = true;
        maxVals(i,:)   = star(1:3)';
        minVals(i,:)   = star(1:3)';
    else
        % 不穩定平衡分支：進行長時間積分捕捉穩定極限環
        isStable(i) = false;
        x0 = star.*[1.15; 0.90; 1.10; 1];
        opts = odeset('RelTol',1e-9,'AbsTol',[1e-7 1e-7 1e-10 1e-11], ...
            'Jacobian',@(t,x) model_v_Jacobian(x,pCase));
        sol = ode15s(@(t,x) model_v(t,x,pCase,@(t) p.R0),[0 endTime],x0,opts);

        % 比較兩個相鄰末段時間窗（各 15,000 天），確保誤差 < 0.1%
        Xprevious = deval(sol,linspace(endTime-30000,endTime-15000,6001));
        Xlast = deval(sol,linspace(endTime-15000,endTime,6001));
        for state = 1:3
            previous = (max(Xprevious(state,:))-min(Xprevious(state,:)))/2;
            current  = (max(Xlast(state,:))-min(Xlast(state,:)))/2;
            assert(abs(current-previous)/current < 0.001, ...
                'Amplitude at K=%.0f has not settled. Increase endTime.',pCase.K)
            
            maxVals(i,state)   = max(Xlast(state,:));
            minVals(i,state)   = min(Xlast(state,:));
        end
    end
end

% 計算連續平衡點曲線，讓 K_H 左右兩側的平衡點線條平滑連接
Kfine = linspace(min(Kvalues), max(Kvalues), 200);
eqFine = zeros(length(Kfine), 3);
for j = 1:length(Kfine)
    pTmp = p; pTmp.K = Kfine(j);
    sTmp = study_model_v_equilibrium(pTmp);
    eqFine(j,:) = sTmp(1:3)';
end
pHopf = p;
pHopf.K = KH;
starH = study_model_v_equilibrium(pHopf);

Klc = [KH, Kvalues(~isStable)];
lower = [starH(1:3).'; minVals(~isStable,:)];
upper = [starH(1:3).'; maxVals(~isStable,:)];
end
