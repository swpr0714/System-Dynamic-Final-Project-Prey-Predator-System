# 2026-12-15｜系統動力學期末簡報

依照[簡報內容規劃](chatgpt-conversation://6b20e284-bd48-83ee-a46a-aea535584972)製作[降雨驅動下的黑冠麻鷺與蚯蚓族群動態](page://page_678d8511b9648191bf3ab9a702d3cc39)。封面依使用者回覆省略姓名與學號。主簡報共 12 頁，另備 11 頁問答附錄。

## 編排與資料

- 主簡報依序說明簡化捕食模型的限制、四狀態架構、數學模型、正共存與局部穩定、降雨的步階與頻率響應、分岔、極限環及季節降雨。主講時間提示寫在講者備註，合計約 9 分 15 秒。
- 附錄提供參數表、平衡與 Jacobian 推導、邊界穩定性、線性誤差、收支、分岔與回返判準、年度取樣、程式分工和模型限制。
- 基準值以 [main.m](../src/main.m) 和[正共存交接報告](../markdown/6_1_Model_V_Positive_Coexistence_Handover.md)為準。使用專案內十張 MATLAB 圖與所附 SystemDynamics_Final.pdf 第 2 至 5 頁六張圖，另引用規劃中的架構圖。
- 以標楷體（DFKai-SB）和 Times New Roman 排版。獨立公式以 LaTeX 語法編寫，使用 MathJax 排版，置入高解析度圖並在替代文字保留原式。來源圖內原有字體照舊。
- 高雄測站月雨量來自[高雄市政府表 2-4](https://orgws.kcg.gov.tw/001/KcgOrgUploadFiles/336/relfile/69732/316810/92c0dac1-e718-4e17-9982-804ee36bb9da.pdf#page=28)，以各月日數換算平均日雨量。12 個月合計 1,968.2 mm，均勻對照為 5.3923 mm／日，與分岔及局部分析使用的 5 mm／日區分。
- 封面使用 [Dr. Raju Kasambe 拍攝的黑冠麻鷺捕食蚯蚓照片](https://commons.wikimedia.org/wiki/File:Malayan_Night_Heron_(Gorsachius_melanolophus),_Taipei_Taiwan.jpg)，依 [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) 署名。

## 重現範圍

現有主程式可重算基準共存和小擾動分析。分岔、吸引週期軌道與季節降雨依組員 PDF 報告，目前專案未包含該組模擬原始碼。本次未修改 MATLAB 檔案或原圖。
