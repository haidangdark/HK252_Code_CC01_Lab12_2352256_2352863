// Exercise 5 - Even and Odd Components
// 1. Tạo trục thời gian n từ -3 đến 3
n = -3:3; 

// 2. Khởi tạo mảng x(n) toàn số 0 với độ dài bằng mảng n
x = zeros(1, length(n)); 

// Gán giá trị cho x(n) dựa theo đề bài {1, 3(n=0), -2}
x(3) = 1;  // Tại n = -1
x(4) = 3;  // Tại n =  0
x(5) = -2; // Tại n =  1

// 3. Tạo tín hiệu x(-n) bằng cách lật ngược mảng x
x_folded = x($:-1:1);

// 4. Tính toán thành phần chẵn và lẻ theo công thức
xe = 0.5 * (x + x_folded);
xo = 0.5 * (x - x_folded);

// ==========================================
// Vẽ đồ thị (Hiển thị 3 đồ thị trong 1 cửa sổ)
// ==========================================
scf(); // Mở cửa sổ đồ họa mới

// ----- Vẽ x(n) -----
subplot(3,1,1);
plot2d3('gnn', n, x);
plot(n, x, 'k.');
title("Original Signal x(n)");
xlabel("n (samples)");
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục [xmin, ymin; xmax, ymax]
a = gca();
a.data_bounds = [min(n)-0.5, min(x)-1.5; max(n)+0.5, max(x)+1.5];

// Hiển thị giá trị cho x(n)
for i = 1:length(n)
    if x(i) >= 0 then
        xstring(n(i), x(i) + 0.3, msprintf("%.1f", x(i))); 
    else
        xstring(n(i), x(i) - 0.7, msprintf("%.1f", x(i))); 
    end
end


// ----- Vẽ xe(n) -----
subplot(3,1,2);
plot2d3('gnn', n, xe);
plot(n, xe, 'b.');
title("Even Component xe(n)");
xlabel("n (samples)");
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục
a = gca();
a.data_bounds = [min(n)-0.5, min(xe)-1.5; max(n)+0.5, max(xe)+1.5];

// Hiển thị giá trị cho xe(n)
for i = 1:length(n)
    if xe(i) >= 0 then
        xstring(n(i), xe(i) + 0.3, msprintf("%.1f", xe(i)));
    else
        xstring(n(i), xe(i) - 0.7, msprintf("%.1f", xe(i)));
    end
end


// ----- Vẽ xo(n) -----
subplot(3,1,3);
plot2d3('gnn', n, xo);
plot(n, xo, 'r.');
title("Odd Component xo(n)");
xlabel("n (samples)");
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục
a = gca();
a.data_bounds = [min(n)-0.5, min(xo)-1.5; max(n)+0.5, max(xo)+1.5];

// Hiển thị giá trị cho xo(n)
for i = 1:length(n)
    if xo(i) >= 0 then
        xstring(n(i), xo(i) + 0.3, msprintf("%.1f", xo(i)));
    else
        xstring(n(i), xo(i) - 0.7, msprintf("%.1f", xo(i)));
    end
end
