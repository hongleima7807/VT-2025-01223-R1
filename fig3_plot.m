
clc;
clear all;
close all;
tic;

% .mat being from fig3_sim
load('freqdsd.mat'); % previous work
load('freqdsd1.mat'); % Datong experiment ......


line_style = {'-', '--', 'None', ':', '-.'};   
markers = {'o', 's', '^', 'd', '*', 'h'};% 圆圈、正方形、三角形、菱形、星号（可自定义）
colors = lines(6);   
disp_name = {'L1:\sigma=1.8E-4,\epsilon_r=1', 'L2:\sigma=1.8E-4,\epsilon_r=300', 'L3:\sigma=0.01,\epsilon_r=7', 'L4:\sigma=0.01,\epsilon_r=300', 'L5:\sigma=4.8,\epsilon_r=80', 'L6:\sigma=0.01,\epsilon_r=7, a_s=4,P_s=126', 'NFS', 'NFS (Ignoring permitivity \epsilon)', 'MFRES', 'Datong experimental ref.'};


text_disp = {'f_{0, L1}^*', 'f_{0, L2}^*', 'f_{0, L3}^*', 'f_{0, L4}^*', 'f_{0, L5}^*', 'f_{0, L6}^*' };

fntsize = 16;

len = size(aasavedsd, 1);
len1 = size(aasavedsd1, 1);
aadsd = aasavedsd(1:len-1, :);
aadsd(len, :) = aasavedsd1(len1, :);

aadsdVlf = aasavedsdVlf(1:len-1, :);
aadsdVlf(len, :) = aasavedsdVlf1(len1, :);

aadsdVlf0epsl = aasavedsdVlf0epsl(1:len-1, :);
aadsdVlf0epsl(len, :) = aasavedsdVlf0epsl1(len1, :);

aMarkNF_fsim = aasaveMarkNF_fSim(1:len-1, :);
aMarkNF_fsim(len, :) = aasaveMarkNF_fSim1(len1, :);
aMarkNFRangeSim = aasaveMarkNFRangeSim(1:len-1, :);
aMarkNFRangeSim(len, :) = aasaveMarkNFRangeSim1(len1, :);

aMarkFF_fsim = aasaveMarkFF_fSim(1:len-1, :);
aMarkFF_fsim(len, :) = aasaveMarkFF_fSim1(len1, :);
aMarkFFRangeSim = aasaveMarkFFRangeSim(1:len-1, :);
aMarkFFRangeSim(len, :) = aasaveMarkFFRangeSim1(len1, :);

aMarkFF_f = aasaveMarkFF_f(1:len-1, :);
aMarkFF_f(len, :) = aasaveMarkFF_f1(len1, :);
aMarkFFRange = aasaveMarkFFRange(1:len-1, :);
aMarkFFRange(len, :) = aasaveMarkFFRange1(len1, :);

af0_star = aasaveF0Star(1:len-1, 1);
af0_star(len) = aasaveF0Star1(len, 1);



aF = aasaveF(1,:);
mark_interval = 10;   
i1 = 1;
for(i = 1:1:len)
    
     if(i == 2) 
        dummy = 0;
     %   continue;
     end
     
    
     hPTn(i1) = semilogx(aF, aadsd(i1, :), ...
      'Color', colors(i1,:), ...
         'LineStyle', line_style{2}, ...
         'LineWidth', 1.2 ...
         );
       hold on
       hPTn(i1) = semilogx(aF, aadsd(i1, :), ...
      'Color', colors(i1,:), ...
         'LineStyle', line_style{3}, ...
         'LineWidth', 1.2, ...
         'Marker', markers{i1}, ...          % 实线分配第i个mark
         'MarkerSize', 6, ...               % 标记大小（可调整）
         'MarkerIndices', 1:mark_interval:length(aadsd(i1,:)) ...
         );
      hold on
      text(aMarkNF_fsim(i1, 1)+5, aMarkNFRangeSim(i1, 1)-40, 'NFU', 'FontSize', fntsize*1.0, 'Color', colors(i1,:))
      hold on
      semilogx(aMarkNF_fsim(i1,:), aMarkNFRangeSim(i1, :), ...
      'Color', colors(i1,:), ...
         'LineStyle', line_style{3}, ...
         'LineWidth', 5, ...
         'Marker', markers{i}, ...          % 实线分配第i个mark
         'MarkerSize', 6*2.2 ...               % 标记大小（可调整）
         );
      hold on
      text(aMarkFF_fsim(i1, 1)+5, aMarkFFRangeSim(i1, 1)-30, 'FFL', 'FontSize', fntsize*1.0, 'Color', colors(i1,:))
      hold on
      semilogx(aMarkFF_fsim(i1,:), aMarkFFRangeSim(i1, :), ...
      'Color', colors(i,:), ...
         'LineStyle', line_style{3}, ...
         'LineWidth', 5, ...
         'Marker', markers{i1}, ...          % 实线分配第i个mark
         'MarkerSize', 6*2.1 ...               % 标记大小（可调整）
         );
      hold on
      if(i == 1 || i == 2)
         text(aMarkFF_f(i1, 1)+10, aMarkFFRange(i1, 1)-20, 'FFL', 'FontSize', fntsize*1.0, 'Color', colors(i1,:))
         hold on
      end
      semilogx(aMarkFF_f(i1,:), aMarkFFRange(i1, :), ...
      'Color', colors(i1,:), ...
         'LineStyle', line_style{3}, ...
         'LineWidth', 5, ...
         'Marker', markers{i1}, ...          % 实线分配第i个mark
         'MarkerSize', 6*2.1 ...               % 标记大小（可调整）
         );
      hold on

     hPTnVlf(i1) = semilogx(aF, aadsdVlf(i1, :), ...
      'Color', colors(i1,:), ...
         'LineStyle', line_style{1}, ...
         'LineWidth', 1.2, ...
         'Marker', markers{i}, ...          % 实线分配第i个mark
         'MarkerSize', 6, ...               % 标记大小（可调整）
         'MarkerIndices', 1:mark_interval:length(aadsdVlf(i1,:)));
     hold on

      semilogx(aF, aadsdVlf0epsl(i1, :), ...
      'Color', colors(i1,:), ...
         'LineStyle', line_style{4}, ...
         'LineWidth', 2.2, ...
         'Marker', markers{i}, ...          % 实线分配第i个mark
         'MarkerSize', 6, ...               % 标记大小（可调整）
         'MarkerIndices', 1:mark_interval:length(aadsdVlf(i1,:)));
     hold on  

     if(i1 ~= 2)
       semilogx([af0_star(i1), af0_star(i1)], [0, 700], ...
        'Color', colors(i1,:), ...
         'LineStyle', line_style{5}, ...
         'LineWidth', 1.7);
       hold on  

       text(af0_star(i1), 720, text_disp{i}, 'FontSize', fntsize*1.0, 'Color', colors(i1,:))
     end


     i1 = i1 + 1;
end
grid on

 hPTn(i1+0)= semilogx([0,0],[1,1], 'k-', 'LineStyle', line_style{1})
 hPTn(i1+1)= semilogx([0,0],[1,1], 'k:', 'LineStyle', line_style{4}, 'LineWidth', 2.2 )
 hPTn(i1+2)=  semilogx([0,0],[1,1], 'k--', 'LineStyle', line_style{2})
hPTn(i1+3)= semilogx([1000,1000],[310,310], 'r*', 'LineWidth', 1, 'MarkerSize',15)

y1 = 230;
y2 = 310;

%text(1000, 310+5, 'Datong exp. ref.', 'FontSize', fntsize*1.0, 'Color', colors(i,:))

set(gca,'linewidth',0.5,'fontsize',  16 ,'fontname','Times new roman');
legend(hPTn, disp_name, 'Color','None', 'FontSize', fntsize/1.35);

xlim([10^0, 10^7]);
ylim([0, 700]);

ylabel('Effective MIC range(m)' )
xlabel('Resonance/central  frequency (Hz)')

