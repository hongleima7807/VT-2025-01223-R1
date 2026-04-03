function [ eddy ] = fnEddy( f, mu, epsl, cond )
%UNTITLED 此处显示有关此函数的摘要
%   此处显示详细说明
    w = 2 * pi * f;
    dummy = ((sqrt(1 + (cond^2)/(w^2 * epsl^2))-1 ));
    deltaDao = w * sqrt((mu * epsl/2)*(sqrt(1 + (cond^2)/(w^2 * epsl^2))-1 ));
    %deltaDao =  sqrt(mu * cond * pi * w);   %%% %%del me
    eddy = 1 / deltaDao;
end