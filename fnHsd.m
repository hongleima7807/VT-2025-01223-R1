function [ rslt ] = fnHsd(Msd, f, flc )
%UNTITLED2 此处显示有关此函数的摘要
%   此处显示详细说明
scInitMIEnv;
f0 = flc;
f=f;
RLd = Rd;
RLs = Rs;
omega0 = 2*pi*f0;
Cs = 1/((omega0^2)*Ls);
Cd = 1/((omega0^2)*Ld);
Zlcs = complex(0,2 * pi * f * Ls) + 1 / complex(0,2 * pi * f * Cs);
Zlcd = complex(0,2 * pi * f * Ld) + 1 / complex(0,2 * pi * f * Cd);
Ztx = Zlcs + Rs + RLs ;
Zrx = Zlcd + Rd + RLs;
rslt = RLd * abs(((2 * pi * f)^2 * abs(Msd)^2 )/( Zrx^2 * Ztx));

end

