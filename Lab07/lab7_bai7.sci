// =========================================================
// Ham: Tinh tich chap tuyen tinh dung FFT va Zero-padding
// =========================================================
function y = lin_conv_fft(x1, x2)
    // 1. Xac dinh do dai tin hieu
    N1 = length(x1);
    N2 = length(x2);
    L = N1 + N2 - 1; // Do dai cua tich chap tuyen tinh
    
    // 2. Zero-padding de hai chuoi co cung do dai L
    x1_pad = [x1, zeros(1, L - N1)];
    x2_pad = [x2, zeros(1, L - N2)];
    
    // 3. Tinh FFT cho hai chuoi
    X1 = fft(x1_pad);
    X2 = fft(x2_pad);
    
    // 4. Nhan tung diem trong mien tan so (Point-wise multiplication)
    Y = X1 .* X2;
    
    // 5. Bien doi FFT nguoc (IFFT) de lay tich chap
    y = ifft(Y);
    
    // Loai bo sai so phan ao (imaginary part) do tinh toan so hoc neu input la so thuc
    if isreal(x1) & isreal(x2) then
        y = real(y);
    end
endfunction

// =========================================================
// Kiem chung va so sanh voi ham conv (Verification)
// =========================================================
// Khoi tao hai chuoi du lieu (do dai khac nhau)
x = [1, 2, 3, 4, 5];        // Do dai N1 = 5
h = [1, -1, 1];             // Do dai N2 = 3

// Tinh toan bang ham tu viet va ham co san
y_fft = lin_conv_fft(x, h);
y_conv = conv(x, h);

// Hien thi ket qua
disp("Ket qua tich chap tuyen tinh dung FFT & Zero-padding:");
disp(y_fft);

disp("Ket qua tich chap tuyen tinh dung ham conv cua Scilab:");
disp(y_conv);

// Kiem tra sai so giua hai phuong phap
err = max(abs(y_fft - y_conv));
disp("Sai so lon nhat (Maximum Error):");
disp(err);

if err < 1e-10 then
    disp("=> KET LUAN: Ham hoat dong hoan toan chinh xac!");
else
    disp("=> KET LUAN: Co sai so giua hai phuong phap.");
end
