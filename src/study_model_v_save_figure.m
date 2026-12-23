function study_model_v_save_figure(folder,name)
% 以 PNG 輸出，方便報告與簡報插圖。
fig = gcf;
exportgraphics(fig,fullfile(folder,[name '.png']),'Resolution',300);

end
