function [fnm_Msd,dbg] = fnMsdMixField(fnm_mu, fnm_a_s, fnm_a_d, fnm_n_s, fnm_n_d, ...
    fnm_d, fnm_theta_s, fnm_theta_d, fnm_k0)
%FNMSDMIXFIELD 计算混合场下源与接收端之间的互感 M_sd
% 波兰命名法：所有变量前缀 fnm_，避免外部变量冲突
% 依赖函数：fnJsdMixField (计算 Jsd 项)
%
% 输入参数：
%   fnm_mu      - 介质磁导率 (H/m)
%   fnm_a_s      - 源天线半径 a_s (m)
%   fnm_a_d      - 接收天线半径 a_d (m)
%   fnm_n_s      - 源天线匝数 n_s
%   fnm_n_d      - 接收天线匝数 n_d
%   fnm_d        - 源与接收端之间的距离 d (m)
%   fnm_theta_s  - 源天线角度 θ_s (rad)
%   fnm_theta_d  - 接收天线角度 θ_d (rad)
%   fnm_k0       - 复波数 k0 (rad/m)，复数形式
%
% 输出参数：
%   fnm_Msd      - 混合场互感 M_sd (H)，复数标量/数组
%
% 公式对应：
%   M = (πμ a_s² a_d² n_s n_d) * (1/(4d³)) * Jsd * e^(-j k0 d)
%   其中 Jsd = 2cosθ_s cosθ_d(1+jk0d) + sinθ_s sinθ_d(1+jk0d-(k0d)²)
%
% 示例调用：
%   mu = 4*pi*1e-7; a_s=0.05; a_d=0.05; n_s=100; n_d=100; d=10;
%   theta_s=0; theta_d=0; k0 = 2.0944e-2 - 2.0922e-2j;
%   Msd = fnMsdMixField(mu, a_s, a_d, n_s, n_d, d, theta_s, theta_d, k0);

%% 1. 调用 fnJsdMixField 计算 Jsd 项（变量名映射为 fnj_ 前缀）
fnj_theta_s = fnm_theta_s;
fnj_theta_d = fnm_theta_d;
fnj_k0       = fnm_k0;
fnj_d        = fnm_d;
fnj_Jsd = fnJsdMixField(fnj_theta_s, fnj_theta_d, fnj_k0, fnj_d);
%fnj_Jsd = fnJsdNearField(fnj_theta_s, fnj_theta_d, fnj_k0, fnj_d);

%% 2. 计算公共系数与几何因子
% 公共系数 C = πμ a_s² a_d² n_s n_d
fnm_C = pi * fnm_mu * (fnm_a_s^2) * (fnm_a_d^2) * fnm_n_s * fnm_n_d;

% 几何衰减因子 1/(4d³)
fnm_geoFactor = 1 ./ (4 * fnm_d.^3);
%fnm_geoFactor = fnm_geoFactor * 0.25;
% 相位因子 e^(-j k0 d)
fnm_phaseFactor = exp(-1j * fnm_k0 * fnm_d);
%dbg = real(fnm_phaseFactor);

%dbg = imag(-1j * fnm_k0 * fnm_d);
dbg = -abs(-1j * fnm_k0 * fnm_d);

dbgreal = real(fnm_phaseFactor);
dbgimag = imag(fnm_phaseFactor);

dbg = real(fnm_phaseFactor);

%fnm_phaseFactor=dbgimag;

%% 3. 组合得到 M_sd
fnm_Msd = fnm_C .* fnm_geoFactor .* fnj_Jsd .* fnm_phaseFactor;

end