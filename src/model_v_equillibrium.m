function [xStar, lambda] = model_v_equillibrium(p)
    %% 3. 固定降雨下的共存平衡點與局部穩定性
    % 本組參數滿足 d>c*h 且 K>Kcrit，以下直接使用正共存解。
    mStar = p.m0+p.tau_m*p.k_R*p.R0;
    A = p.alpha0+p.K_alpha*mStar;
    B = p.beta/(1+p.k_beta*mStar);
    xsStar = p.c/(p.d-p.c*p.h);
    Q = xsStar+p.K*(A/p.alpha-1);
    xuStar = (-Q+sqrt(Q^2+4*B*p.K*xsStar/p.alpha))/2;
    yStar = p.d/(p.b*p.c)*(A*xuStar-B*xsStar);
    xStar = [xsStar; xuStar; yStar; mStar];
    J = model_v_Jacobian(xStar,p);
    lambda = eig(J);      % 特徵值實部皆為負時，平衡點局部漸近穩定
    disp('共存平衡點 [xs; xu; y; m]：'); disp(xStar);
    disp('Jacobian 特徵值（日^-1）：'); disp(lambda);

    figLambda = figure('Color','w','Position',[80 80 600 600]);
    scatter(real(lambda), imag(lambda), 200, 'red', 'x', DisplayName='Eigenvalue of Jacobian');
    ax = gca;
    ax.XAxisLocation = 'origin';
    ax.YAxisLocation = 'origin';
    grid on;
    legend(Location='southwest')

    projectRoot = fileparts(fileparts(fileparts(mfilename('fullpath'))));
    imageDir = fullfile(projectRoot,'image');
    if ~isfolder(imageDir), mkdir(imageDir); end
    exportgraphics(figLambda,fullfile(imageDir,'3_1_Lambda_of_Jacobian.png'),'Resolution',180);
end
