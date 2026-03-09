// Exercise 4: Unit ramp signal
n = -5:5;

// Nhân vector n với Unit step signal
// Sử dụng toán tử .* để nhân tương ứng từng phần tử
ur = n .* bool2s(n >= 0);

scf(); // Mở cửa sổ mới
plot2d3('gnn', n, ur);
title("Unit Ramp Signal ur(n)");
xlabel("n (samples)");
ylabel("Amplitude");
