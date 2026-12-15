--description: 武当山 火狼洞迷宫敌人
--author: yuanlan	
--date: 2003/5/14
-- Update: Dan_Deng(2003-08-17)

function OnDeath()
	UTask_wd = GetTask(5);
	if (UTask_wd == 20*256+20) and (HaveItem(66) == 0) then
		AddEventItem(66)
		Msg2Player("Tìm được Thiên Tàm đạo bào bị rách. ")
--	SetTask(5, 23)	
		AddNote("Vào Hỏa Lang động, đánh bại sói lửa lấy được Thiên Tàm đạo bào bị cắn rách. ")
	end
end;
