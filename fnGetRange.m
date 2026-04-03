function fng_d = fnGetRange(fng_delta_u, fng_Upsilon_s, fng_Upsilon_th)
%FNGETRANGE 基于朗伯W函数计算距离d
%   输入参数 (波兰命名法，前缀fng_):
%       fng_delta_u   - 趋肤深度 (m)
%       fng_Upsilon_s - 源接收功率比 (无量纲)
%       fng_Upsilon_th- 阈值功率比 (无量纲)
%   输出参数:
%       fng_d         - 计算得到的距离 (m)
%
%   公式:
%       d = 3*delta_u * W( (1/(3*delta_u)) * (sqrt(Upsilon_s/Upsilon_th))^(1/3) )

    % 1. 计算功率比开方: sqrt(Upsilon_s / Upsilon_th)
    fng_sqrt_ratio = sqrt(fng_Upsilon_s / fng_Upsilon_th);
    
    % 2. 计算1/3次幂: (sqrt(...))^(1/3)
    fng_ratio_pow = fng_sqrt_ratio^(1/3);
    
    % 3. 计算朗伯W函数的输入参数 z
    fng_z = (1 / (3 * fng_delta_u)) * fng_ratio_pow;
    
    % 4. 调用朗伯W函数 (主分支 W_0，默认输入为正实数)
    %    MATLAB 内置 lambertw(x) 返回主分支实部
    fng_W = lambertw(fng_z);
    
    % 5. 最终计算距离d
    fng_d = 3 * fng_delta_u * fng_W;
end