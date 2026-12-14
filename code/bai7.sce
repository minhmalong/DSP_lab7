// Lab 7 - Bai 7
out = get_absolute_file_path("bai7.sce") + "../figures/";
if ~isdir(out) then mkdir(out); end

function y = linear_fft(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);
    N = length(x)+length(h)-1;
    X = fft([x zeros(1,N-length(x))],-1);
    H = fft([h zeros(1,N-length(h))],-1);
    y = fft(X.*H,1);
endfunction

x = [1 2 -3 2 1];
h = [1 0 -1];
y1 = conv(x,h);
y2 = linear_fft(x,h);
err = max(abs(y1-y2));
disp(y1, "Bai 7 - conv:");
disp(y2, "Bai 7 - FFT:");
mprintf("Sai so lon nhat: %.3e\n",err);
if err > 1e-10 then error("Bai 7 sai"); end

a = [1+%i, 2, -1];
b = [2, 0, 1-%i, -2];
if max(abs(conv(a,b)-linear_fft(a,b))) > 1e-10 then
    error("Bai 7 sai voi day phuc");
end

n = 0:length(y1)-1;
scf(7); clf();
fig = gcf();
fig.axes_size = [850 550];
subplot(2,1,1);
plot2d3(n', real(y1)'); xtitle("Bai 7 - Tich chap tuyen tinh bang conv", "n", "y(n)"); xgrid();
subplot(2,1,2);
plot2d3(n', real(y2)'); xtitle("Tich chap tuyen tinh bang FFT", "n", "y(n)"); xgrid();
xs2png(7, out + "bai7.png");
