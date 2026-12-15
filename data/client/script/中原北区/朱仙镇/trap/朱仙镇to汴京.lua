--中原北区 朱仙镇to汴京
--TrapID：中原北区 59
-- Update: Dan_Deng(2003-08-21) 降低出村等级要求为5级

function main(sel)

if (GetLevel() >= 5) then						--等级达到十级
	SetFightState(1);
	NewWorld(37, 1945, 3855)
else
	Talk(1,"","Phía trước nguy hiểm! Xin hãy quay về rèn luyện thêm!")
	SetPos(1506, 2860)						--走出Trap点
end

end;
