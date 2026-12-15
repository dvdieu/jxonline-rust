-- 丐帮秘洞 宝箱2 出师任务（二楼，两个，对应布袋3）
-- by：Dan_Deng(2003-07-29)

function main()
	UTask_gb = GetTask(8);
	if (UTask_gb == 60*256+10) then
		if (HaveItem(208) == 0) and (random(0,99) < 50) then
			Msg2Player("Bạn mở chiếc rương đó ra, lấy được một cái túi vải ")
			AddEventItem(208)
			AddNote("Lấy được chiếc túi thứ ba ")
		else
			Msg2Player("Chiếc rương này không có gì ")
		end
	else
		Talk(1,"","Bảo rương này đã khóa rồi")
	end
end;
