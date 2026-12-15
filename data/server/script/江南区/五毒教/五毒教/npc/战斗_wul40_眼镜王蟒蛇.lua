-- 五毒金蛇血潭迷宫 战斗NPC 眼镜王蟒蛇01（五毒40级任务）
-- by：Dan_Deng(2003-08-05)

function OnDeath()
	UTask_wu = GetTask(10)
	if (UTask_wu == 40*256+10) and (HaveItem(143) == 0) and (random(0,99) < 60) then		-- 在任务中，按机率打出。
		if (HaveItem(142) == 1) then
			if (random(0,99) < 60) then
				AddEventItem(143)
				DelItem(142)
				AddNote("Bắt lấy Nhãn Kính vương Mãng Xà ")
				Msg2Player("Bạn lại dùng Xạ hương để khống chế nó, và cuối cùng cũng đã bắt được ")
			else
				Msg2Player("Bạn thử dùng Xạ hương để bắt Nhãn Kính vương Mãng Xà, và đã không cẩn thận để nó chạy thoát ")
			end
		else
			Msg2Player("Kịch độc của Nhãn Kính vương Mãng Xà không có thứ nào sánh được. Bạn không có thứ Xạ hương để khắc chế nó thì vô phương bắt được nó ")
		end
	end
end;
