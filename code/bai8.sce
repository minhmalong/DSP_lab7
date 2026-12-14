// Lab 7 - Bai 8
out = get_absolute_file_path("bai8.sce") + "../figures/";
if ~isdir(out) then mkdir(out); end

rand("seed", 7);
x = rand(1,126);
g = rand(1,126);

// Method 1
y1 = conv(x,g);

// Method 2
X = fft([x zeros(1,120)],-1);
G = fft([g zeros(1,120)],-1);
y2 = fft(X.*G,1);

// Method 3
X = fft([x zeros(1,125)],-1);
G = fft([g zeros(1,125)],-1);
y3 = fft(X.*G,1);

// Method 4
X = fft([x zeros(1,130)],-1);
G = fft([g zeros(1,130)],-1);
y4 = fft(X.*G,1);

e2 = max(abs(y2-y1(1:246)));
e3 = max(abs(y3-y1));
e4 = max(abs(y4(1:251)-y1));
tail = max(abs(y4(252:256)));
mprintf("Bai 8 - Method 1: %d mau\n",length(y1));
mprintf("Method 2: %d mau, sai so = %.3e\n",length(y2),e2);
mprintf("Method 3: %d mau, sai so = %.3e\n",length(y3),e3);
mprintf("Method 4: %d mau, sai so = %.3e, duoi = %.3e\n",length(y4),e4,tail);
if e2 < 1e-10 | e3 > 1e-10 | e4 > 1e-10 | tail > 1e-10 then
    error("Bai 8: ket qua khong dung du kien");
end

scf(8); clf();
fig = gcf();
fig.axes_size = [850 650];
subplot(3,1,1);
plot2d3((0:245)', abs(y2-y1(1:246))');
xtitle("Bai 8 - Sai so Method 2", "n", "|y2-y1|"); xgrid();
subplot(3,1,2);
plot2d3((0:250)', abs(y3-y1)');
xtitle("Sai so Method 3", "n", "|y3-y1|"); xgrid();
subplot(3,1,3);
plot2d3((0:255)', abs(y4-[y1 zeros(1,5)])');
xtitle("Sai so Method 4 (so voi y1 them 5 mau 0)", "n", "|y4-y1 padded|"); xgrid();
xs2png(8, out + "bai8.png");
