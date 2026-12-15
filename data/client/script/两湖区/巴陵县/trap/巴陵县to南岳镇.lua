--两湖区 巴陵县to南岳镇
--TrapID：两湖区 80
-- Update: Dan_Deng(2003-08-21) 降低出村等级要求为5级

function main(sel)
if (GetLevel() >= 5) then						--等级达到十级
	SetFightState(1);
	NewWorld(54, 1471 ,2992)
else
	Talk(1,"","Phía trước nguy hiểm! Xin hãy quay về rèn luyện thêm!")
	SetPos(1808, 3456)						--走出Trap点
end

end;
