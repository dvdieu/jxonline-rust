--description: 七杀洞死囚7　天忍10级任务
--author: yuanlan	
--date: 2003/5/18
-- Update: Dan_Deng(2003-08-14)

function OnDeath()
	UTask_tr = GetTask(4)
	if ((UTask_tr == 10*256+50) and (HaveItem(57) == 0)) then
		AddEventItem(57)
		Msg2Player("Lấy được mảnh thứ bảy của lệnh bài. ")
		AddNote("Lấy được mảnh thứ bảy của lệnh bài trong Thất Sát động. ")
	end
end;
