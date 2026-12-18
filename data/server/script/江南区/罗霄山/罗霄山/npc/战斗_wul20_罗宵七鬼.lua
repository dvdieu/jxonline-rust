-- La Tiêu Sơn - Quái nhiệm vụ Ngũ Độc cấp 20: La Tiêu Thất Quỷ
-- by: Dan_Deng(2003-08-05)

function OnDeath()
	UTask_wu = GetTask(10)
	i = GetItemCount(85)
	if (UTask_wu == 20*256+10) and (i < 7) then
		AddEventItem(85)
		local cur = GetItemCount(85)
		if (cur >= 7) then
			Msg2Player("Bạn đã đánh bại La Tiêu Thất Quỷ, thu đủ 7/7 thủ cấp! Hãy quay về gặp Bạch Doanh Doanh trả nhiệm vụ.")
			AddNote("Đã thu đủ 7 thủ cấp La Tiêu Thất Quỷ, quay về Ngân Thiềm Trại gặp Bạch Doanh Doanh trả nhiệm vụ.")
		else
			Msg2Player("Nhận được một thủ cấp La Tiêu Thất Quỷ (" .. cur .. "/7).")
		end
	end
end;
