-- 丐帮秘洞 宝箱1 出师任务（一楼，一个，对应布袋1、布袋2）
-- by：Dan_Deng(2003-07-29)

function main()
	UTask_gb = GetTask(8);
	if (UTask_gb == 60*256+10) and (HaveItem(203) == 1) then
		Msg2Player("Bạn thử dùngchìa khóamở chiếc rương ")
		DelItem(203)
		i = 0
		if ((HaveItem(211) == 0) and (random(0,99) < 60)) then
			AddEventItem(211)
			AddNote("Lấy được chiếc túi thứ nhất ")
			i = i + 1
		end
		if ((HaveItem(201) == 0) and (random(0,99) < 60)) then
			AddEventItem(201)
			AddNote("Lấy được chiếc túi thứ hai ")
			i = i + 1
		end
		if (i == 2) then
			Msg2Player("Bạn lấy được 2 chiếc túi vải ")			
		elseif (i == 1) then
			Msg2Player("Bạn lấy được một chiếc túi vải ")			
		else
			Msg2Player("Bạn thất vọng vì chiếc rương này trống rỗng.")
		end
	else
		Talk(1,"","Bảo rương này đã khóa rồi")
	end
end;
