--中原北区 少林派to少林密室
--Trap ID：中原北区 67
-- by：Dan_Deng(2003-08-04)

function main(sel)
	UTask_sl = GetTask(7)
	if (GetSeries() == 0) and (GetFaction() == "shaolin") then
		if (UTask_sl == 40*256+10) then
			SetTaskTemp(43,0)		-- 临时变量暂定为43，要三个问题答对（临时变量值为3）方可进入密室。
			Talk(1,"L40_sele1_1","Trước Thạch môn có khắc mấy hàng chữ: Muốn vào mật thất, phải trả lời 3 câu hỏi dưới đây!")
		elseif (UTask_sl >= 40*256+10) then
			NewWorld(113, 1675, 3361)
		else
			Msg2Player("Cấm địa của bổn phái, không được vào! ")
		end
	else
		Msg2Player("Nơi đây là cấm địa của bổn phái, người ngoài không được vào! ")
	end
--	AddTermini(47)		--这是什么东西？
end;

function L40_sele1_1()
	Say("Câu thứ nhất: Năm xưa Đường Huyền Trang mang từ Thiên Trúc bộ kinh là: ",2,"Đại Thừa Phật Kinh /L40_S1_correct1","Tiểu Thừa Phật Kinh /L40_sele1_2")
end;

function L40_S1_correct1()
	SetTaskTemp(43,GetTaskTemp(43) + 1)		-- 答对一个问题值加1，三个全对方可进入
	L40_sele1_2()
end;

function L40_sele1_2()
	Say("Câu thứ 2: Xá Lị của Phật tổ là:",2,"Sau khi Phật Tổ về cõi Niết Bàn tự động hóa thành /L40_sele1_3","Do chính thân Phật Tổ thiêu cháy mà thành /L40_S1_correct2")
end;

function L40_S1_correct2()
	SetTaskTemp(43,GetTaskTemp(43) + 1)		-- 答对一个问题值加1，三个全对方可进入
	L40_sele1_3()
end;

function L40_sele1_3()
	Say("Câu thứ 3: Phật pháp của bổn tự là thuộc:",3,"Thiền Tông /L40_S1_correct3","Mật Tông /L40_sele1_result","Luật Tông /L40_sele1_result")
end;

function L40_S1_correct3()
	SetTaskTemp(43,GetTaskTemp(43) + 1)		-- 答对一个问题值加1，三个全对方可进入
	L40_sele1_result()
end;

function L40_sele1_result()
	if (GetTaskTemp(43) >= 3) then
		SetTaskTemp(43,0)				--每次进入要重打二门的口诀
		Talk(1,"","Trả lời đúng 3 đáp án, thạch môn lập tức chuyển động mở ra 1 lối đi")
		NewWorld(113, 1675, 3361);
	else
		SetTaskTemp(43,0)				--每次进入要重打二门的口诀
		Talk(1,"","Trả lời đúng 3 đáp án, nhưng hầu như thạch môn vẫn trơ trơ ")
--		SetPos()		--把玩家移出trap点
	end
end;
