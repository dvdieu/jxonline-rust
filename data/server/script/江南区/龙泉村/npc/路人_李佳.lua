-- 龙泉村　路人　李佳
-- by：Dan_Deng(2003-09-16)
Include("\\script\\lib\\awardtemplet.lua")

function main()
if (CalcEquiproomItemCount(6,1,5101,1) >= 1 and GetTask(14) == 130*256) then
Talk(1,"","Xin đa tạ vị đại hiệp phái Vũ Hồn!")
ConsumeEquiproomItem(1,6,1,5101,-1)
SetTask(14,140*256)
Msg2Player("Đã phát vật tư sinh hoạt cho Lý Giai.") 
else
Talk(1,"","Cha mẹ ta mất sớm, đại ca sung quân đánh trận, may nhờ có Hồng Tụ nuôi dưỡng, nếu không ta đã trở thành một người cô độc")
end
end;
