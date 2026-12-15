--西南北区 江津村 路人8吴红梅对话
--江津村新手任务：吴老爹的药
--suyu
-- Update: Dan_Deng(2003-08-11)
-- Update: Dan_Deng(2003-09-09) 修改装备属性生成方式

Include("\\script\\global\\itemhead.lua")

function main(sel)
	UTask_world21 = GetTask(49);
	if (UTask_world21 == 3) then
		Talk(1,"","Đa tạ ngươi đã hốt thuốc cho cha ta! Đây là đôi giày ta mới vừa may xong, nếu ngươi không chê xin hãy cầm lấy!")
		SetTask(49, 10)
		AddRepute(6)
		AddNote("Hoàn thành nhiệm vụ giúp Ngô lão gia bốc thuốc ")
		Msg2Player("Hoàn thành nhiệm vụ giúp Ngô lão gia bốc thuốc ")
		p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
		if(GetSex() == 0)then
			AddItem(0,5,0,1,random(0,4),GetLucky(), p1,p2,p3,p4,p5,p6)
			Msg2Player("Nhận được một đôi giày cỏ ")
		else
			AddItem(0,5,2,1,random(0,4),GetLucky(), p1,p2,p3,p4,p5,p6)
			Msg2Player("Nhận được một đôi giày thêu ")
		end
		Msg2Player("Danh vọng của bạn tăng thêm 6 điểm ")
	else
		Talk(1,"","Mẹ ta muốn ăn thịt heo luộc tỏi, nhưng người bán thịt hình như chưa dọn ra, vậy phải làm thế nào mới được đây!?")
	end
end;
