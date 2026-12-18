-- Vũ Di Sơn - Quái nhiệm vụ Ngũ Độc cấp 30: Phản đồ
-- by: Dan_Deng(2003-08-05)

function OnDeath()
	UTask_wu = GetTask(10)
	if (UTask_wu >= 30*256+10) and (UTask_wu < 40*256) and (HaveItem(87) == 0) and (random(0,99) < 50) then
		AddEventItem(87)
		if (UTask_wu == 30*256+10) then
			AddNote("Nhận được Mộc Hương Đỉnh")
			Msg2Player("Nhận được Mộc Hương Đỉnh")
		else
			Msg2Player("Chỉ là Mộc Hương Đỉnh giả")
		end
	end
end;
