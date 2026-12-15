--description: 天忍教圣洞二层宝箱 天忍教出师任务
--author: yuanlan	
--date: 2003/5/20
-- Update: Dan_Deng(2003-08-14)

function main()
	UTask_tr = GetTask(4)
	if (UTask_tr == 60*256+70) then
		if (HaveItem(132) == 1) then
			Talk(1,"","Bảo rương đã rỗng")
		elseif (HaveItem(102) == 1) then
			DelItem(102)
			AddEventItem(132)
--			SetTask(4, 68)
			AddNote("Mở rương báu, lấy được Thiên Nhẫn thánh thưsách da dê. ")
			Msg2Player("Mở rương báu, lấy được một quyển sách da dê. ")
		else
			Talk(1,"","Không có chìa khóa, không mở được rương.")
		end
	else
		Talk(1,"","Không có chìa khóa, không mở được rương.")
	end
end;
