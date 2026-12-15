--少林后山密室 内室 小窗前的对话
-- by：Dan_Deng(2003-08-04)

function main(sel)
	UTask_sl = GetTask(7)
	if (UTask_sl >= 40*256+20) and (UTask_sl < 50*256) then		-- 必须在任务中才能进入，并且每次进入都要回答问题
		Say("Bần tăng đang bế quan tu luyện, nếu có muốn truyền lời cho bọn họ thì thông qua hai câu khẩu quyết này! Nghe kỹ đây!",4,"án Ma Ni Bát Mê Hồng /L40_S2_wrong","Hồng Bối Mê Ma Ni án /L40_S2_wrong","Bát Mê Ni Hồng án Ma /L40_S2_wrong","án Bát Ni Ma Mê Hồng. /L40_S2_correct")
	elseif (UTask_sl == 40*256+50) then
		Talk(3,"","Khẩu quyết quan trọng thế này sao ngươi có thể quên được? Ta nói lại một lần hãy nhớ kỹ đó!","Câu thứ nhất là: Thế gian vô thường, Quốc Thổ Nguy Quỳ, câu thứ hai là: Tứ Đại Khổ Không, Ngũ Dương Vô Ngã, câu thứ 3 là: Sanh Diệt Biến Thăng, Hư Ngụy Vô Chủ, câu thứ 4 là: Tâm Thị ác Nguyên, Hình Vi Tội Tẩu, câu thứ 5 là: Như Thị Quan Sát, Tiêm Ly Sinh Tử.","Lần này đừng quên nữa đó! Đi đi!")
	else
		Msg2Player("Thần tăng đang bế quan tập luyện nơi đây, xin đừng làm phiền ")
	end
end;

function L40_S2_correct()
	Talk(9,"L50_step2","Đệ tử cầu kiến Sư thúc tổ!","Có chuyện gì?","Chưởng môn phái đệ tử đến thỉnh mời hai vị Sư thúc tổ xuất quan, bàn cách cục thế thiên hạ.","Không Tịch: Thiên hạ hai chữ hai người chúng ta không hiểu, người chuyển giúp 5 câu này cho chưởng môn, ông ta sẽ hiểu rõ.","Câu thứ nhất: Thế Gian Vô Thường, Quốc Thổ Nguy Quỳ,","Không Tịch: Câu thứ hai: Tứ Đại Khổ Không, Ngũ Dương Vô Ngã,","Câu thứ ba: Sinh Diệt Biến Thăng, Hư Ngụy Vô Chủ,","Không Tịch: Câu thứ tư là: Tâm Thị ác Nguyên, Hình Vi Tội Tẩu,","Câu thứ năm là: Như Thị Quan Sát, Tiêm Ly Sinh Tử.")
end;

function L40_S2_wrong()
	Talk(1,"","Sau khi đọc xong khẩu quyết cảnh cửa nhỏ không lung lay chút nào, có phải bạn đã niệm sai không?")
end;

function L50_step2()
	Talk(1,"","Thứ tự của năm câu khẩu quyết này phải nhớ rõ đó! Đi đi!")
	SetTask(7,40*256+50)
	AddNote("Gặp Tịch Diệt Nhị Tăng cầu truyền đạt lại chỉ thị cho phương Trượng. ")
	Msg2Player("Gặp Tịch Diệt Nhị Tăng cầu truyền đạt lại chỉ thị cho phương Trượng. ")
end;
