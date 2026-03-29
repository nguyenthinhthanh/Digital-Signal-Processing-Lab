function [yn, yorigin] = fold(xn, xorigin)
    yn = xn($:-1:1);
    
    yorigin = length(xn) - xorigin + 1;
    
    nx = (1:length(xn)) - xorigin;
    ny = (1:length(yn)) - yorigin;
    
    x_min = min([nx, ny]) - 1;
    x_max = max([nx, ny]) + 1;
    y_min = min([xn, yn]) - 1;
    y_max = max([xn, yn]) + 1;
    
    clf(); 
    
    // Plot original signal x(n)
    subplot(2,1,1);
    plot2d3('gnn', nx, xn, 2); // Blue color
    xtitle("Original Signal x(n)", "n", "Amplitude");
    gca().data_bounds = [x_min, y_min; x_max, y_max]; 
    
    // Plot folded signal y(n)
    subplot(2,1,2);
    plot2d3('gnn', ny, yn, 4); // Cyan color
    xtitle("Folded Signal y(n) = x(-n)", "n", "Amplitude");
    gca().data_bounds = [x_min, y_min; x_max, y_max]; 
    
endfunction

// --- Example Execution ---
// x(n) = {1, 2, 3 (origin), 4} -> nx = [-2, -1, 0, 1]
   [yn, yorigin] = fold([1, 2, 3, 4], 3);

// Display numerical results in Console
    printf("Output Vector yn: ");
    disp(yn);
    printf("New Origin Position yorigin: %d\n", yorigin);
