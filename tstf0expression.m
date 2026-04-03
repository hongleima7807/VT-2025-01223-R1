clc;
clear all;
close all;
tic;

e2 = 2^(6/5) * exp(4/5)

scInitMIEnv;

Upsilon_th = 4.778;



%Upsilon_star_backslash_f = 12/100; 

Upsilon_star_backslash_f = fnGetXArray(12/1000, 1000*12/1000, 20);


2^(6/5) * exp(4/5)

mu_u = mu1;
sigma = 0.01;

f0_star = 2^(6/5) * exp(4/5) * ((Upsilon_star_backslash_f / Upsilon_th).^(1/3) .* pi .* mu_u .* sigma).^(-3/5)


delta_u= 1./ sqrt(pi .* mu_u .* sigma .* f0_star);
f0_star2 = 129.2 .* delta_u.^3 ./ sqrt( Upsilon_star_backslash_f );

f0_star3 = 2^(6/5) * exp(4/5) .* (Upsilon_star_backslash_f ./ Upsilon_th).^(-1/5) .* (pi*mu1*sigma).^(-3/5);

f0_star4 =6.990770126 * nthroot( 1 ./ (Upsilon_star_backslash_f .* (pi*mu1*sigma).^3), 5 );

plot(Upsilon_star_backslash_f, f0_star, 'r-*')
hold on 
plot(Upsilon_star_backslash_f, f0_star2, 'b:s');
hold on
plot(Upsilon_star_backslash_f, f0_star3, 'm--o');
hold on
plot(Upsilon_star_backslash_f, f0_star4, 'g--d');
hold on


grid on