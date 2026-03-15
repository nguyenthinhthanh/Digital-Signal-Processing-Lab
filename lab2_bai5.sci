clear;
clf;

// 1. Define the time index array 'n' from -1 to 1
n = [-1, 0, 1];

// 2. Define the original discrete-time signal x(n)
x = [1, 3, -2];

// 3. Create the time-reversed signal x(-n)
x_rev = x($:-1:1);

// 4. Calculate the Even and Odd components
xe = 0.5 * (x + x_rev);
xo = 0.5 * (x - x_rev);

// ---------------------------------------------------------
// 5. Plotting all three signals in a single window
// ---------------------------------------------------------

// --- Plot 1: Original Signal x(n) ---
subplot(3, 1, 1);
plot2d3(n, x, style=2);                  // Draw stem lines
plot(n, x, 'bo');                        // Draw blue circles at data points
xgrid;
// Formatting the plot
title('Original Signal x(n)', 'fontsize', 3);
xlabel('Time index n', 'fontsize', 2);
ylabel('Amplitude', 'fontsize', 2);
// Setting axes limits for better visibility
gca().data_bounds = [-1.5, -2.5; 1.5, 3.5]; 

// --- Plot 2: Even Component xe(n) ---
subplot(3, 1, 2);
plot2d3(n, xe, style=3);                 // Draw stem lines
plot(n, xe, 'go');                       // Draw green circles at data points
xgrid;
// Formatting the plot
title('Even Component xe(n)', 'fontsize', 3);
xlabel('Time index n', 'fontsize', 2);
ylabel('Amplitude', 'fontsize', 2);
gca().data_bounds = [-1.5, -1; 1.5, 3.5];

// --- Plot 3: Odd Component xo(n) ---
subplot(3, 1, 3);
plot2d3(n, xo, style=5);                 // Draw stem lines
plot(n, xo, 'ro');                       // Draw red circles at data points
xgrid;
// Formatting the plot
title('Odd Component xo(n)', 'fontsize', 3);
xlabel('Time index n', 'fontsize', 2);
ylabel('Amplitude', 'fontsize', 2);
gca().data_bounds = [-1.5, -2; 1.5, 2];
