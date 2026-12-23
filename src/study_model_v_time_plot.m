function study_model_v_time_plot(p,K,earlyTime,lateTime,early,late,star,folder)
% 每個族群一列。左邊看初期，右邊看長時間後的演化。
labels = {'Surface $x_s$','Underground $x_u$','Predator y'};
colors = [0.02 0.35 0.58;0.80 0.28 0.08];

figure('Color','w','Position',[80 50 1100 850])
tiledlayout(3,2)
for state = 1:3
    for window = 1:2
        nexttile
        hold on
        for run = 1:2
            if window==1
                t = earlyTime;
                X = early{run};
            else
                t = lateTime;
                X = late{run};
            end
            plot(t-t(1),X(state,:),'Color',colors(run,:),'LineWidth',1.2)
        end
        yline(star(state),'k:')
        xlabel('Days within window')
        ylabel(labels{state})
        title(sprintf('K %.0f, h %.4g, days %.0f to %.0f', ...
            K,p.h,t(1),t(end)))
        if window==2
            % 已收斂時也保留容易閱讀的縱軸尺度。
            values = [late{1}(state,:),late{2}(state,:)];
            if max(values)-min(values)<0.01*star(state)
                ylim(star(state)*[0.9 1.1])
            end
        end
        grid on
        if state==1
            legend('Start 1','Start 2','Equilibrium','Location','best')
        end
    end
end
study_model_v_save_figure(folder,sprintf('05_time_K_%d',K))
end
