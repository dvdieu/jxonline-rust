-- 丐帮秘洞 宝箱3 出师任务（四楼，两个，对应布袋4、布袋5）
-- by：Dan_Deng(2003-07-29)

function main()
	UTask_gb = GetTask(8);
	if (UTask_gb == 60*256+10) then
		Msg2Player("Mở bảo rương ra.")
		i = 0
		if ((HaveItem(209) == 0) and (random(0,99) < 40)) then
			AddEventItem(209)
			AddNote("Bạn lấy được 4 chiếc túi vải ")
			i = i + 1
		end
		if ((HaveItem(210) == 0) and (random(0,99) < 40)) then
			AddEventItem(210)
			AddNote("Bạn lấy được 5 chiếc túi vải ")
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
