// Khoi tao vector tan so omega tu -pi den pi voi 1000 diem
w = linspace(-%pi, %pi, 1000);

// Bieu thuc Dap ung tan so H(e^jw)
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

// Tinh Bien do (Amplitude) va Pha (Phase)
mag_H = abs(H);
phase_H = atan(imag(H), real(H));

// ==========================================
// Ve do thi (Plotting)
// ==========================================
scf(); clf(); // Mo va xoa cua so figure moi

// Pho bien do (Amplitude Spectrum)
subplot(2, 1, 1);
plot(w, mag_H, 'b', 'LineWidth', 2);
xtitle('Amplitude Spectrum of h(n)', 'Frequency \omega (rad/sample)', '|H(e^{j\omega})|');
xgrid(1);

// Pho pha (Phase Spectrum)
subplot(2, 1, 2);
plot(w, phase_H, 'r', 'LineWidth', 2);
xtitle('Phase Spectrum of h(n)', 'Frequency \omega (rad/sample)', 'Phase (rad)');
xgrid(1);
