// Lab 7 - Bai 2
N = 9;
X = zeros(1, N);
X(1:2:N) = [3.1, 2.5+4.6*%i, -1.7+5.2*%i, 9.3+6.3*%i, 5.5-8*%i];

for k = 1:2:N-1
    X(k+1) = conj(X(N-k+1));
end

disp(X, "Bai 2 - X(k):");
x = fft(X, 1);
if max(abs(imag(x))) > 1e-10 then error("Bai 2 sai"); end
if max(abs(fft(real(x), -1) - X)) > 1e-10 then error("Bai 2 sai"); end
