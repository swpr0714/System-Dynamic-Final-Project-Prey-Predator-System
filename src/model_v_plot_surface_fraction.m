function fraction = model_v_plot_surface_fraction(t, X, p, xStar)
    % 將族群總量與地表占比分開，避免將空間分布變化等同族群增減。
    total = X(:,1)+X(:,2);
    fraction = nan(size(total)); valid = total > 0;
    fraction(valid) = X(valid,1)./total(valid);
    if any(~valid), warning('蚯蚓總數為零時，地表占比沒有定義。'); end
    fractionStar = xStar(1)/(xStar(1)+xStar(2));
    figFraction = figure('Color','w','Position',[100 100 1200 500],'Visible','off');
    tl = tiledlayout(figFraction,1,2,'TileSpacing','loose');
    ax = nexttile(tl);
    plot(ax,t,100*fraction,'LineWidth',1.4); hold(ax,'on');
    plot(ax,t,100*(1-fraction),'r--','LineWidth',1.4);
    yline(ax,100*fractionStar,':','Surface equilibrium share');
    ylim(ax,[0 100]); xlabel(ax,'Time (day)'); ylabel(ax,'Population share (percent)');
    legend(ax,{'Surface','Underground','Surface equilibrium share'},'Location','best'); grid(ax,'on');
    ax = nexttile(tl);
    plot(ax,t,total,'LineWidth',1.4); hold(ax,'on');
    yline(ax,xStar(1)+xStar(2),'--','Equilibrium');
    yline(ax,p.K,':','Carrying capacity K');
    ylim(ax,[0 1.08*max([total;p.K])]); % 保留上邊界，讓承載量標示完整顯示
    xlabel(ax,'Time (day)'); ylabel(ax,'Total earthworms N (worms)'); grid(ax,'on');
    title(tl,'Model V: surface fraction and total population', Interpreter="latex");
    projectRoot = fileparts(fileparts(mfilename('fullpath')));
    imageDir = fullfile(projectRoot,'image');
    if ~isfolder(imageDir), mkdir(imageDir); end
    exportgraphics(figFraction,fullfile(imageDir,'5_4_Model_V_Surface_Fraction.png'),'Resolution',180);
end
