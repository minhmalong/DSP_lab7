// Lab 7 - Bai 6
out = get_absolute_file_path("bai6.sce") + "../figures/";
if ~isdir(out) then mkdir(out); end

function y = circ_direct(x, h)
    N = length(x);
    if length(h) <> N then error("Hai day phai cung do dai"); end
    y = zeros(1,N);
    for n = 0:N-1
        for k = 0:N-1
            y(n+1) = y(n+1) + x(k+1)*h(pmodulo(n-k,N)+1);
        end
    end
endfunction

function y = circ_fft(x, h)
    if length(x) <> length(h) then error("Hai day phai cung do dai"); end
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);
    y = fft(fft(x,-1).*fft(h,-1),1);
endfunction

x = [1 2 1 -1];
h = [0 1/3 -1/3 1/3];
y1 = circ_direct(x,h);
y2 = circ_fft(x,h);
err = max(abs(y1-y2));
disp(y1, "Bai 6 - Tinh truc tiep:");
disp(y2, "Bai 6 - Dung FFT:");
mprintf("Sai so lon nhat: %.3e\n", err);
if err > 1e-10 then error("Bai 6 sai"); end

// Kiem tra them voi day phuc.
a = [1+%i, 2, -1, 3, 0];
b = [2, 0, 1-%i, -2, 1];
if max(abs(circ_direct(a,b)-circ_fft(a,b))) > 1e-10 then
    error("Bai 6 sai voi day phuc");
end

n = 0:length(x)-1;
scf(6); clf();
fig = gcf();
fig.axes_size = [850 550];
subplot(2,1,1);
plot2d3(n', real(y1)'); xtitle("Bai 6 - Tich chap vong truc tiep", "n", "y(n)"); xgrid();
subplot(2,1,2);
plot2d3(n', real(y2)'); xtitle("Tich chap vong bang FFT", "n", "y(n)"); xgrid();
xs2png(6, out + "bai6.png");
