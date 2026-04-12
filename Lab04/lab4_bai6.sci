// Khai bao tin hieu dau vao
x = [1, 2, -3, 2, 1];
h = [1, 0, -1];

Nx = length(x);
Nh = length(h);
Ny = Nx + Nh - 1;

// 1. Phuong phap Folding and Shifting
y_fs = zeros(1, Ny);
for n = 1:Ny
    for k = 1:Nh
        if (n - k + 1 > 0) & (n - k + 1 <= Nx) then
            y_fs(n) = y_fs(n) + h(k) * x(n - k + 1);
        end
    end
end
disp("Ket qua dung Folding & Shifting:");
disp(y_fs);

// 2. Phuong phap Ma tran (Matrix Method)
X_mat = zeros(Ny, Nh);
for i = 1:Nh
    X_mat(i:i+Nx-1, i) = x';
end
y_matrix = X_mat * h';
disp("Ket qua dung Matrix Method:");
disp(y_matrix');

// 3. Tinh toan nang luong (Energy of discrete signals)
// Nang luong tuc thoi E[n] = |x[n]|^2
E_x = x.^2;
E_y = y_fs.^2;

// 4. Ve do thi x[n], y[n], va Nang luong (Energy)
n_x = 0:Nx-1;
n_y = 0:Ny-1;

scf(); clf(); // Mo cua so figure moi

// Ve x[n]
subplot(3,1,1);
plot2d3('onn', n_x, x, style=2);
plot(n_x, x, 'r.'); // them dau cham tai diem roi rac
xtitle('Tin hieu dau vao x[n]', 'n', 'Bien do');
xgrid(1);

// Ve y[n]
subplot(3,1,2);
plot2d3('onn', n_y, y_matrix', style=3);
plot(n_y, y_matrix', 'g.');
xtitle('Tin hieu tich chap y[n]', 'n', 'Bien do');
xgrid(1);

// Ve Nang luong cua ca hai tin hieu
subplot(3,1,3);
plot2d3('onn', n_x, E_x, style=5);
plot(n_x, E_x, 'rx'); // Nang luong x mau do
plot2d3('onn', n_y, E_y, style=4);
plot(n_y, E_y, 'b*'); // Nang luong y mau xanh
xtitle('Nang luong cua x[n] va y[n] (E[n] = |signal|^2)', 'n', 'Nang luong');
legend(['E_x[n]', '','E_y[n]', ''], pos=1);
xgrid(1);
