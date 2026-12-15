-- 战斗_唐不染.lua
-- by: Dan_Deng(2004-04-12)

function OnDeath()
	Uworld123 = GetTask(123)
	if (Uworld123 == 40) then
		SetTask(123,50)
		SetFightState(0)
		Talk(1,"","Tại sao ta lại có thể thua cuộc?!")
		Msg2Player("Bạn đã đánh bại Đường Bất Nhiễm, còn không mau an ủi hắn một tí? ")
		NewWorld(36, 1592, 3193)		-- 送回祭祖厅
	end
end
