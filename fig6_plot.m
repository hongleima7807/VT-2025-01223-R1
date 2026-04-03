
%% NOTE: run fig6_bot.m first and then run fig6_top.m, don't clear varable, finally run this file.

%% 1. 变量维度适配（你的实际数据已在工作区）


load('dsdacoil.mat');

curve_total_number = size(aadsd, 1)


curve_idx_Psd = [1, 3, 5];
disp_name_Psd = {'D1:\sigma=1.8E-4, f=10^4', 'D2:\sigma=0.01, f=10^4', 'D3:\sigma=4.8, f=10^4'}
curve_idx_acoil = [1, 2, 4];
disp_name_acoil = {'S1:\sigma=0.01, f=10^3', 'S2:\sigma=0.01, f=10^4', 'S3:\sigma=0.01, f=10^6'}
curve_number = length(curve_idx_Psd);

fntsize = 14.4;

%% 2. 插值对齐：将aadsdPs(5×20)映射到aAcoils(1×251)的维度
% 核心：把20个功率点插值为251个点，匹配天线半径的横轴长度
aadsdPs_interp = zeros(size(aadsdPs,1), length(aAcoils)); % 初始化5×251的插值数组
for i = 1:size(aadsdPs,1) % 遍历5条曲线
    % 线性插值（extrap处理超出adbPs范围的aAcoils点，避免NaN）
    aadsdPs_interp(i,:) = interp1(adbPs, aadsdPs(i,:), aAcoils, 'linear', 'extrap');
end

adbPs_scaled = fnScaleArray(aAcoils, adbPs);

%% 3. 创建单图+主坐标轴（下横轴：天线半径）
figure('Color','w','Position',[100,100,1000,900]); % 加宽画布适配251个点
ax_bottom = gca; % 主坐标轴：下横轴+共享纵轴
hold(ax_bottom, 'on');
box(ax_bottom, 'on');


%% 5. 绘制10条曲线（5组×2）
% 1. 定义样式数组（提前在循环外定义，避免重复创建）
colors = lines(5);                  % 5种区分色（同组曲线同色）
line_style = {'-', '--'};           % 实线=天线半径，虚线=发射功率
% 定义标记数组（5种不同mark，实线/虚线各自用这5种，可重复）
markers = {'o', 's', '^', 'd', '*'};% 圆圈、正方形、三角形、菱形、星号（可自定义）
mark_interval = 1;                 % 标记显示间隔（251个点每10个显示一个，避免拥挤）


% 2. 循环绘制曲线（新增mark分配逻辑）
for i1 = 1:1:curve_number
    % 绘制下横轴实线曲线：分配第i个mark
    i = curve_idx_acoil(i1);
    plot(ax_bottom, aAcoils, aadsd(i,:), ...
         'Color', colors(i,:), ...
         'LineStyle', line_style{1}, ...
         'LineWidth', 1.2, ...
         'Marker', markers{i}, ...          % 实线分配第i个mark
         'MarkerSize', 6, ...               % 标记大小（可调整）
         'MarkerIndices', 1:mark_interval:length(aadsd(i,:)), ... % 间隔显示标记
         'DisplayName',  disp_name_acoil{i1});
    
     i = curve_idx_Psd(i1);
    % 绘制上横轴虚线曲线：分配第i个mark（与实线同mark，仅线型不同）
    plot(ax_bottom, adbPs_scaled, aadsdPs(i,:), ...
         'Color', colors(i,:), ...
         'LineStyle', line_style{2}, ...
         'LineWidth', 1.2, ...
         'Marker', markers{i}, ...          % 虚线分配第i个mark（与实线相同）
         'MarkerSize', 6, ... 
         'MarkerIndices', 1:mark_interval:length(aadsdPs(i,:)), ...
         'DisplayName',disp_name_Psd{i1});
end




%% 6. 配置下横轴+共享纵轴
xlabel(ax_bottom, 'Antenna radius (m, solid curves S1~S3)', 'FontSize', fntsize); % 下横轴标签
ylabel(ax_bottom, 'Effective MIC range (m)', 'FontSize', fntsize); % 共享纵轴标签
xlim(ax_bottom, [min(aAcoils), max(aAcoils)]); % 下横轴范围匹配天线半径
% 纵轴范围自动覆盖所有数据（避免曲线溢出）
ylim(ax_bottom, [0, max([aadsd(:); aadsdPs(:)])]);
grid(ax_bottom, 'on'); % 显示网格提升可读性
grid(ax_bottom, 'minor'); % 显示细网格（可选）
set(gca,'linewidth',0.5,'fontsize',  16 ,'fontname','Times new roman');

%% 7. 创建顶部横轴（发射功率，全版本兼容）
ax_top = axes('Position', ax_bottom.Position); % 克隆主坐标轴位置
hold(ax_top, 'on');
% 关键设置：透明背景+仅显示顶部横轴
ax_top.Color = 'none'; % 顶部轴透明，不遮挡下方曲线
ax_top.XAxisLocation = 'top'; % 横轴显示在顶部
ax_top.YAxisLocation = 'right'; % 纵轴对齐右侧（避免重叠）
ax_top.YTick = []; % 隐藏顶部轴的纵轴刻度

% 同步上下横轴范围+设置功率标签（间隔取样避免刻度拥挤）
ax_top.XLim = ax_bottom.XLim;
sample_idx = 1:25:length(aAcoils); % 251个点取10个左右刻度（避免拥挤）
%ax_top.XTick = aAcoils(sample_idx); 
ax_top.XTick = fnSparseArray(adbPs, 1); 

ax_top.XTickLabel = fnSparseArray(adbPs, 4);
xlabel(ax_top, 'Transmit PSD (dBm/450Hz, dashed curves D1~D3)', 'FontSize', fntsize); % 上横轴标签

set(gca,'linewidth',0.5,'fontsize',  16 ,'fontname','Times new roman');
% 针对双横轴的上轴（ax_top）单独设置：
%set(ax_top, 'XTickLabelFontSize', fntsize); 

%% 8. 优化学术样式
legend(ax_bottom, 'Location', 'best', 'FontSize', fntsize, 'Color','None'); % 图例（自动关联曲线）
%title('Communication Distance vs. Antenna Radius (Bottom) & Transmit Power (Top)', 'FontSize', fntsize);
linkaxes([ax_bottom, ax_top], 'x'); % 同步上下横轴缩放/平移（无错位）