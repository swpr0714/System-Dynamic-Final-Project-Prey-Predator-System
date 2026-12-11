function comparison = model_v_plot_linear_nonlinear(t, p, xStar)
    % 固定降雨下，比較平衡點附近 1%、5%、10% 的線性與非線性響應。
    % 擾動方向一致：xs、y、m 增加，xu 減少；各狀態按自身平衡值縮放。
    levels = [0.01 0.05 0.10]; direction = [1; -1; 1; 1];
    J = model_v_Jacobian(xStar,p);
    elapsed = t(:)-t(1);
    comparison.levels = levels;
    comparison.initialStates = zeros(3,4);
    comparison.maxErrorPercent = zeros(3,4);
    comparison.nonlinear = cell(3,1); comparison.linear = cell(3,1);
    figCompare = figure('Color','w','Position',[80 40 1400 1000],'Visible','off');
    tl = tiledlayout(figCompare,4,3,'TileSpacing','compact','Padding','loose');
    labels = {'$x_s$','$x_u$','$y$','$m$'};

    for j = 1:3
        dx0 = levels(j)*xStar.*direction;
        comparison.initialStates(j,:) = (xStar+dx0)';
        [~,Xnonlinear] = model_v_solve_ODE(t(:)',xStar+dx0,p,@(time) p.R0);
        Xlinear = zeros(size(Xnonlinear));
        for i = 1:numel(t)
            Xlinear(i,:) = (xStar+expm(J*elapsed(i))*dx0)';
        end
        comparison.nonlinear{j} = Xnonlinear; comparison.linear{j} = Xlinear;
        comparison.maxErrorPercent(j,:) = max(100*abs(Xnonlinear-Xlinear)./xStar',[],1);
        for k = 1:4
            ax = nexttile(tl,(k-1)*3+j);
            hNonlinear = plot(ax,elapsed,100*(Xnonlinear(:,k)-xStar(k))/xStar(k), ...
                'LineWidth',1.5); hold(ax,'on');
            hLinear = plot(ax,elapsed,100*(Xlinear(:,k)-xStar(k))/xStar(k), ...
                'r--','LineWidth',1.2);
            yline(ax,0,':','HandleVisibility','off'); grid(ax,'on');
            ylabel(ax,[labels{k} ' deviation (percent)'],'Interpreter','latex');
            xlabel(ax,'Time (day)');
            if k == 1
                title(ax,sprintf('Initial perturbation: %.0f percent',100*levels(j)));
            end
            if k == 4
                xlim(ax,[0 min(elapsed(end),10*p.tau_m)]); % 看清快速濕度暫態
            end
        end
    end
    lgd = legend(ax,[hNonlinear hLinear],{'Nonlinear','Linearized'},'Orientation','horizontal');
    lgd.Layout.Tile = 'south';
    title(tl,'Model V: nonlinear response versus local linearization', Interpreter="latex");
    projectRoot = fileparts(fileparts(mfilename('fullpath')));
    imageDir = fullfile(projectRoot,'image');
    if ~isfolder(imageDir), mkdir(imageDir); end
    exportgraphics(figCompare,fullfile(imageDir,'5_1_Model_V_Linear_Nonlinear.png'),'Resolution',180);
end
