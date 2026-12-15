-- 龙泉村　路人　孟婆婆
-- by：Dan_Deng(2003-09-16)
Include("\\script\\lib\\awardtemplet.lua")

function main()
if (CalcEquiproomItemCount(6,1,5101,1) >= 1 and GetTask(14) == 120*256) then
Talk(1,"","Xin đa tạ vị đại hiệp phái Vũ Hồn!")
ConsumeEquiproomItem(1,6,1,5101,-1)
SetTask(14,130*256)
Msg2Player("Đã phát vật tư sinh hoạt cho Mạnh Bà Bà.") 
else
Talk(1,"","Long Tuyền thôn trước kia vốn là một nơi yên bình. Từ khi Hoàng đế dời đô, nơi đây bắt đầu loạn, vợ mất chồng, con mất cha ")
end
end;
