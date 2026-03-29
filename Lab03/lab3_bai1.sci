function [yn, yorigin] = delay(xn, xorigin, k)
    yn = xn;
    
    yorigin = xorigin - k;
    
    // n = (chỉ số vector) - (vị trí gốc)
    nx = (1:length(xn)) - xorigin;
    ny = (1:length(yn)) - yorigin;
    
    clf(); 
    
    // Vẽ x(n)
    subplot(2,1,1);
    plot2d3('gnn', nx, xn, 2); 
    replot([-length(xn) -2 length(xn) max(xn)+1]); 
    xtitle("Tin hieu goc x(n)", "n", "Amplitude");
    
    // Vẽ y(n)
    subplot(2,1,2);
    plot2d3('gnn', ny, yn, 5); 
    replot([-length(yn) -2 length(yn) max(yn)+1]);
    xtitle("Tin hieu sau khi tre y(n) = x(n - " + string(k) + ")", "n", "Amplitude");
    
endfunction

// x(n) = {1, -2, 3 (gốc), 6}, k = 1
[yn, yorigin] = delay([1, -2, 3, 6], 3, 1);

// Hiển thị kết quả ở cửa sổ Console
disp("Tín hiệu đầu ra yn:");
disp(yn);
disp("Vị trí gốc tọa độ mới yorigin:");
disp(yorigin);
