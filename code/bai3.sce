// Lab 7 - Bai 3
N = 5;
n = 0:N-1;
X = [5 6 1 2 9];
x = fft(X, 1);
W = exp(-2*%pi*%i/N);
g = x .* W.^(-2*n);
G = fft(g, -1);

disp(G, "Bai 3 - G(k):");
if max(abs(G - [2 9 5 6 1])) > 1e-10 then error("Bai 3 sai"); end
