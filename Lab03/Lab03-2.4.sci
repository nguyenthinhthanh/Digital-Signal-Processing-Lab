clc;
clear;

// ================== DEFINE x(n) ==================
// x(n) = {2,3,↑4,5,6} → n = -2,-1,0,1,2

n = -2:2;
x = [2 3 4 5 6];

// ================== FUNCTION get_x ==================
function y = get_x(k, n, x)
    idx = find(n == k);
    if idx <> [] then
        y = x(idx);
    else
        y = 0;
    end
endfunction

// ================== COMPUTE EVEN & ODD ==================
n_all = -3:3;

xe = zeros(n_all);
xo = zeros(n_all);

for i=1:length(n_all)
    xe(i) = (get_x(n_all(i),n,x) + get_x(-n_all(i),n,x)) / 2;
    xo(i) = (get_x(n_all(i),n,x) - get_x(-n_all(i),n,x)) / 2;
end

// ================== CHECK ==================
x_reconstruct = xe + xo;

// ================== DISPLAY ==================
disp("x(n):");
disp(x);

disp("xe(n):");
disp(xe);

disp("xo(n):");
disp(xo);

disp("xe + xo:");
disp(x_reconstruct);

// ================== PLOT ==================
figure(1);

// x(n)
subplot(3,1,1);
plot2d3(n, x);
xtitle("x(n)", "n", "");

// xe(n)
subplot(3,1,2);
plot2d3(n_all, xe);
xtitle("Even part xe(n)", "n", "");

// xo(n)
subplot(3,1,3);
plot2d3(n_all, xo);
xtitle("Odd part xo(n)", "n", "");

xgrid();
