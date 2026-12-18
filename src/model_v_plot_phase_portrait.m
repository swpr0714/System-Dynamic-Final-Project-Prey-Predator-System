function [Xextra, x0extra] = model_v_plot_phase_portrait(t, X, p, rainfall, xStar, imageDir)
    % 新增五組初值：前三欄為平衡族群量的倍數，濕度固定由 mStar 開始。
    factors = [0.6 0.7 0.6; 1.4 1.3 0.7; 0.7 1.4 1.4; ...
               1.5 0.6 1.3; 1.1 1.1 1.7];
    x0extra = [factors.*xStar(1:3)', repmat(xStar(4),5,1)];
    Xextra = cell(5,1);
    for j = 1:5
        [~,Xextra{j}] = model_v_solve_ODE(t(:)',x0extra(j,:)',p,rainfall);
    end
    starts = [X(1,:); x0extra];
    allX = vertcat(X,Xextra{:});
    low = min(allX(:,1:3),[],1); high = max(allX(:,1:3),[],1);
    low = min(low,xStar(1:3)'); high = max(high,xStar(1:3)');
    padding = 0.08*max(high-low,1);
    limits = [max(0,low-padding); high+padding];

    figPhase = figure('Color','w','Position',[80 80 1500 550],'Visible','off');
    tl = tiledlayout(figPhase,1,3,'TileSpacing','loose','Padding','loose');
    labels = {'$x_s$ (worms)','$x_u$ (worms)','$y$ (birds)'};
    sliceLabels = {'Fixed $x_u=x_u^*,\ m=m^*$', 'Fixed $x_s=x_s^*,\ m=m^*$'};
    for k = [2 1]
        ax = nexttile(tl);
        hold(ax,'on');
        for j = 1:5
            plot(ax,Xextra{j}(:,k),Xextra{j}(:,3),'r--','LineWidth',1.1);
        end
        plot(ax,X(:,k),X(:,3),'Color',[0 0.447 0.741],'LineWidth',1.5);
        scatter(ax,starts(:,k),starts(:,3),70,[0.1 0.6 0.2],'o', ...
            'MarkerFaceColor','none','LineWidth',1.5);
        scatter(ax,xStar(k),xStar(3),140,'red','p','filled');
        xlabel(ax,labels{k},'Interpreter','latex');
        ylabel(ax,labels{3},'Interpreter','latex');
        title(ax,'2D Phase Portrait'); grid(ax,'on');
        xlim(ax,limits(:,k)'); ylim(ax,limits(:,3)');
    end

    ax = nexttile(tl);
    hold(ax,'on');
    for j = 1:5
        hExtra = plot3(ax,Xextra{j}(:,2),Xextra{j}(:,1),Xextra{j}(:,3), ...
            'r--','LineWidth',1.1);
    end
    hMain = plot3(ax,X(:,2),X(:,1),X(:,3),'Color',[0 0.447 0.741],'LineWidth',1.5);
    hStart = scatter3(ax,starts(:,2),starts(:,1),starts(:,3),70,[0.1 0.6 0.2],'o', ...
        'MarkerFaceColor','none','LineWidth',1.5);
    hEq = scatter3(ax,xStar(2),xStar(1),xStar(3),140,'red','p','filled');
    xlabel(ax,labels{2},'Interpreter','latex');
    ylabel(ax,labels{1},'Interpreter','latex');
    zlabel(ax,labels{3},'Interpreter','latex');
    title(ax,'3D Phase Portrait');
    subtitle(ax,'Full 4D model trajectories');
    grid(ax,'on'); view(ax,45,25);
    xlim(ax,limits(:,2)'); ylim(ax,limits(:,1)'); zlim(ax,limits(:,3)');
    lgd = legend(ax,[hMain hExtra hStart hEq], ...
        {'Original trajectory','5 additional trajectories','Initial points','Equilibrium'}, ...
        'Orientation','horizontal');
    lgd.Layout.Tile = 'south';
    title(tl,'Model V: Phase Portraits');

    exportgraphics(figPhase,fullfile(imageDir,'3_4_Model_V_Phase_Portrait.png'),'Resolution',180);
end
