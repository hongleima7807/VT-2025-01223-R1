clc;
clear all;
close all;
tic;
%slCharacterEncoding('UTF-8')



other_coils_flag = 0;  %% When set to 0, the configuration is consistent with the previous work.
     % % When set to 1, the configuration is consistent with the Datong experiment.
     % % Note: When set to 1, the Datong experiment configuration script  should be included in scInitMIEnv.
if(other_coils_flag ~= 0)
    Datong_flag = 1;
end

scInitMIEnv;
init_epsl = epsl;


% L1-L6  L6 for Datong, and L1-L5 consistented with the previous work
 aVarrho = [ 0.01,    1.8*10^(-4),      0.01,    0.01,       4.8, 0.01]; %sigma
 aEpsr =    [      7,          300,              7,    300,        80,  7 ];
 aEps =    eps0.* aEpsr;
 aPs =     [       5,            5,             5,       5,         5,  scPs];

omega = 2 * pi * f0;


dbPAn = -103;
PAn = fnDbToW(dbPAn, 1)/2000;

Kno = 1.38 * 10^(-23);
aF = fnGetXArray(f0-450/2, f0+450/2, 200);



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





for i=1:1:1
    Varrho = aVarrho(i);
    Psf = aPs(i)/450;
    epsl1 = aEps(i);
    NF_f(1:2) = 0;
    NF_ii = 0;
  

    for ii = 1:1:length(aF)
        f = aF(ii);
        flc = f0;
        
        %f = f0
        if(f > 10000)
            dummy = 0;
        end

        if(ii == 96)
            dummy = 0;
        end    

        waveNumber =  fn_k0(2*pi*f, mu1, epsl1, Varrho);

        frakC = fnSqrtFrakCNoHof(mu1, acoils, acoild, Ns, Nd);
        [MnodNFC,dbgPhaseNFC] = fnMsdNearField(mu1, acoils, acoild, Ns, Nd, 1, thetas, thetad, waveNumber);
        dbgMnod = frakC;
        dbgImagk0 = imag(waveNumber);
       % Mnod = 2 * fnMI(1, f);
        hnod =  fnHsd(frakC, f, flc);
        hnodflc = fnHsd(frakC, flc, flc);
        Jsd = 1;
        gammas = Jsd * Psf * hnod / PAn;
        gammasflc =  Jsd * Psf * hnodflc / PAn;
        deltau = fnSkinDepth2(f, mu1, epsl1, Varrho);
        %deltau0epsl = fnSkinDepth2(f, mu1, 4.9407*10^-100, Varrho);
        deltauflc = fnSkinDepth2(flc, mu1, epsl1, Varrho);
       % deltau = fnEddy(f, mu1, epsl1, Varrho);   %%%%% delme 
        dbgGe = exp(-1/deltau);
        micRange = fnGetRange(deltau,gammas, rth );
        micRangeflc = fnGetRange(deltauflc,gammasflc, rth );
        aMicRange(ii) = micRange;

        [MNFC,dbgPhaseNFC] = fnMsdNearField(mu1, acoils, acoild, Ns, Nd, micRangeflc, thetas, thetad, waveNumber);
        %frakC = fnSqrtFrakCNoHof(mu1, acoils, acoild, Ns, Nd);
        eddy = fnEddy(f, mu1, epsl,Varrho );
         Mold = fnMI(micRangeflc, f)

         hsd =  fnHsd(MNFC, f, flc);
         hsdold =  fnHsd(Mold, f, flc)*4;
         ahsd(ii) = fnWToDb(hsd, 0);
         ahsdold(ii) = fnWToDb(hsdold, 0);

    end

    aNF_f = NF_f;
    figure(1)
    aNF_f;
    ii

yyaxis left;  % 激活左轴
   hPTn(1) = semilogx(aF, aMicRange, ...
      'b-*',  ...
         'LineWidth', 1.2, ...
         'MarkerSize', 6, ...               % 标记大小（可调整）
         'MarkerIndices', 1:5:length(aF));
     hold on  
  % ylim()
 semilogx([f0, f0], [100, 112], 'k-.');
 hold on
 text(f0-80, 101.0, 'Resonance frequency', 'FontSize', 16, 'FontName','Times new roman');
 hold on 
 text(f0-80, 102.0, '3-dB bandwidth (450 Hz)', 'FontSize', 16, 'FontName','Times new roman', 'Color','r');
 hold on

 ylabel('Effective MIC range (m)')
  yyaxis right;  % 激活左轴
  hPTn(2) = semilogx(aF, ahsd, ...
      'r--o',  ...
         'LineWidth', 1.2, ...
         'MarkerSize', 6, ...               % 标记大小（可调整）
         'MarkerIndices', 1:10:length(aF));
     hold on  
      hold on
   %   ylim ([-145, -135]);

  ylabel('Channel power gain (dB)' )

  % 
  % hPT(3) = semilogx(aF, ahsdold, ...
  %     'k--o',  ...
  %        'LineWidth', 1.2, ...
  %        'MarkerSize', 6, ...               % 标记大小（可调整）
  %        'MarkerIndices', 1:11:length(aF));
  %    hold on  
  %     hold on
     

end





legend([hPTn(1),  hPTn(2)], 'MIC range (left axis)', 'Carrier frequency (right axis)', 'color', 'None');
 
 

xlim([f0-250, f0+250]);

%ylim([0, 700]);
%  legend([hPTn(1),  hPTn(2), hPTn(3), hPTn(4), hPTn(5)],...
 %       '\sigma_{u}=1.8E-4(Atmosphere)',   '\sigma_{u}=0.001(Drinking water)',  '\sigma_{u}=0.01(Soil&rock)',  '\sigma_{u}=0.3', '\sigma_{u}=4.8(Sea water)', ...
  %      'fontname', 'fangsong_GB2312'...
   %   );
%legend('\fontname{Times New Roman}gg','\fontname{宋体}我是帅哥')


    % 'Not gnoring permitivity \epsilon', 'Ignoring permitivity\epsilon', .
  
% text(2, 2, 'Resonance frequency','fontsize',  16 ,'fontname','Times new roman'  )
%legend([hBs], '');


xlabel('Carrier Frequency (Hz)')
%ylabel('\fontname{fangsong_GB2312}最大距离 (m)' )
%xlabel('\fontname{fangsong_GB2312}工作频率 (Hz)')
grid on
set(gca,'linewidth',0.5,'fontsize',  16 ,'fontname','Times new roman');
%    plot(FuX0ax(i), FuY0ay(i), 'r^')



