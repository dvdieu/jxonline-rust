-- 塔林迷宫 战斗NPC ？？ 30级任务
-- by：Dan_Deng(2003-08-01)

function OnDeath()
	UTask_sl = GetTask(7);
	if (UTask_sl == 30*256+10) and (random(0,99) < 50) then
		SetTask(7,30*256+20)
		Msg2Player("Thì ra kẻ hành tung bí mật này là tay chân của người Kim, đồng đảng của chúng đã lấy cắp Bát Nhã Ba La Mật Đa Tâm Kinh, chạy đến Kim Quang động phía tây Bắc Kiếm Các. ")
		AddNote("Người hành tung bí mật ở Tháp Lâm là tay chân của người Kim, đồng đảng của chúng đã lấy cắp Bát Nhã Ba La Mật Đa Tâm Kinh, chạy đến Kim Quang động phía Tây Bắc Kiếm Các. ")
	end
end;
