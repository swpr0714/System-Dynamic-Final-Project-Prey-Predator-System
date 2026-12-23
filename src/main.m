close all; clear; clc;

set(groot, 'defaultTextInterpreter', 'latex', 'defaultAxesTickLabelInterpreter', 'latex', 'defaultLegendInterpreter', 'latex');
set(groot, 'defaultAxesFontSize', 12, 'defaultTextFontSize', 12, 'defaultLegendFontSize', 11)
set(groot, 'defaultAxesToolbarVisible', 'off');

OUTPUT_DIR = "figures\";

projectRoot = pwd;
imageDir = fullfile(projectRoot,OUTPUT_DIR);
if ~isfolder(imageDir), mkdir(imageDir); end

%% 1. 正共存參數
p.alpha = 0.02;       % 地下蚯蚓自然成長率（日^-1）
p.K = 20000;          % 地表與地下共用的總承載量（蚯蚓數）
p.alpha0 = 0.02;      % 基礎上移率（日^-1）
p.K_alpha = 0.16;     % 濕度對上移率的影響係數（日^-1）
p.beta = 0.40;        % 基礎下移率（日^-1）
p.k_beta = 2;         % 濕度對下移率的影響係數（無因次）
p.b = 0.010;          % 捕食係數（鳥數^-1 日^-1）
p.d = 8e-7;           % 捕食對鳥類成長的貢獻係數（蚯蚓數^-1 日^-1）
p.c = 0.001;          % 黑冠麻鷺自然死亡率（日^-1）
p.h = 2e-4;           % 飽和係數（蚯蚓數^-1），不是處理時間
p.k_R = 0.020;        % 降雨至濕度的轉換係數（mm^-1）
p.m0 = 0.30;          % 無降雨時的基準濕度（無因次）
p.tau_m = 2;          % 濕度恢復時間常數（日）
p.R0 = 5;             % 固定降雨強度（mm/日）

rainfall = @(t) p.R0; % 外部降雨輸入；本次使用固定降雨

%% 計算模型與平衡點
x0 = [2000; 10000; 2; 0.30]; solve_time = (0:6000);
[t, X] = model_v_solve_ODE(solve_time, x0, p, rainfall);
[xStar, lambda] = model_v_equillibrium(p, imageDir); 

%% Simulation and plotting
% Time response
model_v_plot_time_response_saturation(t, X, p, xStar, imageDir); 

% Phase Portrait
[Xextra, x0extra] = model_v_plot_phase_portrait(t, X, p, rainfall, xStar, imageDir);

linearComparison = model_v_plot_linear_nonlinear(t, p, xStar, imageDir);

wormBalance = model_v_plot_earthworm_balance(t, X, p, imageDir);

migrationFlow = model_v_plot_migration_flow(t, X, p, imageDir);

surfaceFraction = model_v_plot_surface_fraction(t, X, p, xStar, imageDir);

rainfallAnalysis = model_v_plot_rainfall_response_bode(t, p, xStar, imageDir);

bifurcation = model_v_plot_transcritical_bifurcation(p, imageDir);
%%
% K-h Boundary
[hValues,KHvalues,Kexist] = study_model_v_hopf_boundary(p);
plot_hopf_boundary(p,hValues,KHvalues,Kexist,imageDir)
index = find(abs(hValues-p.h)<1e-12,1);
KH = KHvalues(index);

% Hopf Bifurcation
Kscan = [20000 26000 30000 32000 32500 33000 33500 34500 36000 38000];
[Kfine,eqFine,starH,Klc,lower,upper] = study_model_v_amplitude(p,Kscan,KH,350000);
plot_bifurcation_branches(KH,Kfine,eqFine,starH,Klc,lower,upper,imageDir)

% 2D Phase Portraits
Kcases = [20000 30000 36000];
[earlyTime,lateTime,early,late,stars] = study_model_v_trajectories(p,Kcases,220000);
study_model_v_phase_plots(p,Kcases,early,late,stars,imageDir)

% K=36000 Time response
k = find(Kcases==36000,1);
study_model_v_time_plot(p,Kcases(k),earlyTime,lateTime,early(k,:),late(k,:),stars(:,k),imageDir)

% Seasonal rainfall simulation
fprintf('Simulating seasonal rainfall for figures 5 and 6...\n')
seasonalCases = simulate_kaohsiung(p);
plot_seasonal_response(seasonalCases,imageDir)

% Poincaré 
plot_annual_poincare(seasonalCases{2},imageDir)

fprintf('Figures saved to %s\n',imageDir)
