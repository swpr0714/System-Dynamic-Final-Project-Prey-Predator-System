function plot_seasonal_response(cases,folder)
% 圖 5：高雄季節降雨下的族群時間響應。
fig = figure('Color','w','Position',[60 60 1200 400]);
tiles = tiledlayout(fig,1,2);

for k = 1:numel(cases)
    data = cases{k};
    ax = nexttile(tiles);
    plot(ax,data.years,data.X(1,:),'LineWidth',1)
    xlabel(ax,'Years in final 20-year window')
    ylabel(ax,'Surface worms')
    title(ax,sprintf('Kaohsiung K=%d',data.K))
    grid(ax,'on')

end
exportgraphics(fig,fullfile(folder,'Kaohsiung_population_comparison.png'),'Resolution',160)
end
