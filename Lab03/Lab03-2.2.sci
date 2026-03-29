clc;
clear;

// ================== DEFINE x(n) ==================
n = -5:6;
x = zeros(n);

for i = 1:length(n)
    if n(i) == -1 | n(i)==0 | n(i)==1 | n(i)==2 then
        x(i) = 1;
    elseif n(i) == 3 | n(i)==4 then
        x(i) = 0.5;
    else
        x(i) = 0;
    end
end

// ================== FUNCTIONS ==================
function y = get_x(k, n, x)
    idx = find(n == k);
    if idx <> [] then
        y = x(idx);
    else
        y = 0;
    end
endfunction


// ================== (a) x(n-2) ==================
n_a = -5:8;
y_a = zeros(n_a);

for i=1:length(n_a)
    y_a(i) = get_x(n_a(i)-2, n, x);
end

// ================== (b) x(4-n) ==================
n_b = -2:6;
y_b = zeros(n_b);

for i=1:length(n_b)
    y_b(i) = get_x(4 - n_b(i), n, x);
end

// ================== (c) x(n+2) ==================
n_c = -6:4;
y_c = zeros(n_c);

for i=1:length(n_c)
    y_c(i) = get_x(n_c(i)+2, n, x);
end

// ================== (d) x(n)u(2-n) ==================
n_d = n;
y_d = zeros(n_d);

for i=1:length(n_d)
    if n_d(i) <= 2 then
        y_d(i) = x(i);
    else
        y_d(i) = 0;
    end
end

// ================== (e) x(n-1)delta(n-3) ==================
n_e = -2:6;
y_e = zeros(n_e);

for i=1:length(n_e)
    if n_e(i) == 3 then
        y_e(i) = get_x(2, n, x); // x(3-1)
    else
        y_e(i) = 0;
    end
end

// ================== (f) x(n^2) ==================
n_f = -3:3;
y_f = zeros(n_f);

for i=1:length(n_f)
    y_f(i) = get_x(n_f(i)^2, n, x);
end

// ================== (g) even ==================
n_g = -5:5;
y_g = zeros(n_g);

for i=1:length(n_g)
    y_g(i) = (get_x(n_g(i),n,x) + get_x(-n_g(i),n,x))/2;
end

// ================== (h) odd ==================
n_h = -5:5;
y_h = zeros(n_h);

for i=1:length(n_h)
    y_h(i) = (get_x(n_h(i),n,x) - get_x(-n_h(i),n,x))/2;
end


// ================== PLOT ==================
figure(1);

// (a)
subplot(4,2,1);
plot2d3(n_a, y_a);
xtitle("x(n-2)", "n", "");

// (b)
subplot(4,2,2);
plot2d3(n_b, y_b);
xtitle("x(4-n)", "n", "");

// (c)
subplot(4,2,3);
plot2d3(n_c, y_c);
xtitle("x(n+2)", "n", "");

// (d)
subplot(4,2,4);
plot2d3(n_d, y_d);
xtitle("x(n)u(2-n)", "n", "");

// (e)
subplot(4,2,5);
plot2d3(n_e, y_e);
xtitle("x(n-1)delta(n-3)", "n", "");

// (f)
subplot(4,2,6);
plot2d3(n_f, y_f);
xtitle("x(n^2)", "n", "");

// (g)
subplot(4,2,7);
plot2d3(n_g, y_g);
xtitle("even part", "n", "");

// (h)
subplot(4,2,8);
plot2d3(n_h, y_h);
xtitle("odd part", "n", "");
