function  [MI]  = fnMI(rsd, f)
%UNTITLED3 Summary of this function goes here
%   Detailed explanation goes here
%0t,0r均为轴线（与轴平面的夹角）
%opt的第二位

%scfuncMIEnv;
scInitMIEnv
f = f;
f0 = f;
eddy = fnEddy(f, mu1, epsl,conductivity );
Mk = pi * mu1* acoils^2 * acoild^2 * Ns * Nd;
G = exp( -rsd/eddy);

% 完整的公式是 MI = G * pi * mu1 * pi*acoiltx^2 * pi * coilrx^2/(4*pi*rsd^3);
MI = G * Mk /(4*rsd^3); 
end

