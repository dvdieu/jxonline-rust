-- 龙泉村　路人　章爷爷
-- by：Dan_Deng(2003-09-16)
Include("\\script\\lib\\awardtemplet.lua")

function main()
if (CalcEquiproomItemCount(6,1,5101,1) >= 1 and GetTask(14) == 140*256) then
Talk(1,"","Xin đa tạ vị đại hiệp phái Vũ Hồn!")
ConsumeEquiproomItem(1,6,1,5101,-1)
SetTask(14,150*256)
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,5102,1,0,0},nCount = 1, nBindState=-2},"Thư Cảm Tạ",1);
Msg2Player("Đã phát vật tư sinh hoạt cho Tân Gia Gia. Hãy quay về báo cáo với Nhạc Đình.") 
else
Talk(1,"","Long xuất Vu thử, Tuyền động vu thứ. Long Tuyền thôn của chúng ta vốn là nơi địa linh nhân kiệt. Ttrước đây ta đã xem bói, quẻ nói rằng nơi đây ngày sau sẽ xuất hiện đại anh hùng ")
end
end;
