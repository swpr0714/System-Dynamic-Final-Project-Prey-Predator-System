function model_v_plot_time_response_saturation(time, x0, p, rainfall, xStar)
%% 2. 求解四條非線性微分方程
% 每日輸出一次；ode45 內部仍使用自適應步長。
    options = odeset('RelTol',1e-8,'AbsTol',[1e-6 1e-6 1e-10 1e-10], ...
        'NonNegative',1:4,'MaxStep',1);
    [t,X] = ode45(@(t,x) model_v(t,x,p,rainfall), time', x0, options);

    % 僅保留基本數值檢查；不修剪狀態，也不以額外機制改寫原模型。
    if any(~isfinite(X),'all')
        warning('數值解包含 NaN 或 Inf，請檢查參數與求解設定。');
    end
    if any(X(:,1:3) < -1e-8,'all')
        warning('動物數量出現超過浮點容許誤差的負值。');
    end
    if any(X(:,4) < -1e-8 | X(:,4) > 1+1e-8)
        warning('土壤濕度超出 [0,1]，請檢查降雨輸入。');
    end

%% 4. 繪製族群響應與捕食飽和曲線
    figTime = figure('Color','w','Position',[80 80 1200 780]);
    tl = tiledlayout(2,3,'TileSpacing','compact');
    labels = {'Surface earthworms $x_s$','Underground earthworms $x_u$', 'Earthworms $x_s$ + $x_u$' ...
        'Malayan night herons y','Soil moisture m'};
    for k = 1:5
        nexttile;
        if k == 3
            plot(t,X(:,1)+X(:,2),'LineWidth',1.4); hold on;
            yline(xStar(1)+xStar(2),'--','Equilibrium', Interpreter="latex");
            grid on;
            xlabel('Time (day)'); ylabel(labels{k}); 
            continue
        else
            if k<3
                plot(t,X(:,k),'LineWidth',1.4); hold on;
                yline(xStar(k),'--','Equilibrium', Interpreter="latex");
            else
                plot(t,X(:,k-1),'LineWidth',1.4); hold on;
                yline(xStar(k-1),'--','Equilibrium', Interpreter="latex");
            end
        end
        grid on;
        xlabel('Time (day)'); ylabel(labels{k}); 
        if k == 5
            xlim([0 40]); ylim([0 1]); % 濕度變化較快，僅顯示前 40 日
        end
    end
    title(tl,sprintf('Model V: constant rainfall $R_0$ = %.1f mm/day', p.R0), Interpreter="latex");

    figSat = figure('Color','w','Position',[120 120 900 520]);
    xs = linspace(0,p.K,500);
    plot(xs,p.b*xs./(1+p.h*xs),'LineWidth',1.6, DisplayName='Holling Type II Saturation'); hold on;
    yline(p.b/p.h,'--','Maximum intake b/h', DisplayName='Maximum intake b/h', Interpreter="latex");
    plot(1/p.h,p.b/(2*p.h),'o', DisplayName='Half saturation point'); % 半飽和點：xs=1/h，捕食率為上限的一半
    xlabel('Surface earthworms $x_s$ (worms)');
    ylabel('Intake per bird (worms/day)');
    legend(Location='southeast')
    title('Holling Type II'); ylim([0 1.1*p.b/p.h]); grid on;

    projectRoot = fileparts(fileparts(fileparts(mfilename('fullpath'))));
    imageDir = fullfile(projectRoot,'image');
    if ~isfolder(imageDir), mkdir(imageDir); end
    exportgraphics(figTime,fullfile(imageDir,'3_2_Submission_Time_Response.png'),'Resolution',180);
    exportgraphics(figSat,fullfile(imageDir,'3_3_Submission_Holling_Type_II.png'),'Resolution',180);

end