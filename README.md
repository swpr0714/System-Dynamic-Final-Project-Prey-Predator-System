
### 系統架構與參數設定
[System Architecture](markdown/1_1_Model_V_System_Architecture.md)

[Parameter Setup](markdown/2_1_Model_V_MATLAB_Parameters.md)

### 目前已完成：
1. 正共存情況
   1. 平衡點分析
   2. Jacobian
   3. 時間響應模擬
   4. Phase Portrait
   5. 線性化與非線性系統比較：1%, 5%, 10%擾動
   6. 蚯蚓族群擴張速度與被捕食速度比較
   7. 蚯蚓表面/地底轉移流量圖
   8. 表面蚯蚓占比
   9. 系統步階響應
   10. 系統波德圖

### 檔案架構
```
main.m
|-- model_v_equillibrium.m
|--|-- model_v_Jacobian.m
|-- model_sovle_ODE.m
|--|-- model_v.m
|-- model_v_plot_time_responce_satruation
|-- model_v_plot_phase_portrait.m
|-- model_v_plot_linear_nonlinear.m
|-- model_v_plot_earthwom_balance.m
|-- model_v_plot_migration_flow.m
|-- model_v_plot_surface_fraction.m
|-- model_v_plot_rainfall_response_bode.m
```