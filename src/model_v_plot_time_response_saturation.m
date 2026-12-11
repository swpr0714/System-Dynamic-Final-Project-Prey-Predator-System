function model_v_plot_time_response_saturation(t, X, p, xStar)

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