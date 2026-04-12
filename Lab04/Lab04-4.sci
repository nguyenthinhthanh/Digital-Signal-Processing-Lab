// ================== GENERATE AUDIO SIGNAL ==================
clc;
clf(); 
clear;

// ====== PARAMETERS ======
Fs = 8000;          
t = 0:1/Fs:1;       
f0 = 440;      

// ====== GENERATE SIGNAL ======
y = sin(2*%pi*f0*t);
y2 = 0.5 * y;

// ====== PLOT ORIGINAL SIGNAL ======
subplot(3,1,1);
plot(t(1:200), y(1:200), "b");
xtitle("Tín hiệu gốc y(n) (Amplitude = 1)", "Time (s)", "Amplitude");

// ====== PLOT REDUCED VOLUME SIGNAL ======
subplot(3,1,2);
plot(t(1:200), y2(1:200), "g");
xtitle("Tín hiệu sau giảm âm lượng y2(n) (Amplitude = 0.5)", "Time (s)", "Amplitude");

// ====== FFT FOR SPECTRUM ======
N = length(y);
if modulo(N,2) <> 0 then
    y = y(1:$-1);
    N = length(y);
end
Y = fft(y);
f = (0:N/2-1)*(Fs/N);
Y_half = abs(Y(1:N/2));

// ====== PLOT SPECTRUM ======
subplot(3,1,3);
plot(f, Y_half / max(Y_half), "r"); 
gca().data_bounds = [0, 0; 1000, 1.1]; 
xtitle("Phổ tần số (Không đổi vì tần số vẫn là 440Hz)", "Frequency (Hz)", "Magnitude");

// ====== PLAY SOUNDS ======
sound(y, Fs);
sound(y2, Fs);
