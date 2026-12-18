-- Vũ Di Sơn - Quái nhiệm vụ Ngũ Độc cấp 30: Phản đồ Đầu Mục
-- by: Dan_Deng(2003-08-05)

function OnDeath()
	UTask_wu = GetTask(10)
	if (UTask_wu == 30*256+20) and (HaveItem(221) == 0) and (random(0,99) < 40) then
		AddEventItem(221)
		AddNote("Đánh bại phản đồ, lấy lại được Mộc Hương Đỉnh thật")
		Msg2Player("Đánh bại phản đồ, lấy lại được Mộc Hương Đỉnh thật")
	end
end;
