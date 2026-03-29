clear;
clf;

// 1. Define a common time index vector 'n' 
n = -2:4;

// 2. Initialize signals with zeros matching the length of 'n'
x1 = zeros(1, length(n));
x2 = zeros(1, length(n));

// 3. Assign values to x1(n)
x1(3) = 0;
x1(4) = 1;
x1(5) = 3;
x1(6) = -2;

// 4. Assign values to x2(n)
x2(2) = 0;
x2(3) = 1;
x2(4) = 2;
x2(5) = 3;

// 5. Calculate y(n)
y = x1 + x2;

// ---------------------------------------------------------
// 6. Plotting all three signals in a single window
// ---------------------------------------------------------

// --- Plot 1: Signal x1(n) ---
subplot(3, 1, 1);
plot2d3(n, x1, style=2);            // Blue stem lines
plot(n, x1, 'bo');                  // Blue circles
xgrid;
title('Signal x1(n)', 'fontsize', 3);
xlabel('Time index n', 'fontsize', 2);
ylabel('Amplitude', 'fontsize', 2);
gca().data_bounds = [-2.5, -3; 4.5, 7]; // Fix axis bounds for easy comparison

// --- Plot 2: Signal x2(n) ---
subplot(3, 1, 2);
plot2d3(n, x2, style=3);            // Green stem lines
plot(n, x2, 'go');                  // Green circles
xgrid;
title('Signal x2(n)', 'fontsize', 3);
xlabel('Time index n', 'fontsize', 2);
ylabel('Amplitude', 'fontsize', 2);
gca().data_bounds = [-2.5, -3; 4.5, 7];

// --- Plot 3: Resulting Signal y(n) ---
subplot(3, 1, 3);
plot2d3(n, y, style=5);             // Red stem lines
plot(n, y, 'ro');                   // Red circles
xgrid;
title('Resulting Signal y(n) = x1(n) + x2(n)', 'fontsize', 3);
xlabel('Time index n', 'fontsize', 2);
ylabel('Amplitude', 'fontsize', 2);
gca().data_bounds = [-2.5, -3; 4.5, 7];
