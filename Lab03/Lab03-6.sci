clc;
clear;

// ================== CONVOLUTION FUNCTION ==================
function [yn, yorigin] = convolution(xn, xorigin, hn, horigin)
    xn = matrix(xn, 1, -1);
    hn = matrix(hn, 1, -1);

    yn = conv(xn, hn);

    yorigin = xorigin + horigin - 1;
endfunction


// ================== TEST ==================

xn = [1 -2 3 6];
xorigin = 3;

hn = [1 1];
horigin = 1;

[yn, yorigin] = convolution(xn, xorigin, hn, horigin);

disp("===== RESULT =====");
disp("yn = ");
disp(yn);

disp("yorigin = ");
disp(yorigin);


// ================== PLOT ==================
nx = 1:length(xn);
nh = 1:length(hn);
ny = 1:length(yn);

nx = nx - xorigin;
nh = nh - horigin;
ny = ny - yorigin;

figure(1);

// x(n)
subplot(3,1,1);
plot2d3(nx, xn); plot(nx, xn, 'r.');
title("Input signal x(n)");

// h(n)
subplot(3,1,2);
plot2d3(nh, hn); plot(nh, hn, 'g.');
title("System characteristic’s function h(n)");

// y(n)
subplot(3,1,3);
plot2d3(ny, yn); plot(ny, yn, 'b.');
title("Output signal y(n) = x(n) * h(n)");
