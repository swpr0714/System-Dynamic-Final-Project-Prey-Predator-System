# 工作紀錄：Model V 精簡單檔提交版

- 日期：2026-12-11（Asia/Taipei）。
- 依據：`Agent.md`、既有 Model V 架構與 MATLAB 基準程式。
- 需求：建立 `src/submission/`，以單一 MATLAB 檔案整合系統並加上中文註釋，省略 assert 與 CSV 輸出，僅保留基本數值檢查。

## 完成內容

- 新增 `src/submission/model_v_submission.m`，共 113 行（含註釋與空行）。
- 將參數、固定降雨、初值、ode45 求解、共存平衡點、解析 Jacobian、特徵值與兩張圖整合於同一檔案。四條方程式與 Jacobian 使用檔內區域函式，不依賴其他 `.m` 檔。
- 使用中文註釋說明單位、機制、狀態順序及計算步驟，保留示範參數尚未校準的說明。
- 僅保留非有限值、負動物數及濕度越界警告，未加入 assert、完整基準檢查、CSV 或 MAT 匯出。
- 數值留在 MATLAB 工作區；圖片輸出至 `image/3_1_Submission_Time_Response.png`、`image/3_2_Submission_Holling_Type_II.png`，並已檢視圖面。

## 驗證

- MATLAB R2025b 執行成功，exit code 0。
- 與既有 `asset/2_1_Model_V_Baseline.mat` 比較：完整時間序列、共存平衡點、Jacobian 的最大差異均為 0。
- 全部數值為 finite；模擬中三個動物狀態的最小值為 4.09794552816，未出現負族群。
- 靜態確認 `src/submission/` 僅包含一個檔案，具有中文註釋，沒有 assert 或 CSV 匯出。
- 執行紀錄：`asset/3_1_Submission_MATLAB_Run.log`。與原版的比較僅在本次驗證指令執行，不包含於提交檔。

## 執行方式

在專案根目錄執行 `run('src/submission/model_v_submission.m')`，或於 MATLAB Editor 開啟該檔並按 Run。共存平衡解析式以目前滿足正共存條件的固定降雨基準為前提。
