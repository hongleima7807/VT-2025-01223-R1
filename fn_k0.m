function [fnk0_k0,  fnk0_abs_k0, fnk0_Re_k0, fnk0_Im_k0] = fn_k0(fnk0_omega, fnk0_mu_u, fnk0_epsilon_u, fnk0_sigma_u)
%CALC_fnk0_K0 计算有耗介质中的复波数k0及其实部、虚部、模值
% 波兰命名法：变量前缀fnk0_，避免与外部变量冲突
%
% 输入参数：
%   fnk0_omega    - 角频率 (rad/s)，如 2*pi*f（f为频率Hz）
%   fnk0_mu_u     - 介质磁导率 (H/m)，如真空4*pi*1e-7
%   fnk0_epsilon_u- 介质介电常数 (F/m)，如真空8.854e-12
%   fnk0_sigma_u  - 介质电导率 (S/m)，如湿土0.1、干燥土1e-4
%
% 输出参数：
%   fnk0_k0       - 复波数k0（复数形式，k0=Re_k0 - j*Im_k0）
%   fnk0_Re_k0    - k0的实部（相位常数β，rad/m）
%   fnk0_Im_k0    - k0的虚部绝对值（衰减常数α，Np/m）
%   fnk0_abs_k0   - k0的模值（|k0|，rad/m）
%
% 示例调用：
%   omega = 2*pi*1e6; mu_u = 4*pi*1e-7; epsilon_u = 8.854e-12; sigma_u = 0.1;
%   [k0, Re_k0, Im_k0, abs_k0] = calc_fnk0_k0(omega, mu_u, epsilon_u, sigma_u);

%% 核心计算逻辑
% 复波数 k0
fnk0_k0 = fnk0_omega * sqrt(fnk0_mu_u * (fnk0_epsilon_u - 1j * fnk0_sigma_u / fnk0_omega));

% 实部（相位常数 β）
fnk0_Re_k0 = fnk0_omega * sqrt(fnk0_mu_u) * sqrt( (sqrt(fnk0_epsilon_u^2 + (fnk0_sigma_u/fnk0_omega)^2) + fnk0_epsilon_u) / 2 );

% 虚部（衰减常数 α，注意：k0=Re_k0 - j*Im_k0，因此Im_k0为正）
fnk0_Im_k0 = fnk0_omega * sqrt(fnk0_mu_u) * sqrt( (sqrt(fnk0_epsilon_u^2 + (fnk0_sigma_u/fnk0_omega)^2) - fnk0_epsilon_u) / 2 );

% 模（|k0|）
fnk0_abs_k0 = fnk0_omega * sqrt(fnk0_mu_u) * (fnk0_epsilon_u^2 + (fnk0_sigma_u/fnk0_omega)^2)^(1/4);

end