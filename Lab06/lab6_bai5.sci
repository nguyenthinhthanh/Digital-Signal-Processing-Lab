// Khoi tao vector tan so omega tu -pi den pi voi 1000 diem
w = linspace(-%pi, %pi, 1000);

// Bieu thuc bien doi Fourier cua ngo ra Y(e^jw)
Y = (1 + exp(-%i * w)) ./ (1 - 0.5 * exp(-%i * w));

// Tinh Bien do (Amplitude) va Pha (Phase)
mag_Y = abs(Y);
phase_Y = atan(imag(Y), real(Y));

// ==========================================
// Ve do thi (Plotting)
// ==========================================
scf(); clf(); // Mo va xoa cua so figure moi

// Pho bien do (Amplitude Spectrum)
subplot(2, 1, 1);
plot(w, mag_Y, 'b', 'LineWidth', 2);
xtitle('Amplitude Spectrum of y(n)', 'Frequency \omega (rad/sample)', '|Y(e^{j\omega})|');
xgrid(1);

// Pho pha (Phase Spectrum)
subplot(2, 1, 2);
plot(w, phase_Y, 'r', 'LineWidth', 2);
xtitle('Phase Spectrum of y(n)', 'Frequency \omega (rad/sample)', 'Phase (rad)');
xgrid(1);
