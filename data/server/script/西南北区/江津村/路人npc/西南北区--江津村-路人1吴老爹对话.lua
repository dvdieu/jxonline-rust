--西南北区 江津村 路人1吴老爹对话
--江津村新手任务：吴老爹的药
--suyu
-- Update: Dan_Deng(2003-08-11)

function main(sel)
	UTask_world21 = GetTask(49);
	if ((UTask_world21 == 0) and (GetLevel() >= 3)) then		-- 任务启动
		Say("Ta cứ ho mãi không ngớt. Không biết khi nào Hồng Mai mới trở về, tới lúc phải đến Dược điếm hốt thuốc thôi…Khặc...khặc", 2, "Giúp /yes", "Không giúp /no")
	elseif (UTask_world21 == 1) then
		if (HaveItem(179) == 1) then		--判断玩家是否拿到药
			Talk(1,"","Đa tạ hiệp khách! Một ngày nào đó, ta bảo Hồng Mai làm cho ngươi 1 đôi giày!")
			DelItem(179)		--删掉玩家身上的药
			SetTask(49, 3)
			AddNote("Đã thay lão Ngô lấy về 10 viên Xuyên Bối Hoàn, Ngô Hồng Mai sẽ tặng cho một đôi giày để tạ ơn ")
			Msg2Player("Đã thay lão Ngô lấy về 10 viên Xuyên Bối Hoàn, Ngô Hồng Mai sẽ tặng cho một đôi giày để tạ ơn ")
		else
			Talk(1,"","Ngươi có thể đến dược phòng hỏi xem. Từ đây đi về hướng Tây vài bước là tới rồi! …khặc…khặc…Hãy nhớ là 10 viên Xuyên Bối hoàn, phiền ngươi giúp ta!")
		end
	else				-- 非任务对话
		Talk(1,"","Sức khỏe ta và bà nhà đều không khỏe, khuê nữ vì chăm sóc vợ chồng ta mà vẫn chưa lấy chồng, bậc làm cha mẹ như ta thật không phải với con gái mình!")
	end
end;

function yes()
	Talk(1,"","Ngươi có thể đến dược phòng hỏi xem. Từ đây đi về hướng Tây vài bước là tới rồi! …khặc…khặc…Hãy nhớ là 10 viên Xuyên Bối hoàn, phiền ngươi giúp ta!")
	SetTask(49, 1)
	AddNote("Nhận nhiệm vụ thay Ngô lão gia đến tiệm thuốc lấy thuốc ")
	Msg2Player("Nhận nhiệm vụ thay Ngô lão gia đến tiệm thuốc lấy thuốc ")
end;

function no()
end;
