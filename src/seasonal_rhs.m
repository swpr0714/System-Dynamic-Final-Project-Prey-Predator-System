function f=seasonal_rhs(t,z,q,C)
m=seasonal_moisture(t,C);
% Delegate all population terms to the teammate's unchanged model_v.
full=model_v(t,[z;m],q,@(t) 0); f=full(1:3);
end
