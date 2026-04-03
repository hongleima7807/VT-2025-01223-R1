function fno_f0_star = fnOptimalFreq(fno_Upsilon_f_star, fno_Upsilon_th, fno_mu, fno_sigma)
% FNOOPTIMALFREQ 计算磁感应通信最优工作频率 f0*
% 输入参数（均以fno_为前缀，避免命名冲突）：
%   fno_Upsilon_f_star  :  场相关信噪比项 Υ_{\setminus f}^* (无量纲)
%   fno_Upsilon_th      :  接收信噪比阈值 Υ_{\rm th} (无量纲, 典型值≈4.778对应BER=1e-3)
%   fno_mu              :  介质磁导率 μ (H/m, 自由空间μ0=4π×10^-7 H/m)
%   fno_sigma           :  介质电导率 σ (S/m)
% 输出：
%   fno_f0_star         :  最优频率 f0* (Hz)

    % 公式常数项 2^(6/5) * e^(4/5)
    fno_const = 2^(6/5) * exp(4/5);
    
    % 信噪比项 (Υ_f* / Υ_th)^(-1/5)
    fno_snr_term = (fno_Upsilon_f_star / fno_Upsilon_th) ^ (-1/5);
    
    % 介质参数项 (πμσ)^(-3/5)
    fno_media_term = (pi * fno_mu * fno_sigma) ^ (-3/5);
    
    % 计算最优频率
    fno_f0_star = fno_const * fno_snr_term * fno_media_term;
end