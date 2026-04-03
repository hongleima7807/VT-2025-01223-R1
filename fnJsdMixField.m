function fnj_Jsd = fnJsdMixField(fnj_theta_s, fnj_theta_d, fnj_k0, fnj_d)
%FNJSDMIXFIELD 计算混合场下的Jsd项（电磁互感核心项）
% 波兰命名法：所有变量前缀 fnj_，避免外部变量冲突
%
% 输入参数：
%   fnj_theta_s  - 发射端角度θ_s (rad)，如0、pi/2（需用弧度制）
%   fnj_theta_d  - 接收端角度θ_d (rad)，如0、pi/2（需用弧度制）
%   fnj_k0       - 复波数k0 (rad/m)，复数形式（如β - jα）
%   fnj_d        - 传播距离d (m)，标量（d>0）
%
% 输出参数：
%   fnj_Jsd      - 混合场Jsd项计算结果，复数标量
%
% 公式对应：
%   Jsd = 2cosθ_s cosθ_d(1+jk0d) + sinθ_s sinθ_d(1+jk0d-(k0d)^2)
%
% 示例调用：
%   theta_s = 0; theta_d = 0; k0 = 2.0944e-2 - 2.0922e-2j; d = 10;
%   Jsd = fnJsdMixField(theta_s, theta_d, k0, d);

%% 核心计算逻辑
% 计算k0*d项（复数值）
fnj_k0d = fnj_k0 * fnj_d;

% 分项计算
fnj_term1 = 2 * cos(fnj_theta_s) * cos(fnj_theta_d) .* (1 + 1j * fnj_k0d);  % 余弦项
fnj_term2 = sin(fnj_theta_s) * sin(fnj_theta_d) .* (1 + 1j * fnj_k0d - fnj_k0d^2);  % 正弦项

% 合并得到Jsd
fnj_Jsd = fnj_term1 + fnj_term2;

end