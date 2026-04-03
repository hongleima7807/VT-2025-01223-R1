clc;
clear all;
close all;
tic;
%slCharacterEncoding('UTF-8')


%semilogy(...) ,y轴用10^n表示
%semilogx(...) ,x轴用10^n表示
%loglog(...) ,横纵轴都用

other_coils_flag = 0;  %% When set to 0, the configuration is consistent with the previous work.
     % % When set to 1, the configuration is consistent with the Datong experiment.
     % % Note: When set to 1, the Datong experiment configuration script  should be included in scInitMIEnv.
if(other_coils_flag ~= 0)
    Datong_flag = 1;
end

scInitMIEnv;
init_epsl = epsl;


% L1-L6  L6 for Datong, and L1-L5 consistented with the previous work
 aVarrho = [ 1.8*10^(-4),    1.8*10^(-4),      0.01,    0.01,       4.8, 0.01]; %sigma
 aEpsr =    [      1,          300,              7,    300,        80,  7 ];
 aEps =    eps0.* aEpsr;
 aPs =     [       5,            5,             5,       5,         5,  scPs];

omega = 2 * pi * f0;


dbPAn = -103;
PAn = fnDbToW(dbPAn, 1)/2000;

Kno = 1.38 * 10^(-23);
alogF = fnGetXArray(0, 7, 200);
aF = 10.^(alogF);


T0 = 298;
rsd = 60;
Psf = 5 / 450;
rth = 4.7748;

if(other_coils_flag ~= 0)
 rth = 0.125 ; %Datong 0.25 pT sens, 2.0 pT noise
end
acoils

thetas=0;
thetad=0;

aDsdIn = fnGetXArray(1, 1700, 1700);

NFType = 0.1;
FFType = 10;

for i=1:1:length(aVarrho)
    Varrho = aVarrho(i);
    Psf = aPs(i)/450;
    epsl1 = aEps(i);
    NF_f(1:2) = 0;
    NF_ii = 0;
    record_NF_f_flag = 0;
    aMarkNFRangeSim(1:2) = 0; 
    aMarkNFRange(1:2) = 0;
    aMarkNF_f(1:2) = 0;
    aMarkNF_fSim(1:2) = 0;
    bFirstMarkNFRange = 0;
    bFirstMarkNFRangeSim = 0;

    aMarkFFRangeSim(1:2) = 0; 
    aMarkFFRange(1:2) = 0;
    aMarkFF_f(1:2) = 0;
    aMarkFF_fSim(1:2) = 0;
    bFirstMarkFFRange = 0;
    bFirstMarkFFRangeSim = 0;    



    for ii = 1:1:length(aF)
        f = aF(ii);
        f0 = f;
        %f = f0
        if(f > 10000)
            dummy = 0;
        end

        if(ii == 96)
            dummy = 0;
        end    
        waveNumber =  fn_k0(2*pi*f, mu1, epsl1, Varrho);
        NFRange = fnNFRange(f, mu1, epsl1, Varrho, NFType);
        FFRange =  fnNFRange(f, mu1, epsl1, Varrho, FFType);

        waveNumberNFC =  fn_k0(2*pi*f, mu1, 0, Varrho);
        [Mnod,dbgPhase] = fnMsdMixField(mu1, acoils, acoild, Ns, Nd, 1, thetas, thetad, waveNumber);
        frakC = fnSqrtFrakCNoHof(mu1, acoils, acoild, Ns, Nd);
    %    [MnodNFC,dbgPhaseNFC] = fnMsdMixField(mu1, acoils, acoild, Ns, Nd, 1, thetas, thetad, waveNumber);
        dbgMnod = frakC;
        dbgImagk0 = imag(waveNumber);
        hnod =  fnHsd(frakC, f, f);
        hnodnof = fnHsd(frakC,1, 1);
        Jsd = 1;
        gammas = Jsd * Psf * hnod / PAn;
        
        deltau = fnSkinDepth2(f, mu1, epsl1, Varrho);
        deltau0epsl = fnSkinDepth2(f, mu1, 4.9407*10^-100, Varrho);
        dbgGe = exp(-1/deltau);
        micRange = fnGetRange(deltau,gammas, rth );
        micRange0epsl = fnGetRange(deltau0epsl, gammas, rth);
        aMicRange(ii) = micRange;
        aMicRange0epsl(ii) = micRange0epsl;

        %  %% calculate f_star d_star
        snr_no_fd = Jsd * Psf * hnodnof / PAn;
        f_star = fnOptimalFreq(snr_no_fd, rth, mu1, Varrho);
 
      

        aFStar(ii) = f_star;
        fstarRange = fnGetRange(deltau,gammas, rth );

        aFStarDsd(ii) = micRange;

        
        dsdRslt = 0;
        found_flag = 0;
        for iii = 1:1:length(aDsdIn)
            dsd = aDsdIn(iii);
            
            if(dsd > 80)
                dummy = 0;
            end

            if(ii == 20)

               % [Msd,dbg] = fnMsdMixField(mu1, acoils, acoild, Ns, Nd, dsd, 0, 0, waveNumber);
               k0d = waveNumber*dsd;
               jk0d = -1j * k0d;
               dbg = exp(-1j * waveNumber*dsd);
               aDbg(iii) = abs(dbg);
               aDbgMsd(iii) = Msd;
               aDbgdsd(iii) = dsd;
               dbgSkin =  fnSkinDepth2(f, mu1, epsl1, Varrho);
               aDbgSkin(iii) = exp(-dsd/dbgSkin);
              
            end

            [Msd,dbg] = fnMsdMixField(mu1, acoils, acoild, Ns, Nd, dsd, thetas, thetad, waveNumber);
             dbgMsd = abs( Msd);
            hsd = fnHsd(Msd, f, f);
           Jsd = 1;  %here jsd=2 has included in fnMsdMixField
            hsd = Jsd^2 * abs(hsd);
            snrsd = Psf * hsd / PAn;
            if (snrsd < rth)
                dsdRslt = dsd;
                found_flag = 1;
                break;
            end
        end
        
        if(found_flag == 0)
            dsdRslt = 1/0;
        end
      
        NF_ii = NF_ii + 1;
        NF_f(NF_ii) = f;
        aNFRange(NF_ii) = NFRange;
        if(dsdRslt >= NFRange)
            if bFirstMarkNFRangeSim == 0
                aMarkNF_fSim(1:2) = f;
                aMarkNF_fSimRecorder(i) = f;
                aMarkNFRangeSim(1:2) = dsdRslt;
                aMarkNFRangeSimRecorder(i) = dsdRslt;
                bFirstMarkNFRangeSim = 1;
            end
        end
            %record_NF_f_flag = 1;

        if(micRange >= NFRange)
            if(bFirstMarkNFRange == 0)
                aMarkNF_f(1:2) = f;
                aMarkNFRange(1:2) = micRange;
                bFirstMarkNFRange = 1;
            end
        end
        
         
        if(dsdRslt >= FFRange)
            if bFirstMarkFFRangeSim == 0
                aMarkFF_fSim(1:2) = f;
                aMarkFF_fSimRecorder(i) = f;
                aMarkFFRangeSim(1:2) = dsdRslt;
                aMarkFFRangeSimRecorder(i) = dsdRslt;
                bFirstMarkFFRangeSim = 1;
            end
        end

        if(micRange >= FFRange)
            if(bFirstMarkFFRange == 0)
                aMarkFF_f(1:2) = f;
                aMarkFFRange(1:2) = micRange;
                bFirstMarkFFRange = 1;
            end
        end
        
         

        adsd(ii) = dsdRslt;

        if(ii == 20)
             if(i==3) 
                figure(23)
                semilogy(aDbgdsd, aDbg)
                hold on
               semilogy(aDbgdsd, aDbgSkin)
               hold on

             end
         end
    end

   
    %   aVarrho(i) = Varrho;

    aNF_f = NF_f;
    figure(1)
    aNF_f;
    ii
    
     adsdVlf = aMicRange;
     adsdVlf0epsl = aMicRange0epsl;

    % for first/second coil configurations
    if(other_coils_flag == 0)
        aasavedsd(i, :) = adsd;
        aasavedsdVlf(i, :) = aMicRange;
        aasavedsdVlf0epsl(i, :) = aMicRange0epsl;
        aasaveNF_f(i, :) = aNF_f;
        aasaveF(i, :) = aF;
        aasaveMarkNF_fSim(i, :) = aMarkNF_fSim;
        aasaveMarkNF_f(i, :) = aMarkNF_f;
        aasaveMarkNFRangeSim(i, :) = aMarkNFRangeSim;
        aasaveMarkNFRange(i, :) = aMarkNFRange;
        aasaveMarkFF_fSim(i, :) = aMarkFF_fSim;
        aasaveMarkFF_f(i, :) = aMarkFF_f;
        aasaveMarkFFRangeSim(i, :) = aMarkFFRangeSim;
        aasaveMarkFFRange(i, :) = aMarkFFRange;
        aasaveNFRange(i,:) =  aNFRange;
        aasaveF0Star(i, :) = aFStar;

       
    elseif(other_coils_flag == 1)
        aasavedsd1(i, :) = adsd;
        aasavedsdVlf1(i, :) = aMicRange;
         aasavedsdVlf0epsl1(i, :) = aMicRange0epsl;
        aasaveNF_f1(i, :) = aNF_f;
        aasaveF1(i, :) = aF;
        aasaveMarkNF_fSim1(i, :) = aMarkNF_fSim;
        aasaveMarkNF_f1(i, :) = aMarkNF_f;
        aasaveMarkNFRangeSim1(i, :) = aMarkNFRangeSim;
        aasaveMarkNFRange1(i, :) = aMarkNFRange;
        aasaveMarkFF_fSim1(i, :) = aMarkFF_fSim;
        aasaveMarkFF_f1(i, :) = aMarkFF_f;
        aasaveMarkFFRangeSim1(i, :) = aMarkFFRangeSim;
        aasaveMarkFFRange1(i, :) = aMarkFFRange;
        aasaveNFRange1(i,:) =  aNFRange;
        aasaveF0Star1(i,:) = aFStar;
    end


        semilogx([f_star, f_star], [600,600], 'r--*', 'linewidth', 2.2)
        hold on

    if i == 1
        hPTn(i) = semilogx(aF, adsd, 'r-*', 'linewidth', 1.2)
        hold on
       hPTnVlf(i) = semilogx(aF, adsdVlf, 'r--*', 'linewidth', 2.2)
       hold on 
        semilogx(aF, adsdVlf0epsl, 'r--*', 'linewidth', 2.2)
        hold on

    elseif i==2
        hPTn(i) = semilogx(aF, adsd, 'g-v', 'linewidth', 1.2)
        hold on
        hPTnVlf(i) = semilogx(aF, adsdVlf, 'g--v', 'linewidth', 2.2)
        hold on
        semilogx(aF, adsdVlf0epsl, 'r--*', 'linewidth', 2.2)
        hold on

    elseif i == 3
        hPTn(i) = semilogx(aF, adsd, 'b-^', 'linewidth', 1.2)
        hold on
       hPTnVlf(i) = semilogx(aF, adsdVlf, 'b--^', 'linewidth', 2.2)
       hold on 
       semilogx(aF, adsdVlf0epsl, 'r--*', 'linewidth', 2.2)
       hold on
    elseif i == 4
         hPTn(i) = semilogx(aF, adsd, 'm-o', 'linewidth', 1.2)
         hold on
          hPTnVlf(i) = semilogx(aF, adsdVlf, 'm--o', 'linewidth', 1.2)
    elseif i == 5
        hPTn(i) = semilogx(aF, adsd, 'k-x', 'linewidth', 1.2)
        hold on
        hPTnVlf(i) = semilogx(aF, adsdVlf, 'k--x', 'linewidth', 2.2)

    else 
       hPTn(i) = semilogx(aF, adsd, 'c-x', 'linewidth', 1.2)
       hold on 
       hPTnVlf(i) = semilogx(aF, adsdVlf, 'c--x', 'linewidth', 2.2)
    end
   
    hold on
    
   semilogx(aNF_f, aNFRange, ...
    '^', ...               % 三角形标记
    'Color', 'k', ...      % 黑色
    'MarkerFaceColor', 'k', ...% 实心填充（关键：实现黑色实心）
    'MarkerEdgeColor', 'k', ...% 边缘黑色（与填充色一致）
    'MarkerSize', 6, ...  % 点大小≈0.5cm（1cm≈28.35点，0.5cm=14点）
    'LineStyle', '-');  % 仅画点，无连线（标量必设）

   semilogx(aMarkNF_fSim, aMarkNFRangeSim, ...
    '^', ...               % 三角形标记
    'Color', 'k', ...      % 黑色
    'MarkerFaceColor', 'k', ...% 实心填充（关键：实现黑色实心）
    'MarkerEdgeColor', 'k', ...% 边缘黑色（与填充色一致）
    'MarkerSize', 20, ...  % 点大小≈0.5cm（1cm≈28.35点，0.5cm=14点）
    'LineStyle', '-');  % 仅画点，无连线（标量必设）

      semilogx(aMarkFF_fSim, aMarkFFRangeSim, ...
    '*', ...               % 三角形标记
    'Color', 'k', ...      % 黑色
    'MarkerFaceColor', 'k', ...% 实心填充（关键：实现黑色实心）
    'MarkerEdgeColor', 'k', ...% 边缘黑色（与填充色一致）
    'MarkerSize', 20, ...  % 点大小≈0.5cm（1cm≈28.35点，0.5cm=14点）
    'LineStyle', '-');  % 仅画点，无连线（标量必设）

    hold on



end

if(other_coils_flag == 0)
  save('freqdsd.mat', 'aasavedsd', 'aasavedsdVlf', 'aasaveNF_f', 'aasaveF', 'aasaveMarkNF_fSim', 'aasaveMarkNF_f','aasaveMarkNFRangeSim', ...
         'aasaveMarkNFRange',   'aasaveMarkFF_fSim', 'aasaveMarkFF_f','aasaveMarkFFRangeSim','aasaveMarkFFRange', 'aasaveNFRange', 'aasavedsdVlf0epsl', 'aasaveF0Star');
 elseif(other_coils_flag == 1)
  save('freqdsd1.mat', 'aasavedsd1', 'aasavedsdVlf1', 'aasaveNF_f1', 'aasaveF1', 'aasaveMarkNF_fSim1', 'aasaveMarkNF_f1', 'aasaveMarkNFRangeSim1', ...
       'aasaveMarkNFRange1',   'aasaveMarkFF_fSim1', 'aasaveMarkFF_f1', 'aasaveMarkFFRangeSim1','aasaveMarkFFRange1',  'aasaveNFRange1', 'aasavedsdVlf0epsl1', 'aasaveF0Star1');
end




 
 

xlim([10^0, 10^7]);
ylim([0, 700]);
%  legend([hPTn(1),  hPTn(2), hPTn(3), hPTn(4), hPTn(5)],...
 %       '\sigma_{u}=1.8E-4(Atmosphere)',   '\sigma_{u}=0.001(Drinking water)',  '\sigma_{u}=0.01(Soil&rock)',  '\sigma_{u}=0.3', '\sigma_{u}=4.8(Sea water)', ...
  %      'fontname', 'fangsong_GB2312'...
   %   );
%legend('\fontname{Times New Roman}gg','\fontname{宋体}我是帅哥')

  legend([hPTn(1),  hPTn(2), hPTn(3), hPTn(4), hPTn(5), hPTn(6)],...
      ['L1: \sigma=1.8E-4, ',  '\epsilon_r=', num2str(aEpsr(1), '%.0f,'), ' P_s=', num2str(aPs(1), '%.0f') ],  ...   
  ['L2: \sigma=1.8E-4, ', '\epsilon_r=', num2str(aEpsr(2), '%.0f,'), ' P_s=', num2str(aPs(2), '%.0f')  ], ...
   ['L3: \sigma=', num2str(aVarrho(3), '%1.2f, '), ' \epsilon_r=', num2str(aEpsr(3), '%.0f, '), ' P_s=', num2str(aPs(3), '%.0f') ], ...
     ['L4: \sigma=', num2str(aVarrho(4), '%1.2f, '), ' \epsilon_r=', num2str(aEpsr(4), '%.0f, '), ' P_s=', num2str(aPs(4), '%.0f') ], ...
      ['L5: \sigma=', num2str(aVarrho(5), '%1.2f, '), ' \epsilon_r=', num2str(aEpsr(5), '%.0f, '), ' P_s=', num2str(aPs(5), '%.0f') ], ...
       ['L6: \sigma=', num2str(aVarrho(6), '%1.2f, '),  ' \epsilon_r=', num2str(aEpsr(6), '%.0f, '), ' P_s=2.5k'  ], 'color', 'none');
  


ylabel('Effective MIC range(m)' )
xlabel('Carrier Frequency (Hz)')
%ylabel('\fontname{fangsong_GB2312}最大距离 (m)' )
%xlabel('\fontname{fangsong_GB2312}工作频率 (Hz)')
grid on
set(gca,'linewidth',0.5,'fontsize',  16 ,'fontname','Times new roman');
%    plot(FuX0ax(i), FuY0ay(i), 'r^')



