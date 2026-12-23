function m=seasonal_moisture(t,C)
d=mod(t,365); index=discretize(d,C.edges);
m=C.eq(index)+(C.starts(index)-C.eq(index)).*exp(-(d-C.edges(index))/C.tau);
end
