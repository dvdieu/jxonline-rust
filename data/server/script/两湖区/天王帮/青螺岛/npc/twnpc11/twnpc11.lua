--description: 青螺岛码头船夫
--author: yuanlan	
--date: 2003/4/28


function main()

if (GetFaction() == "tianwang") then					--如果玩家是天王帮弟子，坐船不收钱
	Say("Huynh đệ của Thiên Vương bang thì đi thuyền miễn phí!", 2, "Tuân lệnh!/yes", "Không /no")
else	
	Say("Nơi đó hiểm nguy lắm! Nếu khách quan muốn đi xin cho thêm ít tiền!", 2, "toạ /yes1", "Không ngồi/no")
--	Talk(1,"","天王帮众：你不是本帮弟子，怎么混到本帮禁地来的？！")
end;

end;


function yes()
NewWorld(59, 1425, 3472)						--回天王岛
SetFightState(0)							--转换为非战斗状态
end;


function yes1()
if (GetCash() >= 500) then						--参考值
	Pay(500)
	NewWorld(59, 1425, 3472)					--回天王岛
	SetFightState(0)						--转换为非战斗状态
else
	Say("Không tiền mà đòi đi lung tung!", 0)		
end;
end;


function no()
end;
