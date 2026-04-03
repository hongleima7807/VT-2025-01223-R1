function [fns_sparse_a] = fnSparseArray(fns_a, fns_n)
% fnSparse 对数组进行等间隔稀疏采样（每fns_n个元素保留1个）
% 输入参数：
%   fns_a       - 输入数组（一维/二维，支持数值、字符、元胞等类型）
%   fns_n       - 稀疏比例分母（正整数，每fns_n个元素保留1个）
% 输出参数：
%   fns_sparse_a - 稀疏后的数组
%
% 示例：
%   fns_a = 1:10;
%   fns_sparse_a = fnSparse(fns_a, 2); % 每2个保留1个，输出 [1,3,5,7,9]
%   fns_sparse_a = fnSparse(fns_a, 3); % 每3个保留1个，输出 [1,4,7,10]

    % ========== 输入合法性检查（全变量带fns_前缀） ==========
    % 检查fns_n是否为正整数
    if ~isscalar(fns_n) || ~isnumeric(fns_n) || fns_n <= 0 || mod(fns_n,1) ~= 0
        error('参数fns_n必须是正整数！当前输入fns_n = %s', num2str(fns_n));
    end
    
    % 检查输入数组fns_a是否为空
    if isempty(fns_a)
        fns_sparse_a = [];
        warning('输入数组fns_a为空，输出空数组');
        return;
    end
    
    % ========== 核心稀疏逻辑（全变量带fns_前缀） ==========
    % 步骤1：获取数组长度（一维取length，二维按列稀疏）
    fns_len = length(fns_a);
    
    % 步骤2：生成等间隔索引（从1开始，步长fns_n，到数组末尾）
    fns_idx = 1:fns_n:fns_len;
    
    % 步骤3：按索引采样（适配行/列数组、二维数组）
    if isrow(fns_a)       % 行数组
        fns_sparse_a = fns_a(fns_idx);
    else                  % 列数组/二维数组（按列稀疏）
        fns_sparse_a = fns_a(fns_idx, :);
    end

end