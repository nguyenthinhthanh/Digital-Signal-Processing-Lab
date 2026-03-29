// Exercise 2, 3, 4 - Digital Signal Processing
// Draw unit step, unit impulse, and unit ramp signals

clear;
clc;
clf;

n = -5:5;

// -----------------------------
// Exercise 2: Unit Step Signal
// -----------------------------
step_signal = bool2s(n >= 0);

// -----------------------------
// Exercise 3: Unit Impulse Signal
// -----------------------------
impulse_signal = bool2s(n == 0);

// -----------------------------
// Exercise 4: Unit Ramp Signal
// -----------------------------
ramp_signal = n .* bool2s(n >= 0);

// -----------------------------
// Plot all signals
// -----------------------------

subplot(3,1,1)
plot2d3(n, step_signal)
xlabel("n")
ylabel("u(n)")
title("Unit Step Signal")

subplot(3,1,2)
plot2d3(n, impulse_signal)
xlabel("n")
ylabel("delta(n)")
title("Unit Impulse Signal")

subplot(3,1,3)
plot2d3(n, ramp_signal)
xlabel("n")
ylabel("u_r(n)")
title("Unit Ramp Signal")
