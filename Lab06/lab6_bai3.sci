// Khởi tạo vector tần số omega từ -pi đến pi với 1000 điểm
w = linspace(-%pi, %pi, 1000);

// ==========================================
// Tín hiệu a: x1(n) = 0.1^n * u(n)
// DTFT: X1(w) = 1 / (1 - 0.1*exp(-j*w))
// ==========================================
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));

// Tính Biên độ (Magnitude) và Pha (Phase)
mag_X1 = abs(X1);
// Sử dụng hàm atan(imag, real) để lấy góc pha chính xác trên 4 góc phần tư
phase_X1 = atan(imag(X1), real(X1)); 

// ==========================================
// Tín hiệu b: x2(n) = d(n) + d(n-1) + d(n-2) + d(n-3)
// DTFT: X2(w) = 1 + exp(-j*w) + exp(-j*2w) + exp(-j*3w)
// ==========================================
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);

// Tính Biên độ (Magnitude) và Pha (Phase)
mag_X2 = abs(X2);
phase_X2 = atan(imag(X2), real(X2));

// ==========================================
// Vẽ đồ thị (Plotting)
// ==========================================
scf(); clf(); // Mở và xóa cửa sổ figure mới

// Phổ biên độ của x1(n)
subplot(2, 2, 1);
plot(w, mag_X1, 'b', 'LineWidth', 2);
xtitle('Amplitude Spectrum of x1(n)', 'Frequency \omega (rad/sample)', '|X_1(e^{j\omega})|');
xgrid(1);

// Phổ pha của x1(n)
subplot(2, 2, 3);
plot(w, phase_X1, 'r', 'LineWidth', 2);
xtitle('Phase Spectrum of x1(n)', 'Frequency \omega (rad/sample)', 'Phase (rad)');
xgrid(1);

// Phổ biên độ của x2(n)
subplot(2, 2, 2);
plot(w, mag_X2, 'b', 'LineWidth', 2);
xtitle('Amplitude Spectrum of x2(n)', 'Frequency \omega (rad/sample)', '|X_2(e^{j\omega})|');
xgrid(1);

// Phổ pha của x2(n)
subplot(2, 2, 4);
plot(w, phase_X2, 'r', 'LineWidth', 2);
xtitle('Phase Spectrum of x2(n)', 'Frequency \omega (rad/sample)', 'Phase (rad)');
xgrid(1);
