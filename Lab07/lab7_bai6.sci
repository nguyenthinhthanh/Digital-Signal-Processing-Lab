// =========================================================
// Ham 1: Tinh tich chap vong su dung DFT (thong qua FFT)
// =========================================================
function y = circ_conv_fft(x1, x2)
    // Chuyen sang mien tan so bang FFT
    X1 = fft(x1);
    X2 = fft(x2);
    
    // Nhan tung diem (point-wise multiplication)
    Y = X1 .* X2;
    
    // Chuyen ve mien thoi gian bang IFFT
    y = ifft(Y);
    
    // Loai bo cac sai so ao nho neu tin hieu dau vao la so thuc
    if isreal(x1) & isreal(x2) then
        y = real(y);
    end
endfunction

// =========================================================
// Ham 2: Tinh tich chap vong truc tiep (Direct Method)
// =========================================================
function y = circ_conv_direct(x1, x2)
    N = length(x1);
    y = zeros(1, N);
    
    for n = 0:N-1
        sum_val = 0;
        for m = 0:N-1
            // Phep tinh modulo (dich vong) 
            // Dung pmodulo trong Scilab de luon tra ve so du duong
            idx = pmodulo(n - m, N); 
            
            // Scilab index bat dau tu 1, nen phai cong them 1
            sum_val = sum_val + x1(m + 1) * x2(idx + 1);
        end
        y(n + 1) = sum_val;
    end
endfunction

// =========================================================
// Kiem chung va so sanh (Verification)
// =========================================================
// Khoi tao hai chuoi mau co cung chieu dai
x1 = [1, 2, 3, 4];
x2 = [1, -1, 2, -2];

// Tinh toan bang hai ham
y_fft = circ_conv_fft(x1, x2);
y_dir = circ_conv_direct(x1, x2);

// Hien thi ket qua
disp("Ket qua tich chap vong dung FFT:");
disp(y_fft);

disp("Ket qua tich chap vong truc tiep (Direct):");
disp(y_dir);

// Kiem tra sai so lon nhat giua hai phuong phap
err = max(abs(y_fft - y_dir));
disp("Sai so lon nhat giua hai phuong phap:");
disp(err);

if err < 1e-10 then
    disp("=> KET LUAN: Hai ham cho ra ket qua hoan toan giong nhau!");
else
    disp("=> KET LUAN: Co su khac biet giua ket qua cua hai ham.");
end
