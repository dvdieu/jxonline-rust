--西南北区 江津村 路人3虎子对话
--江津村新手任务：虎子的弹弓
--suyu
-- Update: Dan_Deng(2003-08-11)
-- Update: Dan_Deng(2003-09-09) 修改装备属性生成方式

Include("\\script\\global\\itemhead.lua")

function main(sel)
--	UTask_world18 = GetTask(46);
	UTask_world45 = GetTask(45)
	if ((UTask_world45 == 0) and (GetLevel() >= 5)) then		-- 任务启动，需要5级以上
		if(GetSex() == 0)then
			Say("Đại ca! Thợ rèn hứa tặng ta một cây giàn ná, không biết đã làm xong chưa, hãy hỏi ông ấy dùm ta!", 2 , "Giúp /yes", "Không giúp /no")
		else
			Say("Đại tỷ, Thợ rèn sẽ tặng ta một cây giàn ná, không biết đã làm xong chưa, hãy hỏi ông ấy dùm ta!", 2 , "Giúp /yes", "Không giúp /no")
		end
	elseif(UTask_world45 == 10) then
		Talk(1,"","Mau đi hỏi đại thúc làm xong chưa?")
	elseif(UTask_world45 == 20) then
		if(HaveItem(176) == 1) then
			Talk(1,"","Tốt lắm, Tốt lắm! Chút nữa ta sẽ đi tìm Thiên Thiên chơi. Thanh vũ khí này ta tìm được ngoài thôn, ta giữ ở đây chẳng làm gì, thôi thì gửi tặng ngươi!")
			DelItem(176)
			p1,p2,p3,p4,p5,p6 = RndItemProp(6,15)
			AddItem(0,0,random(0,5),2,random(0,4),GetLucky(), p1,p2,p3,p4,p5,p6)		-- 一把随机二级武器
			SetTask(45, 100)
			AddRepute(8)
			AddNote("Hoàn thành nhiệm vụ mang giàn ná về cho Hổ tử ")
			Msg2Player("Mang giàn ná về cho Hổ tử, nhiệm vụ hoàn thành ")
			Msg2Player("Nhận được một binh khí ")
			Msg2Player("Danh vọng của bạn tăng thêm 8 điểm ")
		else
			Talk(1,"","Đợi đại thúc giúp ta làm xong ná, ta muốn đi ra ngoài thôn bắn chim, nhưng không muốn để mẹ ta biết, bà nhất định sẽ không cho ta đi!")
		end
	else
		if (random(0,1) == 0) then
			Talk(1,"","tại ao tuyết vẫn chưa rơi nhỉ? Ta thích nhất là chạy đùa trên tuyết!")
		else
			Talk(1,"","Ai da! Không biết thúc thúc Thợ rèn đã làm ná xong chưa? Tay nghề của đại thúc rất giỏi. Tiệm thiết kiếm nổi tiếng của ông gần xa đều biết tiếng, tạo ra những loại vũ khí tuyệt vời!")
		end
	end
end;

function yes()
	Talk(1,"","Tiệm của thúc thúc Thợ rèn nằm ngay cửa thôn, rất dễ tìm!")
	SetTask(45, 10)
	AddNote("Tiếp nhận nhiệm vụ thay Hổ tử đến hỏi người thợ rèn đã làm xong cây giàn ná chưa ")
	Msg2Player("Tiếp nhận nhiệm vụ thay Hổ tử đến hỏi người thợ rèn đã làm xong cây giàn ná chưa ")
end;

function no()
	Talk(1,"","Ta đi tìm người khác đi hỏi dùm ta!")
end;
