-- 雁荡山迷宫 战斗NPC 蜘蛛01（五毒10级任务、拳倾天下任务）
-- by：Dan_Deng(2003-08-05)

function OnDeath()
	UTask_wu = GetTask(10)
	if (UTask_wu == 10*256+10) then		-- 在任务中，按机率打出（取消机率）。
		AddEventItem(86)			-- 物品蜘蛛
		if (GetItemCount(86) >= 10) then
			Msg2Player("Bạn đã bắt được 10 con nhện độc")
			AddNote("Bạn đã bắt được 10 con nhện độc")
		else
			Msg2Player("Bắt được một con nhện độc")
		end
	elseif (GetTask(75) == 10) and (GetTask(52) == 10) and (random(0,99) < 75) then		-- 拳倾天下任务，按机率得到
		AddEventItem(86)
		if (GetItemCount(86) >= 7) then
			Msg2Player("Đã bắt được 7 con nhện độc, đã có thể quay về, phụng mạng")
		else
			Msg2Player("Bắt được một con nhện độc")
		end
	end
end;
