// Ex 1.2 - Lab DSP
// Mở một cửa sổ đồ họa mới
scf();

// ==========================================
// 1. Vẽ tín hiệu tương tự xa(t) trong 5 chu kỳ
// ==========================================
F = 50;             // Tần số F = 50 Hz
T = 1/F;            // Chu kỳ T = 0.02 s
t = 0:0.0001:(5*T); // Vector thời gian t (bước nhảy 0.0001s để đồ thị mượt)
xa = 3 * sin(100 * %pi * t); // Công thức tín hiệu

subplot(3,1,1);     // Chia cửa sổ làm 3 hàng 1 cột, vẽ ở ô số 1
plot(t, xa, 'b');   // Vẽ đường màu xanh (blue)
xtitle("Analog Signal xa(t) = 3*sin(100*pi*t)", "Time t (s)", "Amplitude xa(t)");
xgrid();            // Thêm lưới cho dễ nhìn

// ==========================================
// 2 & 3. Vẽ tín hiệu rời rạc x(n) trong 5 chu kỳ
// ==========================================
Fs = 300;           // Tần số lấy mẫu
N = 6;              // Chu kỳ rời rạc (đã tính toán ở phần lý thuyết)
n = 0:(5*N - 1);    // Vector n cho 5 chu kỳ (từ 0 đến 29)
xn = 3 * sin(%pi/3 * n); // Công thức tín hiệu rời rạc

subplot(3,1,2);     // Vẽ ở ô số 2
plot2d3('gnn', n, xn); // Hàm vẽ dạng thân cây (stem) cho tín hiệu rời rạc
plot(n, xn, 'r.');  // Thêm chấm đỏ ở các đỉnh cho chuẩn dạng rời rạc
xtitle("Discrete-time Signal x(n) with Fs = 300 Hz", "n (samples)", "Amplitude x(n)");
xgrid();            // Thêm lưới để dễ dóng các giá trị

// -- PHẦN MỚI: Hiển thị giá trị tại từng điểm cho x(n) --
for i = 1:length(n)
    // Dùng msprintf để làm tròn 2 chữ số thập phân
    // Trục y cộng thêm 0.25 để chữ nổi lên trên, không đè lấp mất dấu chấm đỏ
    xstring(n(i), xn(i) - 0.3, msprintf("%.3f", xn(i))); 
end

// ==========================================
// 4. Vẽ tín hiệu lượng tử hóa xq(n) với Delta = 0.1
// ==========================================
Delta = 0.1;
// Công thức lượng tử hóa cắt cụt (Truncated method)
xq = fix(xn / Delta) * Delta; 

subplot(3,1,3);     // Vẽ ở ô số 3
plot2d3('gnn', n, xq);
plot(n, xq, 'm.');  // Thêm chấm màu tím (magenta)
xtitle("Quantized Signal xq(n) (Truncated, Delta = 0.1)", "n (samples)", "Amplitude xq(n)");
xgrid();

// -- PHẦN MỚI: Hiển thị giá trị tại từng điểm cho xq(n) --
for i = 1:length(n)
    // Làm tròn 1 chữ số thập phân vì Delta = 0.1
    xstring(n(i), xq(i) - 0.3, msprintf("%.1f", xq(i))); 
end
