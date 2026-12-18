Include("\\script\\global\\global_zahuodian.lua");
Include("\\script\\dailogsys\\dailogsay.lua")

function main(sel)
if (GetTask(169) == 41)  then
	Say("Bổn tiệm tuy nhỏ nhưng thứ gì cũng có. Khách quan muốn mua gì? ", 3, "Xin hỏi ông chủ ở đây có bán dụng cụ đánh cờ không/nv4xHS", "Giao dịch/yes", "Không giao dịch/no");
else
	Say("Bổn tiệm tuy nhỏ nhưng thứ gì cũng có. Khách quan muốn mua gì? ", 2, "Giao dịch/yes", "Không giao dịch/no");
end
end;

function nv4xHS()
Talk(1,"","Tiệm tạp hóa: Các vị đại hiệp, ở đây có đủ loại hàng hóa, đều là những vật phẩm cần thiết cho quá trình bôn tẩu, nhưng những món đồ chơi cao cấp như dụng cụ đánh cờ thì ta không có. Ở Phượng Tường có một vị Lưu Viên Ngoại nổi tiếng là thích nghệ thuật")
AddNote("Tiệm tạp hóa nhờ đại hiệp hỏi thăm Lưu Viên Ngoại.")
Msg2Player("Tiệm tạp hóa nhờ đại hiệp hỏi thăm Lưu Viên Ngoại tại <color=yellow>Phượng Tường 199/207.")
SetTask(169,42)
end;

function yes()
Sale(20);
end;

function no()
end;
