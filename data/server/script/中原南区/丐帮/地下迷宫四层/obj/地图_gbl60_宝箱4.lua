-- 丐帮秘洞 宝箱4 出师任务（四楼，一个，对应布袋6、布袋7）
-- by：Dan_Deng(2003-07-29)

function main()
	UTask_gb = GetTask(8);
	if ((UTask_gb == 60*256+10) and (HaveItem(204) == 1)) then
		Msg2Player("Bạn thử dùngchìa khóamở chiếc rương ")
		DelItem(204)
		if (HaveItem(206) == 0) then
			AddEventItem(206)
			AddNote("Bạn lấy được túi vải thứ sáu ")
			Msg2Player("Bạn lấy được một chiếc túi vải ")
		elseif (HaveItem(207) == 0) then
			AddEventItem(207)
			AddNote("Bạn lấy được túi vải thứ bảy ")
			Msg2Player("Bạn lấy được một chiếc túi vải ")
		else
			Msg2Player("Bạn thất vọng vì chiếc rương này trống rỗng.")
		end
	else
		Talk(1,"","Bảo rương này đã khóa rồi")
	end
end;
