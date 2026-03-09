// Exercise 8c: y3(n) = 2*x(-n-2)

// 1. Khởi tạo tín hiệu gốc
n = -2:1;            
x = [1, -2, 3, 6];   

// 2. Phép biến đổi tổng hợp
n3 = -n($:-1:1) - 2; 
y3 = 2 * x($:-1:1);  

// ==========================================
// 3. Vẽ đồ thị
// ==========================================
scf(); 

// ----- Vẽ tín hiệu gốc x(n) -----
subplot(2,1,1);
plot2d3('gnn', n, x); 
plot(n, x, 'r.'); // Thêm chấm đỏ ở đỉnh
title("Original Signal x(n)"); 
xlabel("n (samples)"); 
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục
a = gca();
a.data_bounds = [min(n)-0.5, min(x)-1.5; max(n)+0.5, max(x)+1.5];

// Hiển thị giá trị cho x(n)
for i = 1:length(n)
    if x(i) >= 0 then
        xstring(n(i), x(i) + 0.5, msprintf("%.1f", x(i)));
    else
        xstring(n(i), x(i) - 1.0, msprintf("%.1f", x(i)));
    end
end


// ----- Vẽ tín hiệu y3(n) -----
subplot(2,1,2);
plot2d3('gnn', n3, y3); 
plot(n3, y3, 'm.'); // Thêm chấm màu tím ở đỉnh
title("y3(n) = 2*x(-n-2) [Scaling, Folding & Delay]"); 
xlabel("n (samples)"); 
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục nhiều hơn một chút vì y3 có biên độ lớn
a = gca();
a.data_bounds = [min(n3)-0.5, min(y3)-2.5; max(n3)+0.5, max(y3)+2.5];

// Hiển thị giá trị cho y3(n)
for i = 1:length(n3)
    if y3(i) >= 0 then
        xstring(n3(i), y3(i) + 0.8, msprintf("%.1f", y3(i)));
    else
        xstring(n3(i), y3(i) - 1.5, msprintf("%.1f", y3(i)));
    end
end
