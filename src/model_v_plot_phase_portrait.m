function model_v_plot_phase_portrait(X, xStar)
    figPhase = figure('Color','w','Position',[80 80 1500 550],'Visible','off');
    tl = tiledlayout(figPhase,1,3,'TileSpacing','loose','Padding','loose');
    labels = {'$x_s$ (worms)','$x_u$ (worms)','$y$ (birds)'};
    for k = [2 1]
        ax = nexttile(tl);
        plot(ax,X(:,k),X(:,3),'LineWidth',1.5); hold(ax,'on');
        scatter(ax,X(1,k),X(1,3),90,[0.1 0.6 0.2],'filled');
        scatter(ax,xStar(k),xStar(3),140,'red','p','filled');
        xlabel(ax,labels{k},'Interpreter','latex');
        ylabel(ax,labels{3},'Interpreter','latex');
        title(ax,'2D Phase Portrait'); grid(ax,'on');
    end

    ax = nexttile(tl);
    plot3(ax,X(:,2),X(:,1),X(:,3),'LineWidth',1.5, ...
        'DisplayName','Trajectory'); hold(ax,'on');
    scatter3(ax,X(1,2),X(1,1),X(1,3),90,[0.1 0.6 0.2],'filled', ...
        'DisplayName','Initial point');
    scatter3(ax,xStar(2),xStar(1),xStar(3),140,'red','p','filled', ...
        'DisplayName','Equilibrium');
    xlabel(ax,labels{2},'Interpreter','latex');
    ylabel(ax,labels{1},'Interpreter','latex');
    zlabel(ax,labels{3},'Interpreter','latex');
    title(ax,'3D Phase Portrait');
    grid(ax,'on'); view(ax,45,25);
    lgd = legend(ax,'Orientation','horizontal');
    lgd.Layout.Tile = 'south';

    projectRoot = fileparts(fileparts(mfilename('fullpath')));
    imageDir = fullfile(projectRoot,'image');
    if ~isfolder(imageDir), mkdir(imageDir); end
    exportgraphics(figPhase,fullfile(imageDir,'3_4_Model_V_Phase_Portrait.png'),'Resolution',180);
end
