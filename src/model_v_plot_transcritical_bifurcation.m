function result = model_v_plot_transcritical_bifurcation(p, imageDir)
    % 固定降雨下，黑冠麻鷺在無捕食者平衡點的淨成長率為零時發生分岔。
    m = p.m0+p.tau_m*p.k_R*p.R0;
    A = p.alpha0+p.K_alpha*m;
    B = p.beta/(1+p.k_beta*m);
    if p.d <= p.c*p.h || A <= 0
        warning('No finite positive invasion threshold.');
        result = [];
        return
    end
    xs = p.c/(p.d-p.c*p.h);
    Kcrit = xs*(A+B)/A;
    K = Kcrit*(1+(-200:200)'/500);  % 聚焦臨界值附近，包含交點
    n = numel(K);

    % 兩條平衡分支的欄位依序為 [xs, xu, y, m]。
    free = [A*K/(A+B), B*K/(A+B), zeros(n,1), m*ones(n,1)];
    Q = xs+K*(A/p.alpha-1);
    xu = (-Q+sqrt(Q.^2+4*B*K*xs/p.alpha))/2;
    y = p.d/(p.b*p.c)*(A*xu-B*xs);
    coexist = [xs*ones(n,1), xu, y, m*ones(n,1)];

    % 保留 y<0 的數學延伸以顯示穩定性交換，該段無生態意義。
    maxReal = zeros(n,2);
    for i = 1:n
        p.K = K(i);  % 僅修改函式內的參數副本
        maxReal(i,1) = max(real(eig(model_v_Jacobian(free(i,:),p))));
        maxReal(i,2) = max(real(eig(model_v_Jacobian(coexist(i,:),p))));
    end
    result = struct('K',K,'Kcrit',Kcrit,'free',free,'coexist',coexist,'maxReal',maxReal);
    fprintf('Transcritical bifurcation: Kcrit = %.6g worms\n',Kcrit);

    % fig = figure('Color','w','Position',[100 80 980 750],'Visible','off');
    % tl = tiledlayout(fig,2,1,'TileSpacing','compact');
    % title(tl,'Model V: transcritical bifurcation','Interpreter','latex');
    % colors = [0.00 0.36 0.68; 0.82 0.25 0.08];
    % values = {[free(:,3),coexist(:,3)], maxReal};
    % labels = {'Equilibrium $y^*$ (birds)','$\max\,\mathrm{Re}(\lambda)$ (day$^{-1}$)'};
    % for panel = 1:2
    %     ax = nexttile(tl);
    %     hold(ax,'on'); grid(ax,'on');
    %     yline(ax,0,'k:');
    %     xline(ax,Kcrit,'k:',sprintf('$K_{\\rm crit} = %.6g$',Kcrit), ...
    %         'Interpreter','latex','LabelOrientation','horizontal','LabelHorizontalAlignment','left');
    %     for j = 1:2
    %         % 實線穩定、虛線不穩定；兩段均延伸至零特徵值交點。
    %         stable = values{panel}(:,j);
    %         unstable = stable;
    %         stable(maxReal(:,j)>1e-10) = NaN;
    %         unstable(maxReal(:,j)<-1e-10) = NaN;
    %         h(2*j-1) = plot(ax,K,stable,'Color',colors(j,:),'LineWidth',2);
    %         h(2*j) = plot(ax,K,unstable,'--','Color',colors(j,:),'LineWidth',2);
    %     end
    %     plot(ax,Kcrit,0,'ko','MarkerFaceColor','w','LineWidth',1.6,'MarkerSize',8);
    %     xlim(ax,K([1 end])); ylabel(ax,labels{panel},'Interpreter','latex');
    % end
    % xlabel(ax,'Carrying capacity $K$ (worms)','Interpreter','latex');
    % lg = legend(ax,h,{'Predator-free (stable)','Predator-free (unstable)', ...
    %     'Coexistence (stable)','Nonphysical continuation ($y^*<0$, unstable)'}, ...
    %     'NumColumns',2,'Interpreter','latex');
    % lg.Layout.Tile = 'south';

    fig = figure('Color','w','Position',[100 80 980 750],'Visible','off');
    % title('Model V: transcritical bifurcation','Interpreter','latex');
    colors = [0.00 0.36 0.68; 0.82 0.25 0.08];
    values = [free(:,3),coexist(:,3)];
    labels = 'Equilibrium $y^*$ (birds)';
    hold on; grid on;
    yline(0,'k:');
    xline(Kcrit,'k:',sprintf('$K_{\\rm crit} = %.6g$',Kcrit), ...
        'Interpreter','latex','LabelOrientation','horizontal','LabelHorizontalAlignment','left', 'FontSize', 18);
    for j = 1:2
        % 實線穩定、虛線不穩定；兩段均延伸至零特徵值交點。
        stable = values(:,j);
        unstable = stable;
        stable(maxReal(:,j)>1e-10) = NaN;
        unstable(maxReal(:,j)<-1e-10) = NaN;
        h(2*j-1) = plot(K,stable,'Color',colors(j,:),'LineWidth',2);
        h(2*j) = plot(K,unstable,'--','Color',colors(j,:),'LineWidth',2);
    end
    plot(Kcrit,0,'ko','MarkerFaceColor','w','LineWidth',1.6,'MarkerSize',8);
    text(Kcrit,-0.2,'Transcritical Bifurcation','Interpreter','latex','FontSize',18,'HorizontalAlignment','left');
    xlim(K([1 end])); 
    ylim([-2.5,2]);
    ylabel(labels,'Interpreter','latex');
    xlabel('Carrying capacity $K$ (worms)','Interpreter','latex');
    legend(h,{'Predator-free (stable)','Predator-free (unstable)', ...
        'Coexistence (stable)','Nonphysical condition (unstable)'}, ...
        'NumColumns',2,'Interpreter','latex', 'Location', 'southeast', 'FontSize', 14);
    exportgraphics(fig,fullfile(imageDir,'8_1_Model_V_Transcritical_Bifurcation.png'),'Resolution',180);
end
