# 工作紀錄：正共存參數的分析圖建議

- 日期：2026-12-12（Asia/Taipei）。
- 工作：依目前 `src/main.m`、模型、Jacobian 及既有模擬結果，評估可補充的分析圖；本次未修改 MATLAB 程式或新增模擬。
- 現況：固定降雨 R0=5 mm/day、tau_m=2 day，正共存點的 Jacobian 特徵值實部均為負，既有圖包含時域、特徵值、Holling Type II 與多初值相軌跡。

建議優先繪製線性化／非線性響應比較、相對平衡偏差與收斂曲線、地下淨生長／地表捕食流量收支。其次可分析蚯蚓地表占比、捕食者淨成長率門檻，以及固定模型參數下的小幅降雨擾動與頻率響應。

線性化分析須以平衡點附近的小擾動為前提；收斂曲線不須單調；個別初始條件收斂不等於證明全域穩定。降雨響應需要另外設定輸入實驗，不能由固定降雨時間序列直接取得。完整參數穩定性圖或分岔圖需要掃描參數，超出單一固定參數組的分析範圍。

核對線性化適用範圍的參考：[MathWorks：Linearization for Model Analysis and Control Design](https://www.mathworks.com/discovery/linearization.html)。模型已提供解析 Jacobian，可直接建立局部線性模型，不需要為此改用 Simulink。
