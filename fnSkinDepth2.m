function fns_delta_u = fnSkinDepth2(fns_f, fns_mu, fns_epsilon, fns_sigma)
%FNSKINDTHICKNESS 计算有耗介质的趋肤深度 delta_u (通用精确公式)
% 所有变量添加前缀 fns_ (fnSkinDepth 的缩写)，避免与外部变量冲突
%
% 输入参数：
%   fns_f       - 工作频率 (Hz)
%   fns_mu      - 介质磁导率 (H/m)，真空为 4*pi*1e-7
%   fns_epsilon - 介质介电常数 (F/m)，真空为 8.854e-12
%   fns_sigma   - 介质电导率 (S/m)，如湿土 0.1，干燥土 1e-4，金属 5.8e7
%
% 输出参数：
%   fns_delta_u - 趋肤深度 (m)，定义为 delta_u = 1/alpha，其中 alpha 为衰减常数
%
% 公式对应：
%   delta_u = [ 2πf * sqrt( (μ ε / 2) * ( sqrt(1 + (σ/(2πf ε))² ) - 1 ) ) ]^(-1)
%
% 示例调用：
%   f = 1e6;          % 1 MHz
%   mu = 4*pi*1e-7;   % 磁导率
%   epsilon = 8.854e-12; % 介电常数
%   sigma = 0.1;      % 湿土电导率
%   delta_u = fnSkinDepth(f, mu, epsilon, sigma);

%% 1. 计算中间项：损耗角正切的分母 (2πf ε)
fns_omega_epsilon = 2 * pi * fns_f * fns_epsilon;

%% 2. 计算根号内的核心项 sqrt(1 + (σ/(2πf ε))²)
fns_term_sqrt = sqrt(1 + (fns_sigma / fns_omega_epsilon).^2);

%% 3. 计算衰减常数 α 的表达式
fns_alpha = 2 * pi * fns_f .* sqrt( (fns_mu .* fns_epsilon / 2) .* (fns_term_sqrt - 1) );

%% 4. 趋肤深度 δ_u = 1 / α
fns_delta_u = 1 ./ fns_alpha;

end