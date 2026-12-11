function balance = model_v_plot_earthworm_balance(t, X, p)
    % 遷移不改變蚯蚓總數：dN/dt = 地下淨生長 G - 地表捕食 P。
    growth = p.alpha*X(:,2).*(1-(X(:,1)+X(:,2))/p.K);
    predation = p.b*X(:,1).*X(:,3)./(1+p.h*X(:,1));
    balance = [growth predation growth-predation];
    figBalance = figure('Color','w','Position',[100 80 1000 700],'Visible','off');
    tl = tiledlayout(figBalance,2,1,'TileSpacing','compact');
    ax = nexttile(tl);
    plot(ax,t,growth,'LineWidth',1.4); hold(ax,'on');
    plot(ax,t,predation,'r--','LineWidth',1.4);
    ylabel(ax,'Flow (worms/day)'); xlabel(ax,'Time (day)'); grid(ax,'on');
    legend(ax,{'Underground net growth G','Surface predation P'},'Location','best');
    ax = nexttile(tl);
    plot(ax,t,balance(:,3),'k','LineWidth',1.4); hold(ax,'on');
    yline(ax,0,':'); grid(ax,'on');
    ylabel(ax,'Net growth dN/dt (worms/day)'); xlabel(ax,'Time (day)');
    title(tl,'Model V: total earthworm population balance', Interpreter="latex");
    projectRoot = fileparts(fileparts(mfilename('fullpath')));
    imageDir = fullfile(projectRoot,'image');
    if ~isfolder(imageDir), mkdir(imageDir); end
    exportgraphics(figBalance,fullfile(imageDir,'5_2_Model_V_Earthworm_Balance.png'),'Resolution',180);
end
