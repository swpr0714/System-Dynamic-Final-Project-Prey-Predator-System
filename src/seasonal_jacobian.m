function J=seasonal_jacobian(t,z,q,C)
m=seasonal_moisture(t,C); full=model_v_Jacobian([z;m],q); J=full(1:3,1:3);
end
