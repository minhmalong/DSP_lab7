// Lab 7 - Bai 5
out = get_absolute_file_path("bai5.sce") + "../figures/";
if ~isdir(out) then mkdir(out); end

N = 20;
n = 0:N-1;
x = sin(2*%pi*2*n/N);
X = fft(x, -1);
expected = zeros(1,N);
expected(3) = -10*%i;
expected(19) = 10*%i;
disp(X, "Bai 5 - X(k):");
if max(abs(X - expected)) > 1e-10 then error("Bai 5 sai"); end

scf(5); clf();
fig = gcf();
fig.axes_size = [850 700];
subplot(3,1,1);
plot2d3(n', x'); xtitle("Bai 5 - Tin hieu x(n)", "n", "x(n)"); xgrid();
subplot(3,1,2);
plot2d3(n', abs(X)'); xtitle("Pho bien do", "k", "|X(k)|"); xgrid();
subplot(3,1,3);
plot2d3(n', imag(X)'); xtitle("Phan ao cua DFT", "k", "Im(X(k))"); xgrid();
xs2png(5, out + "bai5.png");
