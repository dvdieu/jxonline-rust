--description: 青螺岛山洞敌人
--author: yuanlan	
--date: 2003/4/28
-- Update: Dan_Deng(2003-08-16)

function OnDeath()
	UTask_tw = GetTask(3);
	if (UTask_tw == 60*256+40) and (HaveItem(96) == 0) and (random(0,99) < 25) then
		AddEventItem(96)
		Msg2Player("Đoạt lại Thiên Vương Di Thư từ tay bọn sát thủ Kim quốc. ")
--		SetTask(3, 66)
		AddNote("Trong sơn động Thanh Loa đảo, đánh bại tên cầm đầu bọn sát thủ Đồ Nhân, đoạt lại Thiên Vương Di Thư. ")
	end
end;	
