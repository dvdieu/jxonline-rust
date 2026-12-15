--两湖区 巴陵县 路人9阿芳对话
--巴陵县新手任务：阿芳的嫁妆
--suyu
-- Update: Dan_Deng(2003-08-09)
-- Update: Dan_Deng(2003-09-09) 修改装备属性生成方式

Include("\\script\\global\\itemhead.lua")

function main()
	UTask_world20 = GetTask(48);
	if ((UTask_world20 == 0) and (GetLevel() >= 2)) then		-- 任务启动
		Say("Bố mẹ đã sắp xếp hôn sự cho em,nhưng nhà em nghèo quá, đến một món của hồi môn cho ra dáng cũng không có! Gần đây trong trấn xuất hiện một người thương nhân từ phương xa đến, anh/chị có thể hỏi giúp em xem có món nào giá rẻ một chút không?", 2, "Giúp /yes", "Không giúp /no")
	elseif(UTask_world20 == 1) then
		if(HaveItem(181) == 1) then
			DelItem(181)
			SetTask(48, 3)			-- 任务暂时改为不可重复完成
			Talk(1,"","A! Đôi bông tai này đẹp quá,có lẽ đã tốn của anh/chị không ít tiền! Đây là đôi giày em tự làm, tặng cho anh/chị!")
			AddNote("Đưa đôi bông tai cho A phương, hoàn thành nhiệm vụ. ")
			Msg2Player("Đưa đôi bông tai cho A phương, hoàn thành nhiệm vụ. ")
			p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
			if(GetSex() == 0) then
				AddItem(0, 7, 6, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
				Msg2Player("Nhận được một chiếc khăn ")
			else
				AddItem(0, 7, 8, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
				Msg2Player("Nhận được một chiếc trâm ")
			end
			AddRepute(6)		-- 加声望6点
			Msg2Player("Thanh thế giang hồ của bạn được gia tăng 6 điểm. ")
		else
			Talk(1,"","Người thương nhân đó ở trong thị trấn, làm phiền anh/chị hỏi giúp với. ")
		end
	else				-- 非任务对话
		if (random(0,1) == 0) then
			Talk(1,"","Con gái của ngư dân, cuối cùng cũng gả vào nhà ngư dân, làm vợ của ngư dân. ")
		else
			Talk(1,"","Bố mẹ đã sắp xếp hôn sự cho em, nhưng em không muốn làm vợ một ngư dân, nhưng không còn cách nào khác, lời của cha mẹ không thể cãi lại. ")
		end
	end
end;

function yes()
	Talk(1,"","Người thương nhân đó ở trong thị trấn, làm phiền anh/chị hỏi giúp với. ")
	SetTask(48, 1)
	Msg2Player("Nhận nhiệm vụ: A phương nhờ bạn đi xem thử, xem có món trang sức nào giá rẻ làm của hồi môn được không ")
	AddNote("Nhận nhiệm vụ: A phương nhờ bạn đi xem thử, xem có món trang sức nào giá rẻ làm của hồi môn được không ")
end;

function no()
end;
