function analysis = model_v_plot_rainfall_response_bode(t, p, xStar, imageDir)
    % 平衡點附近的降雨輸入模型：delta_x_dot = J*delta_x + B*delta_R。
    % Control System Toolbox：時間單位為日，Bode 頻率為 rad/day。
    t = t(:); elapsed = t-t(1);
    J = model_v_Jacobian(xStar,p); B = [0;0;0;p.k_R];
    sys = ss(J,B,eye(4),zeros(4,1),'TimeUnit','days');
    deltaR = 0.05*p.R0; % 降雨增加 5%，其餘模型參數不變
    stepIndex = find(elapsed >= 100,1); stepTime = t(stepIndex);
    post = stepIndex:numel(t);
    Xnonlinear = repmat(xStar',numel(t),1);
    [~,Xnonlinear(post,:)] = model_v_solve_ODE(t(post)',xStar,p,@(time) p.R0+deltaR);
    deltaLinear = zeros(size(Xnonlinear));
    deltaLinear(post,:) = lsim(sys,deltaR*ones(numel(post),1),t(post)-stepTime);
    Xlinear = xStar'+deltaLinear;
    inputRain = p.R0+deltaR*(t>=stepTime);
    labels = {'$x_s$','$x_u$','$y$','$m$'};

    % 第 100 日前維持平衡，之後才加入步階，避免求解器跨越不連續點。
    figRain = figure('Color','w','Position',[80 40 1200 950],'Visible','off');
    tl = tiledlayout(figRain,3,2,'TileSpacing','compact','Padding','loose');
    ax = nexttile(tl,[1 2]);
    stairs(ax,t,inputRain,'k','LineWidth',1.4); hold(ax,'on');
    yline(ax,p.R0,':','Baseline'); grid(ax,'on');
    xlabel(ax,'Time (day)'); ylabel(ax,'Rainfall (mm/day)');
    xlim(ax,[t(1) min(t(end),stepTime+10*p.tau_m)]);
    ylim(ax,[p.R0-0.2*deltaR p.R0+1.2*deltaR]);
    for k = 1:4
        ax = nexttile(tl);
        hNonlinear = plot(ax,t,100*(Xnonlinear(:,k)-xStar(k))/xStar(k), ...
            'LineWidth',1.4); hold(ax,'on');
        hLinear = plot(ax,t,100*deltaLinear(:,k)/xStar(k),'r--','LineWidth',1.2);
        xline(ax,stepTime,':','HandleVisibility','off'); grid(ax,'on');
        xlabel(ax,'Time (day)');
        ylabel(ax,[labels{k} ' deviation (percent)'],'Interpreter','latex');
        if k == 4
            xlim(ax,[stepTime-5*p.tau_m min(t(end),stepTime+10*p.tau_m)]);
        end
    end
    lgd = legend(ax,[hNonlinear hLinear],{'Nonlinear','Linearized'},'Orientation','horizontal');
    lgd.Layout.Tile = 'south';
    title(tl,sprintf('Model V: rainfall step %.2f to %.2f mm/day at day %.0f', ...
        p.R0,p.R0+deltaR,stepTime));

    % 輸入輸出皆相對化，才能比較不同單位狀態的增益。
    % relativeSys：輸入 delta_R/R0，輸出 diag(1/xStar)*delta_x。
    relativeSys = ss(J,B*p.R0,diag(1./xStar),zeros(4,1),'TimeUnit','days');
    w = logspace(-5,1,700);
    [magnitude,phase] = bode(relativeSys,w);
    figBode = figure('Color','w','Position',[120 80 1000 750],'Visible','off');
    tlBode = tiledlayout(figBode,2,1,'TileSpacing','compact');
    ax = nexttile(tlBode);
    semilogx(ax,w,20*log10(max(squeeze(magnitude)',realmin)),'LineWidth',1.3);
    xlabel(ax,'Angular frequency (rad/day)'); ylabel(ax,'Magnitude (dB)'); grid(ax,'on');
    xline(2*pi/365, 'Label', '\ \ 12 Months', 'LabelVerticalAlignment', 'bottom', 'Interpreter', 'latex')
    xline(2*pi/91.25, 'Label', '\ \ 3 Months', 'LabelVerticalAlignment', 'bottom', 'Interpreter', 'latex')
    ax = nexttile(tlBode);
    hBode = semilogx(ax,w,squeeze(phase)','LineWidth',1.3);
    xlabel(ax,'Angular frequency (rad/day)'); ylabel(ax,'Phase (degree)'); grid(ax,'on');
    xline(2*pi/365, 'Label', '\ \ 12 Months', 'LabelVerticalAlignment', 'bottom', 'Interpreter', 'latex')
    xline(2*pi/91.25, 'Label', '\ \ 3 Months', 'LabelVerticalAlignment', 'bottom', 'Interpreter', 'latex')
    lgd = legend(ax,hBode,labels,'Interpreter','latex','Orientation','horizontal');
    lgd.Layout.Tile = 'south';
    title(tlBode,'Model V: relative rainfall to relative state frequency response', Interpreter="latex");
    

    analysis.time = t; analysis.stepTime = stepTime; analysis.deltaR = deltaR;
    analysis.nonlinear = Xnonlinear; analysis.linear = Xlinear;
    analysis.sys = sys; analysis.relativeSys = relativeSys;
    analysis.frequency = w; analysis.magnitude = magnitude; analysis.phase = phase;
    analysis.maxErrorPercent = max(100*abs(Xnonlinear-Xlinear)./xStar',[],1);
    exportgraphics(figRain,fullfile(imageDir,'5_5_Model_V_Rainfall_Response.png'),'Resolution',180);
    exportgraphics(figBode,fullfile(imageDir,'5_6_Model_V_Rainfall_Bode.png'),'Resolution',180);
end
