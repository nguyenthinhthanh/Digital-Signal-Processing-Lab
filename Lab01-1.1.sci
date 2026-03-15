// =======================================
// DSP - Scilab Exercise 1.1
// Vector and Matrix Operators
// =======================================

// --------- Exercise 1.1 - Part 1 ---------
// Create vector (x1 + 1, x2 + 1, x3 + 1, x4 + 1)
// where x = 1:4
x = 1:4;
y1 = x + 1;
disp("Result Part 1:");
disp(y1);
//pause

// --------- Exercise 1.1 - Part 2 ---------
// Create vector (x1*y1, x2*y2, x3*y3, x4*y4)
// where x = 1:4 and y = 5:8
x = 1:4;
y = 5:8;
y2 = x .* y;
disp("Result Part 2:");
disp(y2);
//pause

// --------- Exercise 1.1 - Part 3 ---------
// Create vector (sin(x1), sin(x2), ..., sin(x10))
// where x is 10 linearly spaced values in [0, pi]
x = linspace(0, %pi, 10);
y3 = sin(x);
disp("Result Part 3:");
disp(y3);
//pause

// Plot the sine signal
clf();
plot(x, y3);
xlabel("x");
ylabel("sin(x)");
title("Sine Signal with 10 Linearly Spaced Samples");
