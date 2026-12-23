function plot_annual_poincare(data,folder)
% 圖 6：每年 1 月 1 日的族群取樣。
annual = data.annual;
fig = figure('Color','w');
plot(annual(1,:),annual(3,:),'o')
xlabel('Surface worms at Jan 1')
ylabel('Birds at Jan 1')
title(sprintf('Kaohsiung K=%d, annual Poincare samples',data.K))
grid on
exportgraphics(fig,fullfile(folder,'Kaohsiung_K36000_strobe.png'),'Resolution',160)
end
