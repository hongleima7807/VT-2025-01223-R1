function fns_scaled_b = fnScaleArray(fns_a, fns_b)
% FNSCALEARRAY 安全地将数组fns_b线性缩放到fns_a的数值区间[min(fns_a), max(fns_a)]
% 输入：
%   fns_a - 参考数组（任意维度，用于确定缩放区间）
%   fns_b - 待缩放数组（任意维度）
% 输出：
%   fns_scaled_b - 缩放后的数组，维度与fns_b一致；异常时返回与fns_b同维度的NaN数组
% 特性：
%   1. 无中断风险：所有异常场景返回默认值，不报错、不退出
%   2. 变量隔离：内部变量均以fns_为前缀，避免命名冲突
%   3. 全场景兼容：支持空数组、非数值、单值数组、二维/多维数组

    %% 1. 初始化默认输出（异常时返回同维度NaN，避免维度不匹配）
    fns_scaled_b = NaN(size(fns_b));

    %% 2. 全量异常兜底（按优先级排查，杜绝中断）
    % 排查1：输入非数值类型（如字符、单元格）
    if ~isnumeric(fns_a) || ~isnumeric(fns_b)
        warning('fnScaleArray:NonNumericInput', '输入fns_a/fns_b非数值类型，返回NaN数组');
        return;
    end

    % 排查2：输入为空数组
    if isempty(fns_a) || isempty(fns_b)
        warning('fnScaleArray:EmptyInput', '输入fns_a/fns_b为空数组，返回NaN数组');
        return;
    end

    %% 3. 计算核心参数（内部变量均加fns_前缀）
    % 展平数组取极值（适配任意维度，避免维度错误）
    fns_a_min = min(fns_a(:));
    fns_a_max = max(fns_a(:));
    fns_b_min = min(fns_b(:));
    fns_b_max = max(fns_b(:));

    %% 4. 特殊场景兜底（避免除以0、单值数组等）
    % 场景1：fns_a所有值相等（无有效区间）
    if abs(fns_a_max - fns_a_min) < eps % 浮点精度级相等
        fns_scaled_b = ones(size(fns_b)) * fns_a_min; % 全部缩放到fns_a的唯一值
        return;
    end

    % 场景2：fns_b所有值相等（无需缩放，直接映射到fns_a区间中点）
    if abs(fns_b_max - fns_b_min) < eps
        fns_scaled_b = ones(size(fns_b)) * (fns_a_min + fns_a_max) / 2;
        return;
    end

    %% 5. 正常线性缩放（核心逻辑，点运算适配任意维度）
    % 公式：scaled_b = a_min + (b - b_min) * (a_max - a_min) / (b_max - b_min)
    fns_a_range = fns_a_max - fns_a_min;    % fns_a区间长度
    fns_b_range = fns_b_max - fns_b_min;    % fns_b区间长度
    fns_b_norm = (fns_b - fns_b_min) ./ fns_b_range; % 归一化到[0,1]
    fns_scaled_b = fns_a_min + fns_b_norm .* fns_a_range; % 映射到fns_a区间

end