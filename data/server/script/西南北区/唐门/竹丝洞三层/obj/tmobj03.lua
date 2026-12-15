--description: 唐门出师任务 竹丝洞第三层宝箱
--author: yuanlan	
--date: 2003/3/13
-- Update: Dan_Deng(2003-08-13)

function main()
	UTask_tm = GetTask(2)
	if (UTask_tm == 60*256+60) then
		if (HaveItem(49) == 0) then 
			Say("Trong rương có 1 thanh kiếm bị sét ", 2, "Cần /accept", "Không cần /refuse")
		else
			Talk(1,"","Bảo rương đã rỗng")
		end
	elseif (UTask_tm == 60*256+70) then 
		Talk(1,"","Bạn đã mở 1 rương khác nên không thể mở lại rương này!")
	else
		Talk(1,"","Bạn thử mở rương báu, nhưng hình như nó đã bị rỉ sét!")
	end
end;

function accept()
	AddEventItem(49)
	Msg2Player("Đoạt được Thất Tinh Tuyệt Mệnh Kiếm ")
--	SetTask(2, 67)
	AddNote("Tại tầng thứ 3 của Trúc Tơ Động có 2 rương báu đánh vỡ 1 rương báu, sẽ được Thất Tinh Tuyệt Mệnh Kiếm. ")
end;

function refuse()
end;
