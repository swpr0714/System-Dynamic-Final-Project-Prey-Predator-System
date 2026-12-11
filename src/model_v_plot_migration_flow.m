function migration = model_v_plot_migration_flow(t, X, p)
    % 上移與下移皆為蚯蚓數/日；共存時淨上移仍可用來補足捕食損失。
    up = (p.alpha0+p.K_alpha*X(:,4)).*X(:,2);
    down = p.beta*X(:,1)./(1+p.k_beta*X(:,4));
    migration = [up down up-down];
    figMigration = figure('Color','w','Position',[100 80 1000 700],'Visible','off');
    tl = tiledlayout(figMigration,2,1,'TileSpacing','compact');
    ax = nexttile(tl);
    plot(ax,t,up,'LineWidth',1.4); hold(ax,'on');
    plot(ax,t,down,'r--','LineWidth',1.4);
    ylabel(ax,'Flow (worms/day)'); xlabel(ax,'Time (day)'); grid(ax,'on');
    legend(ax,{'Upward migration','Downward migration'},'Location','best');
    ax = nexttile(tl);
    plot(ax,t,migration(:,3),'k','LineWidth',1.4); hold(ax,'on');
    yline(ax,0,':'); grid(ax,'on');
    ylabel(ax,'Net upward flow (worms/day)'); xlabel(ax,'Time (day)');
    title(tl,'Model V: upward and downward earthworm migration', Interpreter="latex");
    projectRoot = fileparts(fileparts(mfilename('fullpath')));
    imageDir = fullfile(projectRoot,'image');
    if ~isfolder(imageDir), mkdir(imageDir); end
    exportgraphics(figMigration,fullfile(imageDir,'5_3_Model_V_Migration_Flow.png'),'Resolution',180);
end
