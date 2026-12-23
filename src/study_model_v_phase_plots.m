function study_model_v_phase_plots(p,Kvalues,early,late,stars,folder)
% 每一列對應一個 K。每個案例都畫兩組初值。
pairs = [1 3;2 3;1 2];
labels = {'Surface $x_s$','Underground $x_u$','Predator y'};
colors = [0.02 0.35 0.58;0.80 0.28 0.08];
styles = {'-','--'};

figure('Color','w','Position',[80 50 1350 950])
tiledlayout(length(Kvalues),3)
for i = 1:length(Kvalues)
    for pair = 1:3
        nexttile
        hold on
        for run = 1:2
            Xearly = early{i,run};
            Xlate = late{i,run};
            plot(Xearly(pairs(pair,1),:),Xearly(pairs(pair,2),:), ...
                ':','Color',[0.7 0.7 0.7])
            plot(Xlate(pairs(pair,1),:),Xlate(pairs(pair,2),:), ...
                styles{run},'Color',colors(run,:),'LineWidth',1.5)
        end
        plot(stars(pairs(pair,1),i),stars(pairs(pair,2),i), ...
            'ko','MarkerFaceColor','y')
        xlabel(labels{pairs(pair,1)})
        ylabel(labels{pairs(pair,2)})
        title(sprintf('K = %.0f, h = %.4g',Kvalues(i),p.h))
        grid on
    end
end
study_model_v_save_figure(folder,'03_phase_2D')
end
