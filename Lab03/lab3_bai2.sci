function [yn, yorigin] = advance(xn, xorigin, k)
    yn = xn;
    yorigin = xorigin + k;
    

    nx = (1:length(xn)) - xorigin;
    ny = (1:length(yn)) - yorigin;
    
    x_min = min([nx, ny]) - 1;
    x_max = max([nx, ny]) + 1;
    y_min = min(xn) - 1;
    y_max = max(xn) + 1;
    
    clf();
    // Plot Original x(n)
    subplot(2,1,1);
    plot2d3('gnn', nx, xn, 2);
    xtitle("Original Signal x(n)", "n", "Amplitude");
    gca().data_bounds = [x_min, y_min; x_max, y_max];
    
    // Plot Advanced y(n)
    subplot(2,1,2);
    plot2d3('gnn', ny, yn, 3);
    xtitle("Advanced Signal y(n) = x(n + " + string(k) + ")", "n", "Amplitude");
    gca().data_bounds = [x_min, y_min; x_max, y_max];
endfunction

    [yn, yorigin] = advance([1, 2, 3, 4], 2, 2);
