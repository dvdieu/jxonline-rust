-- 见性峰山洞迷宫 战斗NPC 山贼首领 昆仑40级任务
-- by：Dan_Deng(2003-07-30)

function OnDeath()
	UTask_kl = GetTask(9);
	if (UTask_kl == 40*256+20) and (HaveItem(212) == 0) and (random(0,99) < 30) then
		AddEventItem(212)
		Msg2Player("Lấy được 1 chiếc chìa khóa ")
		AddNote("Bạn lấy trong người tên thủ lĩnh của sơn tặc ra 1 chiếc chìa khóa ")
	end
end;
