function [yn, yorigin] = add(x1n, x1origin, x2n, x2origin)
    n1 = (1:length(x1n)) - x1origin;
    n2 = (1:length(x2n)) - x2origin;
    
    n_min = min(min(n1), min(n2));
    n_max = max(max(n1), max(n2));
    n_total = n_min:n_max;
    
    y1 = zeros(1, length(n_total));
    y2 = zeros(1, length(n_total));
    
    y1(n1 - n_min + 1) = x1n;
    y2(n2 - n_min + 1) = x2n;
    
    yn = y1 + y2;
    
    yorigin = 1 - n_min;
    

    clf();
    

    x_lims = [n_min - 1, n_max + 1];
    y_lims = [min(yn) - 1, max(yn) + 1];
    
    // Plot x1(n)
    subplot(3,1,1);
    plot2d3('gnn', n_total, y1, 2); 
    xtitle("Signal x1(n)", "n", "Amplitude");
    gca().data_bounds = [x_lims(1), y_lims(1); x_lims(2), y_lims(2)];
    
    // Plot x2(n)
    subplot(3,1,2);
    plot2d3('gnn', n_total, y2, 3);
    xtitle("Signal x2(n)", "n", "Amplitude");
    gca().data_bounds = [x_lims(1), y_lims(1); x_lims(2), y_lims(2)];
    
    // Plot y(n) = x1(n) + x2(n)
    subplot(3,1,3);
    plot2d3('gnn', n_total, yn, 5);
    xtitle("Sum Signal y(n) = x1(n) + x2(n)", "n", "Amplitude");
    gca().data_bounds = [x_lims(1), y_lims(1); x_lims(2), y_lims(2)];
    
endfunction


// x1(n) = {0 (up), 1, 3, -2}, x2(n) = {1, 1 (up), 2, 3}
[yn, yorigin] = add([0, 1, 3, -2], 1, [1, 1, 2, 3], 2);

// Output verification
printf("Resulting Vector yn: "); disp(yn);
printf("New Origin Index yorigin: %d\n", yorigin);
