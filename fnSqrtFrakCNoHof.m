function fnf_C_sd = fnSqrtFrakCNoHof(fnf_mu, fnf_a_s, fnf_a_d, fnf_n_s, fnf_n_d)
% FNFRAKC 计算磁感应通信线圈耦合系数 C_sd（无间距d项）
% 输入参数:
%   fnf_a_s  - 发射线圈半径 (m)，前缀fnf_防变量冲突
%   fnf_a_d  - 接收线圈半径 (m)，前缀fnf_防变量冲突
%   fnf_n_s  - 发射线圈匝数，前缀fnf_防变量冲突
%   fnf_n_d  - 接收线圈匝数，前缀fnf_防变量冲突
% 输出参数:
%   fnf_C_sd - 耦合系数 C_sd，前缀fnf_防变量冲突

    % 严格匹配公式：C_sd = (π*a_s²*a_d²*n_s*n_d)² / 4
    % 所有变量均添加fnf_前缀，避免与工作区其他变量冲突
    fnf_numerator_term = pi * fnf_mu * fnf_a_s^2 * fnf_a_d^2 * fnf_n_s * fnf_n_d;
    fnf_C_sd = fnf_numerator_term / 2;

end