function [earlyTime,lateTime,early,late,stars] = ...
    study_model_v_trajectories(p,Kvalues,endTime)
% 模型與 Jacobian 都呼叫組員的函式。
earlyTime = linspace(0,15000,3001);
lateTime = linspace(endTime-15000,endTime,6001);
factors = [1.01 1.15;1 0.90;1 1.10;1 1];
early = cell(length(Kvalues),2);
late = cell(length(Kvalues),2);
stars = zeros(4,length(Kvalues));

for i = 1:length(Kvalues)
    pCase = p;
    pCase.K = Kvalues(i);
    star = study_model_v_equilibrium(pCase);
    stars(:,i) = star;
    lambda = eig(model_v_Jacobian(star,pCase));
    stable = max(real(lambda))<0;
    section = zeros(4,2);
    period = nan(1,2);

    for run = 1:2
        x0 = star.*factors(:,run);
        opts = odeset('RelTol',1e-9,'AbsTol',[1e-7 1e-7 1e-10 1e-11], ...
            'Jacobian',@(t,x) model_v_Jacobian(x,pCase), ...
            'Events',@(t,x) crossing(x,star(1)));
        sol = ode15s(@(t,x) model_v(t,x,pCase,@(t) p.R0), ...
            [0 endTime],x0,opts);
        early{i,run} = deval(sol,earlyTime);
        late{i,run} = deval(sol,lateTime);

        X = late{i,run};
        error = max(abs((X(:,end)-star)./star));
        repeatError = NaN;
        periodStd = NaN;
        if stable
            assert(error<1e-4,'Stable case needs more integration time.')
        else
            assert(length(sol.xe)>6,'Too few returns.')
            periods = diff(sol.xe(end-5:end));
            period(run) = mean(periods);
            periodStd = std(periods);
            section(:,run) = sol.ye(:,end);
            repeatError = max(abs((sol.ye(:,end)-sol.ye(:,end-1))./star));
            assert(periodStd<0.1 && repeatError<1e-5,'Period has not settled.')
        end

        fprintf('K %.0f, start %d, stable equilibrium %d\n',pCase.K,run,stable)
    end
    if ~stable
        assert(max(abs((section(:,1)-section(:,2))./star))<1e-4)
        assert(abs(period(1)-period(2))<0.1)
    end
end


end
