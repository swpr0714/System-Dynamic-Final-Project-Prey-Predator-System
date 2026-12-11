function [t, X] = model_v_solve_ODE(time, x0, p, rainfall)

    options = odeset('RelTol',1e-8,'AbsTol',[1e-6 1e-6 1e-10 1e-10], ...
        'NonNegative',1:4,'MaxStep',1);
    [t,X] = ode45(@(t,x) model_v(t,x,p,rainfall), time', x0, options);

    if any(~isfinite(X),'all')
        warning('NaN or Infinite');
    end
    if any(X(:,1:3) < -1e-8,'all')
        warning('Negative number of creature');
    end
    if any(X(:,4) < -1e-8 | X(:,4) > 1+1e-8)
        warning('Moisture out of range [0, 1]');
    end
end