function [yn, yorigin] = multi(x1n, x1origin, x2n, x2origin)

    n1 = (1:length(x1n)) - x1origin;
    n2 = (1:length(x2n)) - x2origin;
    

    n_min = min(min(n1), min(n2));
    n_max = max(max(n1), max(n2));
    n_total = n_min:n_max;
    

    y1_aligned = zeros(1, length(n_total));
    y2_aligned = zeros(1, length(n_total));
    

    y1_aligned(n1 - n_min + 1) = x1n;
    y2_aligned(n2 - n_min + 1) = x2n;
    

    yn = y1_aligned .* y2_aligned;
    

    yorigin = 1 - n_min;
    

    clf();
    

    x_lims = [n_min - 1, n_max + 1];
    y_lims = [min([y1_aligned, y2_aligned, yn]) - 1, max([y1_aligned, y2_aligned, yn]) + 1];
    
    // Plot x1(n)
    subplot(3,1,1);
    plot2d3('gnn', n_total, y1_aligned, 2); 
    xtitle("Signal x1(n)", "n", "Amplitude");
    gca().data_bounds = [x_lims(1), y_lims(1); x_lims(2), y_lims(2)];
    
    // Plot x2(n)
    subplot(3,1,2);
    plot2d3('gnn', n_total, y2_aligned, 3);
    xtitle("Signal x2(n)", "n", "Amplitude");
    gca().data_bounds = [x_lims(1), y_lims(1); x_lims(2), y_lims(2)];
    
    // Plot y(n) = x1(n) * x2(n)
    subplot(3,1,3);
    plot2d3('gnn', n_total, yn, 5);
    xtitle("Product Signal y(n) = x1(n) . x2(n)", "n", "Amplitude");
    gca().data_bounds = [x_lims(1), y_lims(1); x_lims(2), y_lims(2)];
    
endfunction

// --- Example Test ---
    [yn, yorigin] = multi([0, 1, 3, -2], 1, [1, 1, 2, 3], 2);
