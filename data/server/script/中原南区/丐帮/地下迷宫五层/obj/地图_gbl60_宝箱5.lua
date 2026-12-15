-- 丐帮秘洞 宝箱5 出师任务（五楼，两个，对应布袋8、布袋9）
-- by：Dan_Deng(2003-07-29)

function main()
	UTask_gb = GetTask(8);
	if ((UTask_gb == 60*256+10) and (HaveItem(202) == 1)) then
		Msg2Player("Bạn thử dùngchìa khóamở chiếc rương ")
		DelItem(202)
		i = 0
		if (HaveItem(200) == 0) and (random(0,99) < 30) then
			AddEventItem(200)
			AddNote("Lấy được chiếc túi thứ 8 ")
			i = i + 1
		end
		if (HaveItem(205) == 0) and (random(0,99) < 30) then
			AddEventItem(205)
			AddNote("Lấy được chiếc túi thứ 9 ")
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
