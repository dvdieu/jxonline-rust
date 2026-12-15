--description: 天王帮 天王岛山洞敌人
--author: yuanlan	
--date: 2003/4/24
-- Update: Dan_Deng(2003-08-16)

function OnDeath()
	UTask_tw = GetTask(3)
	if (UTask_tw == 10*256+20) and (GetItemCount("Kê Huyết Thạch ") < 3) then
		AddEventItem(91)
		Msg2Player("Được một viên Kê Huyết Thạch ")
		AddNote("Trong sơn động đảo Thiên Vương tìm được một viên Kê Huyết Thạch. ")
	end
end;	
