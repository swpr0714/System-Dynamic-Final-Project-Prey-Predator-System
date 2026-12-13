# Model V 交接報告｜黑冠麻鷺與蚯蚓的正共存

## 1　系統架構與數學模型

[Model V](1_1_Model_V_System_Architecture.md) 以降雨 $R(t)$ 為外部輸入，狀態依序為地表蚯蚓 $x_s$、地下蚯蚓 $x_u$、黑冠麻鷺 $y$ 與土壤濕度 $m$。土壤愈濕，蚯蚓愈容易上移、愈少下移。黑冠麻鷺只捕食地表蚯蚓，捕食量隨食物增加而趨於飽和。只有地下蚯蚓繁殖，兩處蚯蚓共用承載量 $K$。

令總數 $N=x_s+x_u$，上、下移率分別為 $A(m)=\alpha_0+K_\alpha m$、$B(m)=\beta/(1+k_\beta m)$。以 $S=1+hx_s$ 表示 Holling II 型捕食的分母，[四條狀態方程](../src/model_v.m) 為

$$
\begin{aligned}
\dot x_s &= A x_u-B x_s-\underbrace{b x_s y/S}_{P\ \text{捕食量}}, &
\dot x_u &= \underbrace{\alpha x_u(1-N/K)}_{G\ \text{地下淨生長量}}+B x_s-A x_u,\\
\dot y &= y(d x_s/S-c), &
\dot m &= k_R R(t)-(m-m_0)/\tau_m .
\end{aligned}
$$

前兩式相加得到 $\dot N=G-P$。遷移只改變蚯蚓的位置，卻同時改變可繁殖的地下族群和可被捕食的地表族群。

## 2　平衡點與局部穩定性

固定 $R(t)=R_0$，令四個導數為零，先得 $m^*=m_0+\tau_m k_R R_0$。以下平衡式取 $A=A(m^*)$、$B=B(m^*)$，並假設兩者皆正。由 $\dot y=0$ 分兩種情形。

**無鳥時**，$y=0$ 使 $P=0$，故 $A x_u=B x_s$ 且 $G=0$。由 $x_u=0$ 或 $N=K$ 得全滅絕點 $E_0$ 與僅蚯蚓存活點 $E_W$，依狀態順序寫成

$$
E_0=(0,0,0,m^*),\qquad E_W=\left(\frac{AK}{A+B},\frac{BK}{A+B},0,m^*\right).
$$

**正共存時**，$y^*>0$ 要求 $d x_s^*/(1+hx_s^*)=c$，故 $x_s^*=c/(d-ch)$。代入 $\dot x_u=0$ 得 $(x_u^*)^2+Qx_u^*-BKx_s^*/\alpha=0$，其中 $Q=x_s^*+K(A/\alpha-1)$。取正根，再由 $\dot x_s=0$ 得

$$
x_u^*=\frac{-Q+\sqrt{Q^2+4BKx_s^*/\alpha}}{2},\qquad
y^*=\frac{d}{bc}(Ax_u^*-Bx_s^*).
$$

要使 $x_s^*,y^*>0$，須有 $d>ch$ 且 $x_u^*>Bx_s^*/A$。將後一門檻代入二次式，要求其值小於零，化簡得 $K>K_{\rm crit}=c(A+B)/[A(d-ch)]$。

**Jacobian 推導。** 由 $\partial(x_s/S)/\partial x_s=1/S^2$，以及淨上移對濕度的偏導 $C=\partial_m(Ax_u-Bx_s)=K_\alpha x_u+\beta k_\beta x_s/(1+k_\beta m)^2$，逐列對四個狀態微分，得到

$$
J=\frac{\partial\dot{\mathbf x}}{\partial\mathbf x}=
\begin{bmatrix}
-B-by/S^2&A&-bx_s/S&C\\
B-\alpha x_u/K&\alpha[1-(x_s+2x_u)/K]-A&0&-C\\
dy/S^2&0&dx_s/S-c&0\\
0&0&0&-1/\tau_m
\end{bmatrix}.
$$

以 $\mathbf x^*$ 為工作點，保留一階項得 $\Delta\dot{\mathbf x}=J(\mathbf x^*)\Delta\mathbf x+(0,0,0,k_R)^{\mathsf T}\Delta R$。固定降雨下 $\Delta R=0$，故線性近似為 $\mathbf x_{\rm lin}(t)=\mathbf x^*+e^{J(\mathbf x^*)t}\Delta\mathbf x(0)$。以下用特徵值判斷各平衡點的局部穩定性。

**全滅絕點（Extinction）不穩定。** 在 $E_0$，蚯蚓子矩陣 $\left[\begin{smallmatrix}-B&A\\ B&\alpha-A\end{smallmatrix}\right]$ 的行列式為 $-\alpha B<0$，故兩個實特徵值一正一負。另兩根為 $-c$、$-1/\tau_m$，因此 $E_0$ 是鞍點。對 $E_W$，令 $s_W=AK/(A+B)$，少量鳥進入時的成長率為 $ds_W/(1+hs_W)-c$。共存條件使 $s_W>x_s^*$，故此成長率為正，$E_W$ 在本情境下也不穩定。

<div style="page-break-before: always"></div>

## 3　MATLAB 正共存模擬設定

以 [main.m](../src/main.m) 和現有圖檔為準。[舊參數表](2_1_Model_V_MATLAB_Parameters.md) 的 $\tau_m=5$ 日、$R_0=2$ mm／日、$y(0)=5$ 已變更。兩版的 $m^*$ 都是 0.50，但濕度恢復速度與族群暫態不同。以下為教學示範值，尚未用野外資料校準。

| 機制 | 參數與設定值 | 單位（依序） |
| :--- | :--- | :--- |
| 地下生長、總承載量 | $\alpha=0.02,\ K=20\,000$ | 日⁻¹、條 |
| 基礎上移、濕度效應 | $\alpha_0=0.02,\ K_\alpha=0.16$ | 皆為日⁻¹ |
| 基礎下移、濕度效應 | $\beta=0.40,\ k_\beta=2$ | 日⁻¹、無因次 |
| 捕食、飽和 | $b=0.010,\ h=2\times10^{-4}$ | 隻⁻¹日⁻¹、條⁻¹ |
| 鳥類成長、死亡 | $d=8\times10^{-7},\ c=0.001$ | 條⁻¹日⁻¹、日⁻¹ |
| 降雨轉換、基準濕度 | $k_R=0.020,\ m_0=0.30$ | mm⁻¹、無因次 |
| 濕度恢復、固定降雨 | $\tau_m=2,\ R_0=5$ | 日、mm／日 |

[求解器](../src/model_v_solve_ODE.m) 用 `ode45` 從 $\mathbf x(0)=(2000,10000,2,0.30)^{\mathsf T}$ 積分至第 6000 日，每日輸出一次。最大步長 1 日，相對容許誤差 $10^{-8}$，絕對容許誤差依序為 $(10^{-6},10^{-6},10^{-10},10^{-10})$。

## 4　正共存平衡與時間響應

代入得 $m^*=0.50$、$A=0.10$、$B=0.20$ 日⁻¹，且 $d-ch=6\times10^{-7}>0$、$K_{\rm crit}=5000<K$。[共存點](../src/model_v_equillibrium.m) 與 [Jacobian](../src/model_v_Jacobian.m) 的特徵值如下，鳥數採連續族群近似。

$$
\mathbf x^*\approx(1666.67,\ 3895.79,\ 4.4997,\ 0.50)^{\mathsf T},\qquad
\lambda\approx -0.5000,\ -0.3130,\ -0.0009003\pm0.002535i\quad(\text{日}^{-1}).
$$

**圖 1、2｜局部漸近穩定。** 四根實部皆負，共軛複根對應衰減振盪。濕度依 $m(t)=0.50-0.20e^{-t/2}$ 快速回穩。地表蚯蚓在第 210 日達峰值（約 4497 條），黑冠麻鷺在第 1635 日才達峰值（約 4.81 隻）。

[<img src="../image/3_1_Lambda_of_Jacobian.png" alt="圖 1　共存點特徵值" width="32%">](../image/3_1_Lambda_of_Jacobian.png) [<img src="../image/3_2_Submission_Time_Response.png" alt="圖 2　基準時間響應" width="54%">](../image/3_2_Submission_Time_Response.png)

**圖 3、4｜捕食飽和與相軌跡。** 單鳥攝食上限為 $b/h=50$ 條／日，地表有 $1/h=5000$ 條時達一半。右圖將四維解投影到兩個平面與三維空間。基準及另五組初值的軌跡皆向紅星靠近，支持局部收斂，尚無法據此推論全域穩定。

[<img src="../image/3_3_Submission_Holling_Type_II.png" alt="圖 3　單鳥捕食飽和" width="37%">](../image/3_3_Submission_Holling_Type_II.png) [<img src="../image/3_4_Model_V_Phase_Portrait.png" alt="圖 4　六組初值相軌跡" width="58%">](../image/3_4_Model_V_Phase_Portrait.png)

<div style="page-break-before: always"></div>

## 5　線性近似、族群收支與降雨響應

**圖 5、6｜線性近似與族群收支。** 同時調高 $x_s,y,m$ 並等比例調低 $x_u$。擾動 1%、5%、10% 時，線性與非線性解的最大差異都在 $x_s$，分別為平衡值的 **0.015%、0.392%、1.596%**。右圖中 $G-P$ 由正轉負，蚯蚓總數隨之由升轉降，最後 $G^*=P^*\approx56.25$ 條／日。

[<img src="../image/5_1_Model_V_Linear_Nonlinear.png" alt="圖 5　線性與非線性響應" width="40%">](../image/5_1_Model_V_Linear_Nonlinear.png) [<img src="../image/5_2_Model_V_Earthworm_Balance.png" alt="圖 6　地下淨生長與地表捕食" width="40%">](../image/5_2_Model_V_Earthworm_Balance.png)

**圖 7、8｜淨上移補足捕食損失。** 平衡時每天約有 389.58 條上移、333.33 條下移，淨上移 56.25 條，恰等於 $P^*$。地表占比 $x_s/N$ 從 16.67% 升至最高 32.03%，最後趨近 **29.96%**。此時總數 $N^*\approx5562.46$ 條，低於承載量，地下仍可持續補充蚯蚓。

[<img src="../image/5_3_Model_V_Migration_Flow.png" alt="圖 7　上下移流量" width="35%">](../image/5_3_Model_V_Migration_Flow.png) [<img src="../image/5_4_Model_V_Surface_Fraction.png" alt="圖 8　地表占比與蚯蚓總數" width="53%">](../image/5_4_Model_V_Surface_Fraction.png)

**圖 9｜降雨步階。** 從共存點出發，第 100 日將降雨由 5 提高至 5.25 mm／日。濕度升至 0.51，地表蚯蚓先增加，隨後跌至原平衡值以下約 5%，再振盪回原值。因 $x_s^*=c/(d-ch)$ 與降雨無關，長期改變的是地下蚯蚓與鳥量，新平衡分別下降 **2.69% 與 1.98%**。線性與非線性預測最大差距為 0.23 個百分點。

[<img src="../image/5_5_Model_V_Rainfall_Response.png" alt="圖 9　降雨步階響應" width="39%">](../image/5_5_Model_V_Rainfall_Response.png) [<img src="../image/5_6_Model_V_Rainfall_Bode.png" alt="圖 10　相對降雨的波德圖" width="40%">](../image/5_6_Model_V_Rainfall_Bode.png)

**圖 10｜波德圖（Bode）。** 以 $\Delta R/R_0$ 為輸入、$\Delta x_i/x_i^*$ 為輸出，四狀態的直流增益依序為 $0,-0.549,-0.401,0.400$，與步階的長期方向一致。地表與地下蚯蚓的增益皆在約 $0.00269$ rad／日達峰值，四個狀態對高頻降雨的反應都較弱。

**重現方式**　於專案根目錄執行 `run('src/main.m')`，降雨分析需 Control System Toolbox。圖 1–3 沿用現有檔案，詳見[繪圖與路徑說明](../log/6_1_Model_V_Handover.md)。[MATLAB 數值紀錄](../asset/5_2_Model_V_Analysis_Run.log) 可供比對，點圖可開啟原圖。
