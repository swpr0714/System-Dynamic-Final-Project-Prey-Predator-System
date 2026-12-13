# 2026-12-13｜Model V 正共存交接報告

完成 [Markdown 交接報告](../markdown/6_1_Model_V_Positive_Coexistence_Handover.md)，以[系統架構](../markdown/1_1_Model_V_System_Architecture.md)為建模依據。依序整理平衡點、Jacobian、滅絕不穩定的證明、現行 MATLAB 設定與十張圖的判讀。保留原始程式與圖檔。

## 版本與重現

- [main.m](../src/main.m) 設定濕度時間常數 2 日、降雨 5 mm／日、初始鳥量 2 隻。早期參數文件的 5 日、2 mm／日、5 隻仍保留作為歷史紀錄。
- 在專案根目錄執行 `run('src/main.m')` 可重算目前基準並輸出圖 4–10。降雨響應需 Control System Toolbox。末行 `close all` 會關閉圖窗，結果保留於工作區與輸出檔。
- 圖 1 的 [平衡點函式](../src/model_v_equillibrium.m) 與圖 2、3 的 [時間響應函式](../src/model_v_plot_time_response_saturation.m) 目前對檔案路徑取三次 `fileparts`，從現行 `src/` 位置會寫到專案上一層的 `image/`。此外，`main.m` 中圖 2、3 的函式呼叫已註解。報告沿用專案內的三張圖。若要在專案內重繪，可將上述兩處的根目錄設定改為 `fileparts(fileparts(mfilename('fullpath')))`，並啟用 `model_v_plot_time_response_saturation(t, X, p, xStar)`。

## 數值核對

本次以 MATLAB R2025b 執行現行基準求解、解析平衡與 Jacobian 的數值段落，略過繪圖與匯出，結束碼為 0。另以相同參數驗算兩個邊界平衡點、降雨步階後的解析平衡與相對頻率響應。

| 檢查項目 | 結果 |
| --- | --- |
| 全滅絕、僅蚯蚓存活時的正特徵值 | 各為 0.0136229、0.00128571 日⁻¹ |
| 共存點代回 ODE 的最大絕對殘差 | 5.68 × 10⁻¹⁴ |
| 第 6000 日的狀態 | (1675.6525, 3915.7123, 4.49789, 0.50)，尚有小幅暫態 |
| 地表蚯蚓、蚯蚓總數、鳥量達峰的日期 | 逐日輸出分別為第 210、217、1635 日 |
| 降雨改為 5.25 mm／日後的解析共存點 | (1666.6667, 3790.9713, 4.41037, 0.51) |
| 地表與地下蚯蚓的相對增益峰值 | 700 點對數頻率網格上均在 0.00268649 rad／日，分別為 6.91、8.34 dB |

六組初值與線性化誤差另對照[相軌跡紀錄](../asset/4_3_Multiple_Initial_Conditions_MATLAB_Run.log)和[分析執行紀錄](../asset/5_2_Model_V_Analysis_Run.log)。報告使用兩個 HTML 分頁標記，圖片可點開查看原檔。

## Markdown 試排

以 Marked、KaTeX 及 Edge 在本機試排，92 處公式均通過解析，十張圖皆載入，未發現失效連結或橫向溢出。A4 直式、四邊各 15 mm、微軟正黑體 10 pt、行高 1.46、段落上下間距 6 px 時，三段內容高度約為 219、258、262 mm，均小於 267 mm 的可用高度。Markdown 閱讀器對 HTML 分頁、數學式及圖寬的支援不同，列印頁數可能隨之變動。
