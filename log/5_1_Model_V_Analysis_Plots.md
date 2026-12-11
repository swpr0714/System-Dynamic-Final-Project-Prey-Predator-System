# 工作紀錄：Model V 五項分析與六張圖片

- 日期：2026-12-12（Asia/Taipei）。
- 依據：`Agent.md`、目前 `src/` 的簡潔函式分工，以及使用者指定的五項分析。
- 保留目前基準參數與既有相軌跡設定，新增五個含中文註釋的繪圖函式，依序接入 `src/main.m`。
- 所有新圖輸出至專案 `image/`，數值保留於 MATLAB 工作區，未新增 assert、CSV 或 MAT 匯出。

## 1. 線性化與非線性響應比較

- 程式：`src/model_v_plot_linear_nonlinear.m`。
- 圖片：`image/5_1_Model_V_Linear_Nonlinear.png`。
- 初始條件為 $x_0=x^*+\epsilon x^*\odot[1,-1,1,1]^{\mathsf T}$，$\epsilon$ 依序為 0.01、0.05、0.10，亦即地表蚯蚓、鳥類與濕度增加，地下蚯蚓減少相同比例。
- 非線性響應使用原始 Model V 與固定基準降雨；線性響應使用 $x^*+e^{J(t-t_0)}(x_0-x^*)$。
- 圖面為四列狀態、三欄擾動幅度，顯示相對平衡值的百分比偏差；濕度列放大前 $10\tau_m=20$ 日。
- 工作區結果：`linearComparison`，包含三組初值、非線性／線性狀態與各狀態最大誤差。

## 2. 蚯蚓族群收支圖

- 程式：`src/model_v_plot_earthworm_balance.m`。
- 圖片：`image/5_2_Model_V_Earthworm_Balance.png`。
- 上圖比較地下 Logistic 淨生長 $G$ 與地表捕食 $P$；下圖顯示 $\dot N=G-P$，單位皆為蚯蚓數／日。
- 直接使用既有 `t`、`X`，不重複求解。
- 工作區結果：`wormBalance`，三欄依序為 $G$、$P$、$G-P$。

## 3. 上下移流量圖

- 程式：`src/model_v_plot_migration_flow.m`。
- 圖片：`image/5_3_Model_V_Migration_Flow.png`。
- 上圖比較 $F_{u\to s}$ 與 $F_{s\to u}$；下圖顯示淨上移 $F_{u\to s}-F_{s\to u}$，單位為蚯蚓數／日。
- 共存平衡的淨上移可為正，以補足地表捕食損失；不將零淨遷移誤當成共存必要條件。
- 工作區結果：`migrationFlow`，三欄依序為上移、下移與淨上移。

## 4. 地表占比圖

- 程式：`src/model_v_plot_surface_fraction.m`。
- 圖片：`image/5_4_Model_V_Surface_Fraction.png`。
- 左圖顯示地表／地下占比與地表平衡占比；右圖顯示蚯蚓總數、平衡總數與承載量 $K$。
- 當總數為零時，占比保留 NaN 並警告，不將未定義占比指定為零。
- 工作區結果：`surfaceFraction`，為 0–1 的地表占比。

## 5. 降雨擾動響應與 Bode 圖

- 程式：`src/model_v_plot_rainfall_response_bode.m`。
- 圖片：`image/5_5_Model_V_Rainfall_Response.png`、`image/5_6_Model_V_Rainfall_Bode.png`。
- 起始狀態為原共存平衡點，第 100 日將降雨由 5 增至 5.25 mm／日，即增加 5%，其他生態參數不變。
- 第 100 日前狀態維持原平衡，從步階時刻重新求解非線性系統，以避開不連續輸入的數值跨越問題；同時以 `lsim` 計算線性預測。
- 局部輸入矩陣為 $B=[0,0,0,k_R]^{\mathsf T}$，物理狀態空間模型使用 $C=I_4$、$D=0$。
- Bode 模型另將輸入與輸出相對化：輸入為 $\Delta R/R_0$，輸出為 $\Delta x_i/x_i^*$，因此各曲線的增益可跨單位比較。圖面幅值為 dB、相位為度，頻率範圍 $10^{-5}$ 至 $10^1$ rad／日。
- MATLAB `ss` 的 `TimeUnit` 明確設為 `days`。本機已確認 Control System Toolbox 授權及 `ss`、`lsim`、`bode` 可用，未使用其他額外 Toolbox。
- 工作區結果：`rainfallAnalysis`，包含降雨步階設定、非線性與線性響應、物理及相對化線性模型、頻率響應資料。
- 時間與頻率單位參考：[MathWorks ss](https://www.mathworks.com/help/control/ref/ss.html)、[MathWorks bode](https://www.mathworks.com/help/control/ref/dynamicsystem.bode.html)。

## 6. 數值驗證

- MATLAB R2025b 執行完整 `main.m` 成功，數值核對及最終圖面重繪均以 exit code 0 完成。
- 族群收支對照原始 ODE 的最大絕對誤差：$5.68\times10^{-14}$。
- 淨遷移對照地表方程扣除捕食後的最大誤差：0。
- 基準地表占比範圍：約 0.166667–0.320316。
- 降雨步階的濕度數值解，對照一階解析解的最大誤差：$5.20\times10^{-10}$。
- Bode 濕度相對增益，對照解析轉移函數的最大幅值誤差：$1.11\times10^{-16}$。

### 線性化比較的最大誤差

下列誤差為相對平衡值的百分點差異，取整段時間的最大值。

| 初始擾動 | 地表蚯蚓 | 地下蚯蚓 | 黑冠麻鷺 |
| --- | ---: | ---: | ---: |
| 1% | 0.0154 | 0.0120 | 0.0052 |
| 5% | 0.3915 | 0.2982 | 0.1225 |
| 10% | 1.5956 | 1.2347 | 0.4533 |

濕度方程本身為線性，兩種模型的濕度差異僅為數值誤差。降雨增加 5% 的實驗中，地表、地下、鳥類的最大比較誤差分別約 0.2303、0.2280、0.0596 百分點。

### 圖面與輸出驗證

- 已檢視六張圖片，確認曲線、百分比／流量／頻率單位、圖例與標題。
- 調整總族群圖上界，確保承載量 $K$ 及標示完整呈現。
- 新增的五個函式與 `main.m` 呼叫順序和需求一致。
- Toolbox 檢查紀錄：`asset/5_1_Control_Toolbox_Check.log`。
- 數值核對紀錄：`asset/5_2_Model_V_Analysis_Run.log`。
- 最終圖面執行紀錄：`asset/5_3_Model_V_Final_Render.log`。

## 7. 執行方式與適用範圍

在專案根目錄執行 `run('src/main.m')`，或於 MATLAB 開啟 `src/main.m` 後按 Run。

線性化與 Bode 僅描述目前平衡點附近的小擾動；模型參數仍為未校準的示範值。降雨實驗保留目前至少 100 日的模擬時間設定，使用目前完整 6000 日區間觀察較慢的族群響應。
