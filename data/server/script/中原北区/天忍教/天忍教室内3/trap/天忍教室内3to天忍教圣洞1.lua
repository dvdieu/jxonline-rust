--description: 中原北区 天忍教室内3to天忍教圣洞1 天忍教出师任务
--author: yuanlan	
--date: 2003/5/20
--Trap ID：中原北区 5
-- Update: Dan_Deng(2003-08-14)

function main(sel)
	UTask_tr = GetTask(4);
--	if (GetFaction() ~= "tianren") then
	if (UTask_tr >= 60*256+50) and (GetFaction() == "tianren") then
		NewWorld(51, 1666, 3291)
		SetFightState(1)						--玩家转换成战斗状态
	elseif (UTask_tr > 60*256) and (UTask_tr < 60*256+50) then
		Talk(1,"","Bạn chưa đưa 5 thanh đoản kiếm cho Hoàn Nhan Hùng Liệt, chưa thể vào Thánh động.")
		SetPos(1749, 3081)						--设置走出Trap点
	else
		Talk(1,"","Đây là Thánh động Thiên Nhẫn giáo, những người đã vào không thể trở ra.")
		SetPos(1749, 3081)						--设置走出Trap点
	end
end;
