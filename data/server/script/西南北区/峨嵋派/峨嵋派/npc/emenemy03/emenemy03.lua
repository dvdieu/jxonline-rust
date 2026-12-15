--description: 峨嵋派火狐水面敌人
--author: yuanlan	
--date: 2003/3/5
-- Update: Dan_Deng(2003-08-12)

function OnDeath()
	UTask_em = GetTask(1)
	if (UTask_em == 30*256+50) and (HaveItem(120) == 0) and (random(0,99) < 50) then
		if (HaveItem(119) == 0) then			--没有鸡腿
			Msg2Player("Phát hiện ra Hỏa Hồ, nhưng không có đùi gà, Hỏa Hồ không chịu đi theo người lạ. ")
		else							--有鸡腿		
			DelItem(119)
			AddEventItem(120) 
			Msg2Player("Cứu thoát Hỏa Hồ ")
--			SetTask(1, 38)
			AddNote("Tại hồ cá sấu ở hậu sơn, đánh bại rắn mối, tìm thấy Hỏa Hồ. ")
		end			
	end
end;	
