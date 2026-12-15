-- 龙泉村　路人　谢青眉
-- by：Dan_Deng(2003-09-16)
Include("\\script\\lib\\awardtemplet.lua")

function main()
if (CalcEquiproomItemCount(6,1,5101,1) >= 1 and GetTask(14) == 110*256) then
Talk(1,"","Xin đa tạ vị đại hiệp phái Vũ Hồn!")
ConsumeEquiproomItem(1,6,1,5101,-1)
SetTask(14,120*256)
Msg2Player("Đã phát vật tư sinh hoạt cho Tạ Thanh My.") 
else
Talk(1,"","Trai tráng trong thôn của ta hầu như đều bị bắt đi lính hết rồi. Còn sống trở lại không được mấy người. Chồng ta đã chết từ hai năm trước. Môt mình ta nuôi con thật không đơn giản. Muốn học theo Khổng giáo thật không dễ chút nào")
end
end;
