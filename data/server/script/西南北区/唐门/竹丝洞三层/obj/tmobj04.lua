--description: 唐门出师任务 竹丝洞第三层宝箱
--author: yuanlan	
--date: 2003/3/13
-- Update: Dan_Deng(2003-08-13)

function main()

	UTask_tm = GetTask(2)
	if (UTask_tm == 60*256+60) then
		if (HaveItem(49) == 0) then 
			Say("1 vạn lượng.", 2, "Cần /accept", "Không cần /refuse")
		else
			Talk(1,"","Bạn đã mở 1 rương khác nên không thể mở lại rương này!")
		end
	elseif (UTask_tm == 60*256+70) then
		Talk(1,"","Bảo rương đã rỗng")
	else
		Talk(1,"","Bạn thử mở rương báu, nhưng hình như nó đã bị rỉ sét!")
	end
end;

function accept()
	Earn(10000)
	SetTask(2, 60*256+70)
	AddNote("Lấy được một vạn lượng trong rương báu tại tầng thứ 3 của Trúc Tơ Động. ")
	Msg2Player("Nhận được một vạn lượng bạc ")
end;

function refuse()
end;
