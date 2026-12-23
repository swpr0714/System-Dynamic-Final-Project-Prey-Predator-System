function C=make_seasonal_climate(rain,days,p)
C.rain=rain; C.edges=[0 cumsum(days)]; C.tau=p.tau_m;
C.eq=p.m0+p.tau_m*p.k_R*rain;
a=exp(-days/p.tau_m); v=0;
for i=1:12, v=a(i)*v+(1-a(i))*C.eq(i); end
C.starts=zeros(1,12); C.starts(1)=v/(1-prod(a));
for i=2:12, C.starts(i)=a(i-1)*C.starts(i-1)+(1-a(i-1))*C.eq(i-1); end
end
