function cases = simulate_kaohsiung(p)
% 中央氣象署 1991–2020 高雄月降水量氣候平均（mm）。
days = [31 28 31 30 31 30 31 31 30 31 30 31];
monthly = [19.1 17.7 32.3 68.4 202.2 416.2 377.2 512.4 224.5 53.4 25.6 19.2];
climate = make_seasonal_climate(monthly./days,days,p);
nYears = 1000;
tLast = (nYears-20)*365:nYears*365;
years = (tLast-tLast(1))/365;
annualTimes = ((nYears-100):nYears)*365;
Kvalues = [30000 36000];
cases = cell(1,numel(Kvalues));

for k = 1:numel(Kvalues)
    q = p;
    q.K = Kvalues(k);
    q.R0 = sum(monthly)/365;
    star = study_model_v_equilibrium(q);
    scales = star(1:3);
    initial = scales.*[1.15;0.9;1.1];
    opts = odeset('RelTol',1e-8,'AbsTol',[1e-6 1e-6 1e-10], ...
        'MaxStep',3,'Jacobian',@(t,z) seasonal_jacobian(t,z,q,climate));
    sol = ode15s(@(t,z) seasonal_rhs(t,z,q,climate),[0 nYears*365],initial,opts);
    X = deval(sol,tLast);
    annual = deval(sol,annualTimes);
    mismatch = max(abs(diff(annual,1,2)./scales),[],'all');

    cases{k} = struct('K',q.K,'years',years,'X',X, ...
        'annual',annual,'mismatch',mismatch);
end
end
