clear;
clf;

// 1. Khởi tạo các thông số
F = 50;                 // Tần số tín hiệu analog (Hz)
Tp = 1/F;               // Chu kỳ analog
Fs = 300;               // Tần số lấy mẫu (Hz)
delta = 0.1;            // Bước lượng tử

// 2. Tín hiệu tương tự xa(t) trong 5 chu kỳ
t_max = 5 * Tp;         // Thời gian cho 5 chu kỳ (0.1 s)
t = 0 : 0.0001 : t_max; // Trục thời gian liên tục (độ phân giải cao)
xa = 3 * sin(100 * %pi * t);

// 3. Tín hiệu rời rạc x(n) trong 5 chu kỳ
N = 6;                  // Chu kỳ rời rạc (samples)
n_max = 5 * N - 1;      // Tổng số mẫu cho 5 chu kỳ (29)
n = 0 : n_max;          // Trục thời gian rời rạc
x = 3 * sin((%pi / 3) * n);

// 4. Tín hiệu lượng tử hóa xq(n) sử dụng phương pháp cắt bỏ (truncation)
xq = delta * floor(x / delta);

// 5. Vẽ đồ thị trên cùng một cửa sổ
// 5.1 Đồ thị xa(t)
subplot(3, 1, 1);
plot(t, xa, 'b', 'LineWidth', 2);
xgrid;
title('Analog Signal xa(t) = 3*sin(100*pi*t)', 'fontsize', 3);
xlabel('Time t (seconds)', 'fontsize', 2);
ylabel('Amplitude', 'fontsize', 2);

// 5.2 Đồ thị x(n)
subplot(3, 1, 2);
plot2d3(n, x, style=2); 
plot(n, x, 'ro');       
xgrid;
title('Discrete-time Signal x(n) sampled at Fs = 300 Hz', 'fontsize', 3);
xlabel('Sample index n', 'fontsize', 2);
ylabel('Amplitude', 'fontsize', 2);

// 5.3 Đồ thị xq(n)
subplot(3, 1, 3);
plot2d3(n, xq, style=3);
plot(n, xq, 'go');      
xgrid;
title('Quantized Signal xq(n) with Delta = 0.1 (Truncation)', 'fontsize', 3);
xlabel('Sample index n', 'fontsize', 2);
ylabel('Amplitude', 'fontsize', 2);
