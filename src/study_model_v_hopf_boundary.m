function [hValues,KHvalues,Kexist] = study_model_v_hopf_boundary(p)
% 對每個 h 先找出特徵值實部變號的 K 區間，再用二分法縮小區間。
% 搜尋上限 K = 10000000。沒有找到交點的 h 留下 NaN。
hValues = unique([0:0.00002:0.00078,0.00079,p.h]);
KHvalues = nan(size(hValues));
frequency = nan(size(hValues));

mStar = p.m0+p.tau_m*p.k_R*p.R0;
A = p.alpha0+p.K_alpha*mStar;
B = p.beta/(1+p.k_beta*mStar);

for i = 1:length(hValues)
    pCase = p;
    pCase.h = hValues(i);

    % 從正共存範圍內開始往較大的 K 搜尋。
    Kexist = p.c*(A+B)/(A*(p.d-p.c*pCase.h));
    Ktest = logspace(log10(1.001*Kexist),7,240);
    found = false;

    for j = 1:length(Ktest)
        pCase.K = Ktest(j);
        star = study_model_v_equilibrium(pCase);
        J = model_v_Jacobian(star,pCase);
        sigma = max(real(eig(J)));

        if j>1 && previousSigma<0 && sigma>0
            Kleft = Ktest(j-1);
            Kright = Ktest(j);
            found = true;
            break
        end
        previousSigma = sigma;
    end

    if found
        % 和手算二分搜尋一樣，每次測試正中間。
        for j = 1:35
            Kmid = (Kleft+Kright)/2;
            pCase.K = Kmid;
            star = study_model_v_equilibrium(pCase);
            J = model_v_Jacobian(star,pCase);
            sigma = max(real(eig(J)));
            if sigma<0
                Kleft = Kmid;
            else
                Kright = Kmid;
            end
        end
        KHvalues(i) = (Kleft+Kright)/2;
        pCase.K = KHvalues(i);
        star = study_model_v_equilibrium(pCase);
        J = model_v_Jacobian(star,pCase);
        lambda = eig(J);
        frequency(i) = max(imag(lambda));

        % 在交點兩側測試，確認確實穿越。
        pCase.K = 0.999*KHvalues(i);
        starLeft = study_model_v_equilibrium(pCase);
        Jleft = model_v_Jacobian(starLeft,pCase);
        sigmaLeft = max(real(eig(Jleft)));
        pCase.K = 1.001*KHvalues(i);
        starRight = study_model_v_equilibrium(pCase);
        Jright = model_v_Jacobian(starRight,pCase);
        sigmaRight = max(real(eig(Jright)));
        assert(frequency(i)>0 && sigmaLeft<0 && sigmaRight>0)
    end
end

Kexist = p.c*(A+B)./(A*(p.d-p.c*hValues));
end
