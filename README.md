# DSP Lab 7 – Discrete Fourier Transform

Scilab scripts for Exercises 1–8, organized by exercise. No toolbox is required.

## Chạy trên Scilab

1. Giải nén cả thư mục, giữ nguyên `code/` và `run_all.sce`.
2. Mở Scilab (bản có giao diện đồ họa). Chuyển Current directory tới thư mục vừa giải nén.
3. Nhập vào Console:

   ```scilab
   exec("run_all.sce", -1);
   ```

   Hoặc dùng đường dẫn đầy đủ, ví dụ `exec("D:/DSP_lab7/run_all.sce", -1);`.

4. Console in kết quả của 8 bài. Nếu có lỗi kiểm tra, chương trình sẽ dừng. Khi tất cả hoàn thành, thư mục `figures/` chứa 4 file PNG và `scilab_done.txt`.
5. Có thể chạy riêng từng bài, ví dụ `exec("code/bai5.sce", -1);`.

## Kết quả cần đối chiếu

- Bài 1: `[25, 15]`; `[11, -2-i, 5, -2+i]`.
- Bài 2: X(1)=5.5+8i, X(3)=9.3-6.3i, X(5)=-1.7-5.2i, X(7)=2.5-4.6i.
- Bài 3: `[2, 9, 5, 6, 1]`.
- Bài 4 và 6: `[0, 1, 0, 0]`.
- Bài 5: X(2)=-10i, X(18)=10i; các hệ số còn lại gần 0.
- Bài 7: `[1, 2, -4, 0, 4, -2, -1]`.
- Bài 8: Method 2 phải sai; Method 3 và 4 (251 mẫu đầu) phải khớp với `conv` trong ngưỡng `1e-10`. Năm mẫu cuối Method 4 gần 0.

## Báo cáo (nếu tải gói LaTeX)

Gói LaTeX chứa `report.tex` và `figures/`. Ban đầu các PNG là đồ thị đối chiếu được tính bằng NumPy, không phải kết quả xuất trực tiếp từ Scilab. Máy tạo gói không có Scilab và không thể cài thêm qua mạng. Mã `.sce` đã được đối chiếu với tài liệu hàm và kiểm tra thuật toán bằng NumPy, nhưng chưa được thực thi bằng Scilab.

- Chạy `run_all.sce` trong gói LaTeX để thay toàn bộ PNG đối chiếu bằng ảnh Scilab thật. File `figures/scilab_done.txt` chỉ được tạo khi 8 bài hoàn thành; LaTeX dùng file này để chọn ghi chú nguồn ảnh.
- Sau khi chạy, mở cả 4 ảnh PNG kiểm tra rồi upload `report.tex` và toàn bộ `figures/` (gồm `scilab_done.txt`) lên Overleaf. Chọn compiler **XeLaTeX**, main file `report.tex`. Hoặc chạy `xelatex report.tex` hai lần trên máy cài TeX Live.
- Link GitHub dự kiến là `https://github.com/minhmalong/DSP_lab7`. Tạo repository và upload nội dung gói source GitHub; sửa dòng `\newcommand{\RepoLink}{...}` trong `report.tex` nếu URL khác. Khi link đã có thật, có thể bỏ cụm “(đường dẫn repository dự kiến)” ở mục Tài liệu tham khảo.
- `verification.txt` ghi lại kiểm chứng số độc lập, không phải log Scilab.
