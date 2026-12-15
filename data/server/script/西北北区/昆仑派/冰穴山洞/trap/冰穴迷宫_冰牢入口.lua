--冰穴迷宫 冰牢入口 trap
-- by：Dan_Deng(2003-07-31)

function main(sel)
	UTask_kl = GetTask(9)
	if (UTask_kl == 50*256+64) and (HaveItem(213) == 1) and (HaveItem(10) == 0) then		-- 昆仑50级任务中
		SetTask(9,50*256+128)
		DelItem(213)		-- 钥匙应使用ID号
		Msg2Player("Bạn dùng chìa khóa mở được cánh cửa băng lao ")
		AddNote("Bạn dùng chìa khóa mở được cánh cửa băng lao ")
	elseif (UTask_kl == 50*256+128) then
--		SetPos()
		Msg2Player("Bạn đi vào trong băng lao ")
	else
		Msg2Player("Cửa nhà lao đang bị khóa ")
	end
end;
