--description: 唐门怪石阵敌人1 20级任务
--author: yuanlan	
--date: 2003/3/11
-- Update: Dan_Deng(2003-08-13)

function OnDeath()
	UTask_tm = GetTask(2);
	if ((UTask_tm == 20*256+20) and ( HaveItem(37) == 0)) then		--没有怪石阵丝帕一
		AddEventItem(37)
		Msg2Player("Có được tấm khăn lụa, trên ghi chữ Thiện ")
		AddNote("Có được tấm khăn lụa, trên ghi chữ Thiện ")
	end
end;
