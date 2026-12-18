# 2026-12-19｜Model V 跨臨界分岔

- 在 src/main.m 加入 model_v_plot_transcritical_bifurcation，固定降雨與其他參數，在 K = 3000 至 7000 每隔 10 計算兩條平衡分支與四維 Jacobian 的最大特徵值實部。
- 固定濕度平衡值 0.5 時，上下移率 A = 0.1、B = 0.2。由無捕食者分支的鳥類淨成長率為零，得到 $K_{crit}=c(A+B)/[A(d-ch)]=5000$。交點左側的負鳥數僅供顯示數學延伸。
- MATLAB 完整執行 stable 案例，401 組 K 的兩分支最大方程殘差為 3.41e-13，交點兩解最大差約 4.55e-13。確認穩定性在交點交換，主程式 K 仍為 20000。
- 圖檔為 image/stable/8_1_Model_V_Transcritical_Bifurcation.png，驗證輸出見 asset/8_1_Model_V_Transcritical_Run.log。
