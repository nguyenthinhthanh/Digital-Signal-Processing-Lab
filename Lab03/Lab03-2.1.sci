clc;
clear;

// ================== (a) DEFINE x(n) ==================
n = -8:8;
x = zeros(n);

for i = 1:length(n)
    if n(i) >= -3 & n(i) <= -1 then
        x(i) = 1 + n(i)/3;
    elseif n(i) >= 0 & n(i) <= 3 then
        x(i) = 1;
    else
        x(i) = 0;
    end
end

// ================== (b1) y1(n) = x(-n-4) ==================
n1 = -8:8; // chọn khoảng phù hợp
y1 = zeros(n1);

for i = 1:length(n1)
    val = -n1(i) - 4; // tính chỉ số trong x

    idx = find(n == val); // tìm vị trí trong x

    if idx <> [] then
        y1(i) = x(idx);
    else
        y1(i) = 0;
    end
end

// ================== (b2) y2(n) = x(-n+4) ==================
n2 = -8:8;
y2 = zeros(n2);

for i = 1:length(n2)
    val = -n2(i) + 4;

    idx = find(n == val);

    if idx <> [] then
        y2(i) = x(idx);
    else
        y2(i) = 0;
    end
end

// ================== PLOT ==================
figure(1);

// x(n)
subplot(3,1,1);
plot2d3(n, x);
xtitle("x(n)", "n", "Amplitude");

// y1(n)
subplot(3,1,2);
plot2d3(n1, y1);
xtitle("y1(n) = x(-n-4)", "n", "Amplitude");

// y2(n)
subplot(3,1,3);
plot2d3(n2, y2);
xtitle("y2(n) = x(-n+4)", "n", "Amplitude");
