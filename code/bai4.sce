// Lab 7 - Bai 4
g = [1 2 1 -1];
h = [0 1/3 -1/3 1/3];
N = length(g);
y = zeros(1, N);

for n = 0:N-1
    for k = 0:N-1
        y(n+1) = y(n+1) + g(k+1)*h(pmodulo(n-k,N)+1);
    end
end

disp(y, "Bai 4 - y(n):");
if max(abs(y - [0 1 0 0])) > 1e-10 then error("Bai 4 sai"); end
