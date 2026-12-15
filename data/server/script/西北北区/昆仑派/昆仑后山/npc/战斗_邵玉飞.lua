function OnDeath()
	Uworld130 = GetTask(130)
	if (Uworld130 == 30) then
		SetTask(130,33)
		Msg2Player("Đánh bại Thiệu Ngọc Phi ")
	elseif (Uworld130 == 36) then
		SetTask(130,40)
		AddNote("Chiến thắng Ngư, Thiệu 2 người, quay về Thán Tức Lão Nhân ")
		Talk(3,"Uworld130_good","Tại hạ không có ý làm tổn thương 2 vị, từ giờ về sau đừng làm những chuyện dại dột như thế nữa.","Ngư Tố Chân:","Dạ! Dạ! Đại hiệp an tâm, chúng ta sẽ không dám nữa!")
	end
end

function Uworld130_good()
	Msg2Player("Chiến thắng Ngư, Thiệu 2 người, quay về Thán Tức Lão Nhân ")
	SetFightState(0)
	NewWorld(131,1530,3228)			-- 自动送到叹息老人处
end
