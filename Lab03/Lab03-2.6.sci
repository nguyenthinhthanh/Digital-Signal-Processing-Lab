clc;
clear;
clf();

// ================== DEFINE RANGE ==================
n = -5:8;

// ================== DEFINE x(n) ==================
function y = x_func(k)
    if k >= 0 & k <= 3 then
        y = 1;
    else
        y = 0;
    end
endfunction

// vector x(n)
x = zeros(n);
for i = 1:length(n)
    x(i) = x_func(n(i));
end

// ================== (b2) y(n) = x(n^2) ==================
y = zeros(n);
for i = 1:length(n)
    y(i) = x_func(n(i)^2);
end

// ================== (b3) y(n-2) ==================
y_shift = zeros(n);
for i = 1:length(n)
    y_shift(i) = x_func((n(i)-2)^2);
end

// ================== (b4) x2(n) = x(n-2) ==================
function y = x2_func(k)
    y = x_func(k-2);
endfunction

x2 = zeros(n);
for i = 1:length(n)
    x2(i) = x2_func(n(i));
end

// ================== (b5) y2(n) = x2(n^2) ==================
y2 = zeros(n);
for i = 1:length(n)
    y2(i) = x2_func(n(i)^2);
end

// ================== (c) y = x(n) - x(n-1) ==================
yc = zeros(n);
for i = 1:length(n)
    yc(i) = x_func(n(i)) - x_func(n(i)-1);
end

// shift
yc_shift = zeros(n);
for i = 1:length(n)
    yc_shift(i) = yc(find(n == n(i)-2));
    if yc_shift(i) == [] then yc_shift(i) = 0; end
end

// x2 cho (c)
yc2 = zeros(n);
for i = 1:length(n)
    yc2(i) = x2_func(n(i)) - x2_func(n(i)-1);
end

// ================== (d) y = n*x(n) ==================
yd = zeros(n);
for i = 1:length(n)
    yd(i) = n(i)*x_func(n(i));
end

// shift
yd_shift = zeros(n);
for i = 1:length(n)
    idx = find(n == n(i)-2);
    if idx <> [] then
        yd_shift(i) = yd(idx);
    else
        yd_shift(i) = 0;
    end
end

// y2(n)
yd2 = zeros(n);
for i = 1:length(n)
    yd2(i) = n(i)*x2_func(n(i));
end

// ================== PLOT ==================
figure(1);

// ---- (b) ----
subplot(3,2,1); plot2d3(n, x); xtitle("x(n)");
subplot(3,2,2); plot2d3(n, y); xtitle("y(n)=x(n^2)");
subplot(3,2,3); plot2d3(n, y_shift); xtitle("y(n-2)");
subplot(3,2,4); plot2d3(n, x2); xtitle("x(n-2)");
subplot(3,2,5); plot2d3(n, y2); xtitle("y2(n)=T[x(n-2)]");

// ---- (c) ----
figure(2);
subplot(3,1,1); plot2d3(n, yc); xtitle("y(n)=x(n)-x(n-1)");
subplot(3,1,2); plot2d3(n, yc_shift); xtitle("y(n-2)");
subplot(3,1,3); plot2d3(n, yc2); xtitle("T[x(n-2)]");

// ---- (d) ----
figure(3);
subplot(3,1,1); plot2d3(n, yd); xtitle("y(n)=n*x(n)");
subplot(3,1,2); plot2d3(n, yd_shift); xtitle("y(n-2)");
subplot(3,1,3); plot2d3(n, yd2); xtitle("T[x(n-2)]");

xgrid();
