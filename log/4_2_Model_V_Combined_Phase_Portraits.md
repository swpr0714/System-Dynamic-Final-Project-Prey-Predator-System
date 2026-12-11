# 工作紀錄：整合二維與三維 Phase Portrait

- 日期：2026-12-12（Asia/Taipei）。
- 依據：`Agent.md` 與目前 `src/` 程式風格。
- 需求：同一圖檔繪製二維 $x_u,y$、二維 $x_s,y$ 與三維 $x_u,x_s,y$ 相軌跡。

## 完成內容

- 修改 `src/model_v_plot_phase_portrait.m`，使用 `tiledlayout(1,3)`，由左至右依需求排列三張子圖。
- 三維座標順序改為橫軸 $x_u$、縱軸 $x_s$、高度 $y$。
- 各子圖均保留藍色軌跡、綠色初始點、紅色五角星平衡點，底部共用圖例。
- 沿用 `model_v_plot_phase_portrait(X, xStar)` 介面，在 `main.m` 更新對應註釋。
- 合併圖片輸出至 `image/3_4_Model_V_Phase_Portrait.png`，取代先前的單一三維圖。維持隱藏匯出後再顯示的流程，沒有 CSV 或 MAT 輸出。

## 驗證

- MATLAB R2025b 執行完整 `main.m` 成功，exit code 0，6001 筆狀態均為有限值。
- 已開啟新圖確認三張子圖、軸順序、初始點、平衡點與共用圖例。
- 執行紀錄：`asset/4_2_Combined_Phase_Portrait_MATLAB_Run.log`。
