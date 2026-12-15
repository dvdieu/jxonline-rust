-- 战斗_云不邪.lua 战斗云不邪死亡脚本
-- By: Xiao_Yang(2004-04-29)

function OnDeath()
	if (GetTask(124) == 35) then
		AddEventItem(387)
		SetTask(124,40)
		Talk(1,"","Ngươi. Thật quá ác độc! ")
		Msg2Player("Bạn đánh bại Vân Bất Tà. Lục soát trong người hắn tìm thấy thuốc giải Kỳ Độc Âm Dương Tiếu  ")
		SetFightState(0)
		NewWorld(185,1612,3204)
	end
end
