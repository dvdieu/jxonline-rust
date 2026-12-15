-- 冰穴迷宫 战斗NPC 冰穴怪人（昆仑50级任务）
-- by：Dan_Deng(2003-07-31)

function OnDeath()
	if (GetTask(9) == 50*256+127) and (HaveItem(10) == 0) then
		AddEventItem(10)
		AddNote("Đánh bại được quái nhân trong băng động và lấy được nắm tóc trên đầu của hắn ")
		Msg2Player("Đánh bại được quái nhân trong băng động và lấy được nắm tóc trên đầu của hắn ")
	end
end;
