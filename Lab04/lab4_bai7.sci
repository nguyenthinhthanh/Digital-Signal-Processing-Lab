// 1. Khoi tao tin hieu
x = [1, 2, -3, 2, 1];
h = [1, 0, -1, -1, 1];
N = length(x); // N = 5
M = length(h); // M = 5

// Vi N = M = 5 nen ta khong can zero-padding
L = max(N, M);

// 2. Phuong phap Folding and Shifting (Circular)
y_fs = zeros(1, L);
for n = 0:L-1
    sum_val = 0;
    for k = 0:L-1
        // Dich vong (Circular shift) dung pmodulo
        idx = pmodulo(n - k, L); 
        sum_val = sum_val + h(k + 1) * x(idx + 1);
    end
    y_fs(n + 1) = sum_val;
end
disp("Ket qua dung Circular Folding & Shifting:");
disp(y_fs);

// 3. Phuong phap Matrix
H_circ = zeros(L, L);
for r = 0:L-1
    for c = 0:L-1
        idx = pmodulo(r - c, L);
        H_circ(r + 1, c + 1) = h(idx + 1);
    end
end
y_mat = H_circ * x';
disp("Ket qua dung Matrix Method:");
disp(y_mat');

// 4. Tinh Nang luong
E_x = x.^2;
E_y = y_fs.^2;

// 5. Ve do thi
n_idx = 0:L-1;
scf(); clf(); 

// Ve x(n)
subplot(3,1,1);
plot2d3(n_idx, x, style=2);
plot(n_idx, x, 'r.');
xtitle('Tin hieu dau vao x(n)', 'n', 'Bien do');
xgrid(1);

// Ve y(n)
subplot(3,1,2);
plot2d3(n_idx, y_fs, style=3);
plot(n_idx, y_fs, 'g.');
xtitle('Tin hieu tich chap vong y(n)', 'n', 'Bien do');
xgrid(1);

// Ve Nang luong
subplot(3,1,3);
plot2d3(n_idx, E_x, style=5);
plot(n_idx, E_x, 'rx');
plot2d3(n_idx, E_y, style=4);
plot(n_idx, E_y, 'b*');
xtitle('Nang luong (E(n) = |signal|^2)', 'n', 'Nang luong');
legend(['E_x(n)', '', 'E_y(n)', ''], pos=1);
xgrid(1);
