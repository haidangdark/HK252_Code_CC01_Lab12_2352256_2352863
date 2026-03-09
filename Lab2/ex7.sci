// Exercise 7 - Multiplication of two discrete-time signals

// 1. Khởi tạo trục thời gian chung n (từ -1 đến 3)
n = -1:3;

// 2. Căn chỉnh x1(n) và x2(n) bằng cách đệm số 0 (Zero-padding)
// Các giá trị tương ứng với n = [-1,  0,  1,  2,  3]
x1 = [ 0,  0,  1,  3, -2]; 
x2 = [ 0,  1,  2,  3,  0]; 

// 3. Thực hiện phép nhân y(n) = x1(n) .* x2(n)
y = x1 .* x2;

// ==========================================
// 4. Vẽ đồ thị (Hiển thị 3 đồ thị trong 1 cửa sổ)
// ==========================================
scf(); // Mở cửa sổ mới

// ----- Vẽ x1(n) -----
subplot(3,1,1);
plot2d3('gnn', n, x1);
plot(n, x1, 'r.'); // Thêm chấm đỏ ở đỉnh
title("Signal x1(n)");
xlabel("n (samples)");
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục để không bị che chữ
a = gca();
a.data_bounds = [min(n)-0.5, min(x1)-1.5; max(n)+0.5, max(x1)+1.5];

// Hiển thị giá trị cho x1(n)
for i = 1:length(n)
    if x1(i) >= 0 then
        xstring(n(i), x1(i) + 0.3, msprintf("%.1f", x1(i)));
    else
        xstring(n(i), x1(i) - 0.7, msprintf("%.1f", x1(i)));
    end
end


// ----- Vẽ x2(n) -----
subplot(3,1,2);
plot2d3('gnn', n, x2);
plot(n, x2, 'b.'); // Thêm chấm xanh dương ở đỉnh
title("Signal x2(n)");
xlabel("n (samples)");
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục
a = gca();
a.data_bounds = [min(n)-0.5, min(x2)-1.5; max(n)+0.5, max(x2)+1.5];

// Hiển thị giá trị cho x2(n)
for i = 1:length(n)
    if x2(i) >= 0 then
        xstring(n(i), x2(i) + 0.3, msprintf("%.1f", x2(i)));
    else
        xstring(n(i), x2(i) - 0.7, msprintf("%.1f", x2(i)));
    end
end


// ----- Vẽ y(n) -----
subplot(3,1,3);
plot2d3('gnn', n, y);
plot(n, y, 'm.'); // Thêm chấm tím ở đỉnh
title("Output Signal y(n) = x1(n) .* x2(n)");
xlabel("n (samples)");
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục
a = gca();
a.data_bounds = [min(n)-0.5, min(y)-1.5; max(n)+0.5, max(y)+1.5];

// Hiển thị giá trị cho y(n)
for i = 1:length(n)
    if y(i) >= 0 then
        xstring(n(i), y(i) + 0.3, msprintf("%.1f", y(i)));
    else
        xstring(n(i), y(i) - 0.7, msprintf("%.1f", y(i)));
    end
end
