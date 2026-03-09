// Exercise 8b: y2(n) = x(n+3)

// 1. Khởi tạo tín hiệu gốc
n = -2:1;            
x = [1, -2, 3, 6];   

// 2. Phép dịch thời gian sớm (Advance by 3)
n2 = n - 3;          
y2 = x;              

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


// ----- Vẽ tín hiệu dịch y2(n) = x(n+3) -----
subplot(2,1,2);
plot2d3('gnn', n2, y2); 
plot(n2, y2, 'g.'); // Thêm chấm xanh lá ở đỉnh
title("y2(n) = x(n+3) [Advance by 3]"); 
xlabel("n (samples)"); 
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục
a = gca();
a.data_bounds = [min(n2)-0.5, min(y2)-1.5; max(n2)+0.5, max(y2)+1.5];

// Hiển thị giá trị cho y2(n)
for i = 1:length(n2)
    if y2(i) >= 0 then
        xstring(n2(i), y2(i) + 0.5, msprintf("%.1f", y2(i)));
    else
        xstring(n2(i), y2(i) - 1.0, msprintf("%.1f", y2(i)));
    end
end
