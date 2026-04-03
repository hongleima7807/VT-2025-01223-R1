clc;
clear all;
close all;
tic;
%slCharacterEncoding('UTF-8')


%semilogy(...) ,y轴用10^n表示
%semilogx(...) ,x轴用10^n表示
%loglog(...) ,横纵轴都用


scInitMIEnv;



aF = [10^3, 10^4, 10^5];
omega = 2 * pi * f0;



dbPAn = -103;
PAn = fnDbToW(dbPAn, 1)/2000;

Kno = 1.38 * 10^(-23);
alogF = fnGetXArray(-5, 1, 20);
alogF = fnGetXArray(-5, -2, 20);
alogF = fnGetXArray(-4, 1, 20);
aVarrho = 10.^(alogF);

T0 = 298;
rsd = 60;
Psf = 5 / 450;
rth = 4.7748;

for ii=1:1:length(aF)
    f = aF(ii);
    for i = 1:1:length(aVarrho)
        Varrho = aVarrho(i);
        f0 = f;
        %f = f0
        if(f >= 10000)
            dummy = 0;
        end
        % kapa =  pi * mu1* acoil^4*N0^2/2;
        eddy = fnEddy(f, mu1, epsl,Varrho);
       % kapa = pi * mu1* acoil^4*N0^2/4;
        kapa = pi * mu1* acoils^2 * acoild^2*Ns * Nd/4;

        h0kapa2 =  fnHsd(kapa, f, f);
        Ksd = Psf * h0kapa2 / PAn;
        Jsd = 4;
        K = Ksd * Jsd;
        K1 = 1/eddy;
        lamX =(K*K1^6*(rth/(K*K1^6))^(5/6))/(3*rth);
        dsd1= lambertw(lamX);
        dsd = 3 * dsd1/K1;
        adsd(i) = dsd;
    end
    figure(1)
    % aF3db(1) = aF(1);
    % aF3db(2) = aF(length(aF));
    % snr3db = max(adbSnr)-3;
    % adbSnr3db(1) = snr3db;
    % adbSnr3db(2) = snr3db;
    % hHalfSnr = plot(aF3db,adbSnr3db,'m--');
    % hold on
    ii
    if ii == 1
        hPTn(ii) = semilogx(aVarrho, adsd, 'r-*', 'linewidth', 1.0)
    elseif ii==2
        hPTn(ii) = semilogx(aVarrho, adsd, 'b-^', 'linewidth', 1.0)
    elseif ii == 3
        hPTn(ii) = semilogx(aVarrho, adsd, 'm-o', 'linewidth', 1.0)
    elseif ii == 4
        hPTn(ii) = semilogx(aVarrho, adsd, 'k-v',  'linewidth', 1.0)
    else
        hPTn(ii) = semilogx(aVarrho, adsd, 'g-x', 'linewidth', 1.0)
    end
   
    hold on
    %hPTn = plot(aDiameter, adbPTn, 'r-')
    hold on
end

  legend([hPTn(1),  hPTn(2), hPTn(3)],...
        'f=1KHz',   'f=10KHz',  'f=100KHz' ...
        );


% text(2, 2, 'Resonance frequency','fontsize',  16 ,'fontname','Times new roman'  )
%legend([hBs], '');
ylabel('Distance (m)' )
xlabel('Conductivity \sigma_{u} (S/m)')
grid on
set(gca,'linewidth',0.5,'fontsize',  16 ,'fontname','Times new roman');
%    plot(FuX0ax(i), FuY0ay(i), 'r^')



