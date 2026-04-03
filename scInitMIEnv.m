
K = 1.38 * 1e-23;
T0 = 298;  % “Œ¬ 25∂»
T = 298;
c_bar =0.993;
alpha_cu = 3.9 * 1e-3;
x_ferro = 5e-4;
p_para  =   0;  %0.3;
p_ferro =  0;  % 0.1;

mu0 =4*pi*1e-7; %zheng kong
mu1 = mu0 * (1 +  (p_para * c_bar / T) + p_ferro * x_ferro );
eps0 =  8.854 *10^(-12);
epsl = 7 * eps0;
conductivity = 0.01;
R00 = 0.0166;
R0T = R00 * (1 + alpha_cu * (T - T0));

% %sc circuit
Ns = 15;  % the  windings of the coil
Nd = 30;

f0 = 10^4;
scPs = 5;


%Nd = 15;
%Ns = 15;

acoils = 0.6;% the radius of  coil
acoild = 0.4;% the radius of  coil



f0=10000;

%%%%%%%%   for other testbed
%scInitMIEnvDatong;



Rs= Ns * 2*pi*acoils * R0T;
Rd= Nd * 2*pi*acoild * R0T;

Ls = 0.5 * mu1 * pi * (Ns^2) * acoils;
Ld = 0.5 * mu1 * pi * (Nd^2) * acoild;

