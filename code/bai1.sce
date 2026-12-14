// Lab 7 - Bai 1
x = [20 5];
X = fft(x, -1);
disp(X, "Bai 1a - X(k):");
if max(abs(X - [25 15])) > 1e-10 then error("Bai 1a sai"); end

x = [3 2 5 1];
X = fft(x, -1);
disp(X, "Bai 1b - X(k):");
if max(abs(X - [11, -2-%i, 5, -2+%i])) > 1e-10 then error("Bai 1b sai"); end
