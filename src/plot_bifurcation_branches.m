function plot_bifurcation_branches(KH,Kfine,eqFine,starH,Klc,lower,upper,folder)
labelsState = {'Surface earthworm $x_s$','Underground earthworm $x_u$','Bird population y'};
figure('Color','w','Position',[100 150 1300 450])
tiledlayout(1,3)
for state = 1:3
    nexttile
    hold on
    % 繪製平衡點分支：K < KH 畫實線(穩定)，K > KH 畫虛線(不穩定)
    idxPre  = Kfine <= KH;
    idxPost = Kfine >= KH;
    p1 = plot(Kfine(idxPre), eqFine(idxPre,state), 'b-', 'LineWidth', 1.8);
    p2 = plot(Kfine(idxPost), eqFine(idxPost,state), 'r--', 'LineWidth', 1.5);
    
    % 繪製 K > KH 的極限環上下極值包絡線（加上臨界點 starH 使分岔開口連續）
    upperBranch = upper(:,state);
    lowerBranch = lower(:,state);
    p3 = plot(Klc, upperBranch, 'bo-', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
    plot(Klc, lowerBranch, 'bo-', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
    
    % 標記 Hopf 分岔臨界點
    p4 = plot(KH, starH(state), 'kd', 'MarkerSize', 8, 'MarkerFaceColor', 'y');
    xline(KH, 'k:', '$K_H$', 'interpreter', 'latex')
    
    xlabel('Carrying capacity K')
    ylabel(labelsState{state})
    title(['Bifurcation diagram of ' labelsState{state}])
    if state == 1
        legend([p1 p2 p3 p4], {'Stable eq.','Unstable eq.','Limit cycle max/min','Hopf point $K_H$'}, ...
            'Location','northwest')
    end
    grid on
end
study_model_v_save_figure(folder,'06_bifurcation_diagram')
end
