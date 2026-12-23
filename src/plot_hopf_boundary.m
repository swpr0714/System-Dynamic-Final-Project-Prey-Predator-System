function plot_hopf_boundary(p,hValues,KHvalues,Kexist,folder)
% 灰色虛線是正共存門檻，黑線是本次找到的 Hopf 候選邊界。
figure('Color','w')
plot(KHvalues,1e4*hValues,'ko-','LineWidth',1.5,'MarkerSize',3)
hold on
plot(Kexist,1e4*hValues,'--','Color',[0.6 0.6 0.6],'LineWidth',1.2)
plot(p.K,1e4*p.h,'bo','MarkerFaceColor','b')
set(gca,'XScale','log')
xlabel('Carrying capacity K (log scale)')
ylabel('$10^4$ h')
title('Fixed team parameters, constant rainfall')
legend('Hopf candidates','Positive coexistence boundary','Team baseline', ...
    'Location','best')
grid on
study_model_v_save_figure(folder,'01_K_h_boundary')
end
