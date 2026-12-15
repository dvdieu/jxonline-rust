--description: 天王帮 洞庭湖底第2层水怪　天王50级任务
--author: yuanlan	
--date: 2003/4/28
-- Update: Dan_Deng(2003-08-16)

function OnDeath()
	UTask_tw = GetTask(3);
	if (UTask_tw == 50*256+20) and (HaveItem(95) == 0) and (random(0,99) < 33) then
		AddEventItem(95)
		Msg2Player("Đánh bại thủy quái, lấy được đá ngũ sắc tượng trưng cho hạnh phúc, bình an. ")
--		SetTask(3, 55)
		AddNote("Tìm thấy Thủy quái ở tầng sơn động, đánh bại nó lấy được đá Ngũ Sắc ")
	end
end;
