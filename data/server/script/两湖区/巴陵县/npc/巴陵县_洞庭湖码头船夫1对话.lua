--两湖区 巴陵县 洞庭湖码头船夫1对话
-- Update: Dan_Deng(2003-08-21) 降低出村等级要求为5级

function main(sel)
	Say("Cả đời ta đều sống với sông nước! Động Đình hồ không chỗ nào ta không biết! Khách quan muốn đi đâu?", 2, "Đi Thiên Vương đảo /yes", "Không ngồi/no")
end;

function yes()
	if (GetLevel() >= 5) then						--等级达到十级
		if (GetFaction() == "tianwang") then				--如果玩家是天王帮弟子，坐船不收钱
			Say("Huynh đệ của Thiên Vương bang thì đi thuyền miễn phí!", 1, "Xin đa tạ /ok1")
		else	
			Say("Nơi đó hiểm nguy lắm! Nếu khách quan muốn đi xin cho thêm ít tiền!", 1, "Được. /ok2")
		end
	else		
		Talk(1,"","Xin lỗi! Ngươi chưa đến cấp 5, không đủ sức ngồi thuyền đâu!")
	end
end;

function no()
end;

function ok1()
NewWorld(59, 1425, 3472)
SetFightState(0)					--转换为非战斗状态
end;

function ok2()
if (GetCash() >= 100) then							--参考值
	Pay(100)
	NewWorld(59, 1425, 3472)
	SetFightState(0)							--转换为非战斗状态	
else
	Say("Đưa ngươi đi công không vậy gia đình ta chết đói à?", 0)		
end
end;
