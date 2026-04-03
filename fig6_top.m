clc;
clear all;
close all;
tic;
%slCharacterEncoding('UTF-8')


%semilogy(...) ,y轴用10^n表示
%semilogx(...) ,x轴用10^n表示
%loglog(...) ,横纵轴都用


scInitMIEnv;



aVarrho = [ 1*10^(-3), 0.01, 0.3, 4.8];

aVarrho = [ 1.8*10^(-4), 0.001, 0.01, 0.3, 4.8];
omega = 2 * pi * f0;


dbPAn = -103;
PAn = fnDbToW(dbPAn, 1)/2000;
 
Kno = 1.38 * 10^(-23);
adbPs = fnGetXArray(0,60, 25);

pltMaxdsd = -10^20;
pltMindsd = 10^20;
T0 = 298;

rth = 4.7748;
%acoil;
for ii=1:1:length(aVarrho)
 %  f = aF(ii);
    f = f0;
    Varrho = aVarrho(ii);
   % acoil = aAcoil(ii);
  %  acoil = 0.6;
   % N0 = aIota(ii);
    N0 = 15;
    for i = 1:1:length(adbPs);
        f0 = f;
        Ps = fnDbToW(adbPs(i),1);
        Psf = Ps /450;
        %f = f0
        if(f >= 10000)
            dummy = 0;
        end
        if(Ps > 5)
            dummy = 0;
        end
        % kapa =  pi * mu1* acoil^4*N0^2/2;
        eddy = fnEddy(f, mu1, epsl,Varrho );
        eddyVlf = fnEddyVlf(f, mu1, epsl, Varrho);
        

        kapa = pi * mu1* acoils^2 * acoild^2*Ns * Nd/4;
        h0kapa2 =  fnHsd(kapa, f, f);
        Ksd = Psf * h0kapa2 / PAn;
        Jsd = 4;
        K = Ksd * Jsd;
        K1 = 1/eddy;
        K1Vlf = 1 / eddyVlf;

        if(K1 == 0)
            dummy=0;
        else    
          lamX =(K*K1^6*(rth/(K*K1^6))^(5/6))/(3*rth);
        end  
        
        if(K1Vlf == 0)
            dummy=0;
        else    
          lamXVlf =(K*K1Vlf^6*(rth/(K*K1Vlf^6))^(5/6))/(3*rth);
        end  
        
        if(K1 ~= 0)
           dsd1= lambertw(lamX);
           dsd = 3 * dsd1/K1;
        else
           dsd = (f^(1/3) * K^(1/6) * (2 * 3.14159)^(1/3))/rth^(1/6);
        end
        
        if(K1Vlf ~= 0)
           dsd1Vlf= lambertw(lamXVlf);
           dsdVlf = 3 * dsd1Vlf/K1Vlf;
        else
           dsdVlf = (f^(1/3) * K^(1/6) * (2 * 3.14159)^(1/3))/rth^(1/6);
        end

        adsd(i) = dsd;
        adsdVlf(i) = dsdVlf;
    end

    aadsdPs(ii, :) = adsd;
    figure(1)
    % aF3db(1) = aF(1);
    % aF3db(2) = aF(length(aF));
    % snr3db = max(adbSnr)-3;
    % adbSnr3db(1) = snr3db;
    % adbSnr3db(2) = snr3db;
    % hHalfSnr = plot(aF3db,adbSnr3db,'m--');
    % hold on
    ii
    if ii == 3
        hPTn(ii) = plot(adbPs, adsd, 'r-*')
    elseif ii==2
        hPTn(ii) = plot(adbPs, adsd, 'b-^')
    elseif ii == 1
        hPTn(ii) = plot(adbPs, adsd, 'm-o')
    elseif ii == 4
        hPTn(ii) = plot(adbPs, adsd, 'k-v')
    elseif ii == 5
        hPTn(ii) = plot(adbPs, adsd, 'g-x', 'linewidth',2)
    elseif ii == 6
        hPTn(ii) = plot(adbPs, adsd, 'r--*','linewidth',2)
    elseif ii==7
        hPTn(ii) = plot(adbPs, adsd, 'b--^','linewidth',2)
    elseif ii == 8
        hPTn(ii) = plot(adbPs, adsd, 'm--o','linewidth',2)
    elseif ii == 9
        hPTn(ii) = plot(adbPs, adsd, 'k--v','linewidth',2)
    elseif ii == 10
        hPTn(ii) = plot(adbPs, adsd, 'g--x', 'linewidth',4)
    end
   
    
    
    hold on
    %hPTn = plot(aDiameter, adbPTn, 'r-')
    hold on
end

aPs5WX(1) = fnWToDb(5,1);
aPs5WX(2) = fnWToDb(5,1);
aPs5WY(1) = 0;
aPs5WY(2) = pltMaxdsd;
%plot(aPs5WX, aPs5WY, 'k--');

  legend([hPTn(1),  hPTn(2), hPTn(3), hPTn(4), hPTn(5)],...
      ['\sigma_{u}=1.8E-4', '(Atmosphere)' ],  ...   
  ['\sigma_{u}=', num2str(aVarrho(2), '%1.3f'),'(Drinking Water)' ], ...
   ['\sigma_{u}=', num2str(aVarrho(3), '%1.3f'),'(Dry Soil/Rock)' ], ...
     ['\sigma_{u}=', num2str(aVarrho(4), '%1.3f'), '(Wet Soil/Rock)' ], ...
       ['\sigma_{u}=', num2str(aVarrho(5), '%1.3f'),'(Sea Water)' ]);

 %text(2, 2, 'Resonance frequency','fontsize',  16 ,'fontname','Times new roman'  )
%legend([hBs], '');
ylabel('Effective MIC range (m)' )
xlabel('Transmit PSD(dBm/450Hz)')
grid on
set(gca,'linewidth',0.5,'fontsize',  16 ,'fontname','Times new roman');
%    plot(FuX0ax(i), FuY0ay(i), 'r^')



