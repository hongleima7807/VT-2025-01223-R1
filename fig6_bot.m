clc;
clear all;
close all;
tic;
%slCharacterEncoding('UTF-8')


%semilogy(...) ,y轴用10^n表示
%semilogx(...) ,x轴用10^n表示
%loglog(...) ,横纵轴都用


scInitMIEnv;



aVarrho = [ 0.01,  0.01,      0.01,       0.01    0.01];
%aVarrho = [ 1.8*10^(-4), 0.001, 0.01, 0.3, 4.8];

aF =      [1000,          10000,    10000 * 10, 10000*100, 10000 * 1000 ];
%aN0 =       [24,      24,        15,      15,              15];




aMarkX(1) = 0.6;
aMarkX(2) = 0.6;
aMarkY(1) = 0;
aMarkY(2) = 500;

%aMark8X(1) = 4;
%aMark8X(2) = 4;

aMark8X(1) = 4^2 *6 * pi;
aMark8X(2) =4^2 *6 * pi;

aMark1X(1) = 4^2 * 6 * pi;
aMark1X(2) = 4^2 * 6 * pi;


pltDot1X = 4^2 *6 * pi;
pltDot1Y = 310;

pltDot4X = 4^2 *6 * pi;
pltDot4Y = 310;

dbPAn = -103;
PAn = fnDbToW(dbPAn, 1)/2000;

Kno = 1.38 * 10^(-23);

maxScoil = (16^2) * 7 * pi  
minScoil = (0.00^2)*1*pi

aScoil = fnGetXArray(minScoil, maxScoil, 25);

maxAcoil = 16;
minAcoil = 0.1;

aAcoils = fnGetXArray(minAcoil, maxAcoil, 25);
 

T0 = 298;
rsd = 60;
Psf = 5 / 450;
rth = 4.7748;



for ii=1:1:length(aF)
    f = aF(ii);
    Varrho = aVarrho(ii);
   % N0 = aN0(ii);
    for i = 1:1:length(aAcoils)
        f0 = f;
        %f = f0
       % acoils = aAcoil(i);
       scoils = aScoil(i);
       acoils = aAcoils(i);

        % kapa =  pi * mu1* acoil^4*N0^2/2;
        eddy = fnEddy(f, mu1, epsl,Varrho );
        eddyVlf = fnEddyVlf(f, mu1, epsl, Varrho);
        

        dbgkapa = pi * mu1* acoils^2 * acoild^2*Ns * Nd/4;
   
         dbgkapa = pi * mu1* 4^2 * acoild^2*7 * Nd/4;
       % kapa =   mu1 * scoils *  acoild^2 * Nd/4;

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
    aadsd(ii, :) = adsd; 
    figure(1)
    % aF3db(1) = aF(1);
    % aF3db(2) = aF(length(aF));
    % snr3db = max(adbSnr)-3;
    % adbSnr3db(1) = snr3db;
    % adbSnr3db(2) = snr3db;
    % hHalfSnr = plot(aF3db,adbSnr3db,'m--');
    % hold on
    ii
    if ii == 2
        hPTn(ii) = plot(aAcoils, adsd, 'r-*')
    elseif ii==1
        hPTn(ii) = plot(aAcoils, adsd, 'b-^')
    elseif ii == 3
        hPTn(ii) = plot(aAcoils, adsd, 'm-o')
    elseif ii == 4
        hPTn(ii) = plot(aAcoils, adsd, 'k-v')
    else
        hPTn(ii) = plot(aAcoils, adsd, 'g-x')
    end
   
    hold on
    %hPTn = plot(aDiameter, adbPTn, 'r-')
    hold on
end

 %plot(aMarkX, aMarkY, 'k--');
 hold on
% plot(aMark8X, aMarkY, 'k--');
 hold on
% plot(aMark1X, aMarkY, 'k--');
 hold on
 %plot(pltDot1X, pltDot1Y, 'r-*', 'MarkerSize', 19)
 hold on
% hptnExp= plot(pltDot4X, pltDot4Y, 'r-*' , 'MarkerSize', 19, 'LineWidth',2)
 hold on
  legend([hPTn(1),  hPTn(2), hPTn(3), hPTn(4), hPTn(5)],...
        'f=1KHz',   'f=10KHz',   ...
         'f=100KHz' , 'f=1MHz',  ...
       'f=10 MHz'); %'TTEC Experiment with f=1KHz'...
        


% text(2, 2, 'Resonance frequency','fontsize',  16 ,'fontname','Times new roman'  )
%legend([hBs], '');
ylabel('Effective MIC range (m)' )
xlabel('Aggregate area of the transmit coil (m^2)')
grid on
set(gca,'linewidth',0.5,'fontsize',  16 ,'fontname','Times new roman');
%    plot(FuX0ax(i), FuY0ay(i), 'r^')

save('dsdacoil.mat', 'aadsd', 'aAcoils');



