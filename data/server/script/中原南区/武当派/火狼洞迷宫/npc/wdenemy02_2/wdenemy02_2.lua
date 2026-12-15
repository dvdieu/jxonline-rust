--description: 武当山 火狼洞迷宫敌人
--author: yuanlan	
--date: 2003/5/14
-- Update: Dan_Deng(2003-08-17)

function OnDeath()
	UTask_wd = GetTask(5);
	if (UTask_wd == 20*256+50) and (HaveItem(67) == 0) then
		Talk(2,"","Hu hu hu! Vì cháu cầm chiếc Thiên Tàm này mới bị Sói đỏ lôi đến đây, quẳng đi là xong thôi!","Đừng vứt đi! Hãy đưa cho ta!")
		AddEventItem(67)
		Msg2Player("Cứu được con trai ông Ông chủ tiệm tạp hóa Tương Dương, nó tặng cho bạn 1 cái Thiên Tàm. ")
--		SetTask(5, 26)
		AddNote("Đánh bại sói hoang trong Hỏa Lang động, cứu được con trai ông ông chủ tiệm tạp hóa Tương Dương, có 1 cái Thiên Tàm. ")
	end
end;
