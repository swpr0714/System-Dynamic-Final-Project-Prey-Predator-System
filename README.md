
### 系統架構與參數設定
[System Architecture](markdown/1_1_Model_V_System_Architecture.md)

[Parameter Setup](markdown/2_1_Model_V_MATLAB_Parameters.md)

### 目前已完成：
1. 正共存情況
   1. 平衡點分析
   2. Jacobian
   3. 時間響應模擬
   4. Phase Portrait


### 檔案架構
```
main.m
|-- model_v_equillibrium.m
|--|-- model_v_Jacobian.m
|-- model_sovle_ODE.m
|--|-- model_v.m
|-- model_v_plot_time_responce_satruation
|-- model_v_plot_phase_portrait.m
```