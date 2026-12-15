-- 丐帮 战斗NPC 孟远才 20级任务
-- by：Dan_Deng(2003-07-28)

function OnDeath()
	UTask_gb = GetTask(8);
	if (UTask_gb == 20*256+10) then			--带着20级任务
		Talk(2,"","Ta thay mặt anh em trong bang giáo huấn ngươi. Muốn ngươi phải thường xuyên nếm được mùi vị của sự giáo huấn, nếu như ngươi vẫn còn tiếp tục làm càn, ta sẽ không quan tâm đến chuyện ngươi là thân thích của ai, đánh không thương tiếc!","Ta sợ rồi! Sau này không dám nữa!")
		SetTask(8,20*256+20)
		AddNote("Đã giáo huấn cho Mạnh Viễn Tài một trận nhớ đời ")
		Msg2Player("Đã giáo huấn cho Mạnh Viễn Tài một trận nhớ đời ")
	end
end;
