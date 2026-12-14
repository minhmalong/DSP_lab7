clc;
clear;
root = get_absolute_file_path("run_all.sce");
out = root + "figures/";
if ~isdir(out) then mkdir(out); end
if isfile(out + "scilab_done.txt") then mdelete(out + "scilab_done.txt"); end
for i = 1:8
    exec(root + "code/bai" + string(i) + ".sce", -1);
end
mputl("Scilab run completed", root + "figures/scilab_done.txt");
mprintf("\nHoan thanh 8 bai. Hinh nam trong thu muc figures.\n");
