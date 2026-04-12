clc;
clear;

img = rand(256,256); // ảnh xám

scf(1);
subplot(2,2,1);
Matplot(img * 255);
xtitle("Ảnh gốc");

// ====== HISTOGRAM ======
subplot(2,2,2);
histplot(256, img(:));
xtitle("Histogram");

// ====== CÂN BẰNG HISTOGRAM  ======
[counts, bins] = histc(img(:), linspace(0,1,256));
cdf = cumsum(counts) / sum(counts);

// mapping
img_eq = zeros(img);
for i = 1:size(img,1)
    for j = 1:size(img,2)
        idx = int(img(i,j)*255) + 1;
        img_eq(i,j) = cdf(idx);
    end
end

subplot(2,2,3);
Matplot(img_eq * 255);
xtitle("Ảnh sau cân bằng histogram");

// ====== LÀM MỜ ======
kernel = ones(5,5) / 25;
blur = conv2(img, kernel, "same");

subplot(2,2,4);
Matplot(uint8(blur * 255));
xtitle("Ảnh làm mờ");
