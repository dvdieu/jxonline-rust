--翠烟门20级任务 大曼陀罗花计时脚本
-- Update: Dan_Deng(2003-09-09)
-- Timer: 8

Include("\\Script\\Global\\TimerHead.lua")

function OnTimer()
	UTask_cy = GetTask(6)
	StopTimer()
	if (UTask_cy == 20*256+20) then		-- 中毒第一阶段到时
		PutMessage("Bạn cảm thấy đầu óc quay cuồng, như vậy xem ra độc tính đã bộc phát rồi đó. ")
		Msg2Player("Bạn cảm thấy đầu óc quay cuồng, như vậy xem ra độc tính đã bộc phát rồi đó. ")
		SetTask(6, 20*256+30)
		SetTimer(3 * CTime * FramePerSec, 8)						--计时器定为半小时（3个时辰）
	elseif (UTask_cy == 20*256+30) then		-- 中毒第二阶段到时
		PutMessage("Bạn cảm thấy tứ chi rã rời, có lẽ độc tính đã ngấm sâu vào. ")
		Msg2Player("Bạn cảm thấy tứ chi rã rời, có lẽ độc tính đã ngấm sâu vào. ")
		SetTask(6, 20*256+40)
		SetTimer(3 * CTime * FramePerSec, 8)						--计时器定为半小时（3个时辰）
	elseif (UTask_cy == 20*256+40) then		-- 中毒第三阶段到时
		PutMessage("Toàn thân bắt đầu bất động, tay chân không còn phản ứng. ")
		Msg2Player("Toàn thân bắt đầu bất động, tay chân không còn phản ứng. ")
		SetTask(6, 20*256+50)
		SetTimer(3 * CTime * FramePerSec, 8)						--计时器定为半小时（3个时辰）
	else							-- 第四阶段超时！毒发身亡！！
		SetTask(6, 20*256+10)
		for i=1,GetItemCount(1) do DelItem(1) end
		PutMessage("Chất độc Hoa Đại Man Đà La đã phát tán, bạn đã chết vì độc phát ")
		Msg2Player("Chất độc Hoa Đại Man Đà La đã phát tán, bạn đã chết vì độc phát ")
		SetFightState(1)
		KillPlayer()
	end
end;
