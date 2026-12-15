-- 龙门镇快活林迷宫 战斗NPC 金丝猴王 入门任务
-- by：Dan_Deng(2003-07-30)

function OnDeath()
	Uworld31 = GetByte(GetTask(31),2)
	if (Uworld31 == 10) then
		if (HaveItem(8) == 0) and (HaveItem(117) == 1) then
			DelItem(117)
			AddEventItem(8)
			Msg2Player("Kim Tơ Hầu bấu chặt sơn Lý Hồng không buông, bạn thừa cơ bắt lấy Kim Tơ Hầu. ")
			AddNote("Bắt được Kim Tơ Hầu. ")
		else
			Msg2Player("Kim Tơ Hầu thừa lúc bạn nhất thời lơ đễnh lẻn mất. ")
		end
	end
end;
