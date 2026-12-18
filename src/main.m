close all; clear; clc;

set(groot, 'defaultTextInterpreter', 'latex', 'defaultAxesTickLabelInterpreter', 'latex', 'defaultLegendInterpreter', 'latex');
set(groot, 'defaultAxesFontSize', 12, 'defaultTextFontSize', 12, 'defaultLegendFontSize', 11)
set(groot, 'defaultAxesToolbarVisible', 'off');

CASE = 'stable';
% CASE = 'limitCycle';

if strcmp(CASE, 'stable')
    OUTPUT_DIR = "..\image\stable";
else
    OUTPUT_DIR = "..\image\limit_cycle";
end

projectRoot = pwd;
imageDir = fullfile(projectRoot,OUTPUT_DIR);
if ~isfolder(imageDir), mkdir(imageDir); end

%% 1. 正共存參數
p.alpha = 0.02;       % 地下蚯蚓自然成長率（日^-1）

if strcmp(CASE, 'stable')
    p.K = 20000;      % 地表與地下共用的總承載量（蚯蚓數）
else
    p.K = 36000;      % 地表與地下共用的總承載量（蚯蚓數）
end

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

%%
% 計算模型
x0 = [2000; 10000; 2; 0.30]; solve_time = (0:6000);
[t, X] = model_v_solve_ODE(solve_time, x0, p, rainfall);

% 計算平衡點
[xStar, lambda] = model_v_equillibrium(p, imageDir); 
%%
% 繪製正共存時間模擬
model_v_plot_time_response_saturation(t, X, p, xStar, imageDir); 

% 繪製相軌跡，另加入五組初值的完整四維模擬（向量場保留註解）
[Xextra, x0extra] = model_v_plot_phase_portrait(t, X, p, rainfall, xStar, imageDir);

linearComparison = model_v_plot_linear_nonlinear(t, p, xStar, imageDir);

wormBalance = model_v_plot_earthworm_balance(t, X, p, imageDir);

migrationFlow = model_v_plot_migration_flow(t, X, p, imageDir);

surfaceFraction = model_v_plot_surface_fraction(t, X, p, xStar, imageDir);
%%
rainfallAnalysis = model_v_plot_rainfall_response_bode(t, p, xStar, imageDir);

%% 固定降雨與其餘參數，只改變總承載量 K
bifurcation = model_v_plot_transcritical_bifurcation(p, imageDir);

%%
close all;
