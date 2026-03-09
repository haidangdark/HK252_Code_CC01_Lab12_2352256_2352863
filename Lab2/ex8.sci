// Exercise 8a: y1(n) = x(-n)

// 1. Khởi tạo tín hiệu gốc
n = -2:1;            
x = [1, -2, 3, 6];   

// 2. Phép đảo ngược thời gian (Folding)
n1 = -n($:-1:1);     
y1 = x($:-1:1);      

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


// ----- Vẽ tín hiệu lật y1(n) = x(-n) -----
subplot(2,1,2);
plot2d3('gnn', n1, y1); 
plot(n1, y1, 'b.'); // Thêm chấm xanh dương ở đỉnh
title("y1(n) = x(-n) [Folding]"); 
xlabel("n (samples)"); 
ylabel("Amplitude");

// Mở rộng giới hạn hiển thị trục
a = gca();
a.data_bounds = [min(n1)-0.5, min(y1)-1.5; max(n1)+0.5, max(y1)+1.5];

// Hiển thị giá trị cho y1(n)
for i = 1:length(n1)
    if y1(i) >= 0 then
        xstring(n1(i), y1(i) + 0.5, msprintf("%.1f", y1(i)));
    else
        xstring(n1(i), y1(i) - 1.0, msprintf("%.1f", y1(i)));
    end
end
