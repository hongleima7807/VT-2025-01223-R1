function fnn_d = fnNFRange(fnn_f, fnn_mu, fnn_epsilon, fnn_sigma, type)
%FN_NF_RANGE 计算近场范围 d = 0.3 / beta (beta为相位常数)
%   输入参数:
%       fnn_f       - 工作频率 (Hz)
%       fnn_mu      - 介质磁导率 (H/m)
%       fnn_epsilon - 介质介电常数 (F/m)
%       fnn_sigma   - 介质电导率 (S/m)
%   输出参数:
%       fnn_d       - 近场范围 (m)

    % 计算角频率
    fnn_omega = 2 * pi * fnn_f;
    
    % 计算损耗角正切的分母项
    fnn_term_sigma_over_omega = fnn_sigma / fnn_omega;
    
    % 计算根号内的项 sqrt(epsilon^2 + (sigma/(2πf))^2)
    fnn_term_sqrt_inner = sqrt(fnn_epsilon^2 + fnn_term_sigma_over_omega^2);
    
    % 计算相位常数 beta
    fnn_beta = fnn_omega * sqrt( (fnn_mu / 2) * (fnn_epsilon + fnn_term_sqrt_inner) );
    
    % 计算近场范围 d = 0.3 / beta
    fnn_d = type ./ fnn_beta;
end