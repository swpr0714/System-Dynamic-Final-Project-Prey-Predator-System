# 工作紀錄：新增 Model V 三維 Phase Portrait

- 日期：2026-12-12（Asia/Taipei）。
- 依據：`Agent.md` 與目前 `src/` 的函式分工及編寫風格。
- 需求：新增 `model_v_plot_phase_portrait.m`，繪製三維相軌跡、標示初始點和平衡點，並在 `main.m` 加入呼叫。

## 完成內容

- 新增 `src/model_v_plot_phase_portrait.m`，介面為 `model_v_plot_phase_portrait(X, xStar)`，直接重用既有求解結果，不重複求解 ODE。
- 三個軸分別為地表蚯蚓 $x_s$、地下蚯蚓 $x_u$、黑冠麻鷺 $y$；藍線為軌跡，綠點為第一筆狀態，紅色五角星為共存平衡點，附圖例及單位。
- 在 `src/main.m` 的時域繪圖之後加入呼叫，保留原有參數、求解流程與結尾的 `close all`。
- 新函式使用隱藏圖形完成匯出後才顯示，減少匯出過程中被手動關閉的情況。圖片輸出至專案 `image/3_4_Model_V_Phase_Portrait.png`。
- 以中文註釋說明此圖是四維系統的族群狀態投影，不能單憑投影形狀判定存在極限循環。

## 驗證

- 使用 MATLAB R2025b 執行完整 `main.m`，exit code 0。
- 本次求解共 6001 筆，所有狀態值均為有限值；新增函式成功產生 PNG。
- 已開啟圖片檢查軌跡、初始點、平衡點、座標與圖例。
- 執行紀錄：`asset/4_1_Phase_Portrait_MATLAB_Run.log`。

## 使用方式

執行 `src/main.m` 即會產生圖片。若需在 MATLAB 視窗中保留並旋轉相軌跡，可在主程式結束後執行 `model_v_plot_phase_portrait(X, xStar)`；主程式原有的結尾 `close all` 會關閉當次圖形視窗。
