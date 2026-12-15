--两湖区 巴陵县 路人4小渔对话
--巴陵县新手任务：小渔的爹爹
--suyu
-- Update: Dan_Deng(2003-08-09)
-- Update: Dan_Deng(2003-09-09) 修改装备属性生成方式

Include("\\script\\global\\itemhead.lua")

function main()
	UTask_world18 = GetTask(46);
	if (UTask_world18 == 0) then		-- 任务启动
		Say("Hu!!hu! Bố cháu hôm qua đi đánh cá gặp phải mưa lớn, bây giờ lâm bệnh rồi, bây giờ còn lên cơn sốt nữa. Bố không khỏi bệnh, không thể đi đánh cá, chúng cháu biết ăn cái gì? Cô/chú có thể giúp cháu đến cầu cứu Ngô thần y không? Ông ấy là một người tốt, chắc chắn sẽ giúp!",2,"Giúp /yes","Không giúp /no")
	elseif(UTask_world18 == 1) then		-- 任务完成
		if(HaveItem(180) == 1) then
			Talk(1,"","ồ! Đây là thuốc Tỳ Bà hoàn ư?Như vậy bệnh tình của bố cháu nhất định sẽ khỏi. Cô/chú thật là một người tốt, Cô/chú hãy nhận lấy đôi giày này, của mẹ cháu làm đấy. ")
			DelItem(180)
			SetTask(46, 2)
			AddNote("Đưa Tỳ Bà hoàn của Tiểu Ngư, hoàn thành nhiệm vụ. ")
			Msg2Player("Đưa Tỳ Bà hoàn của Tiểu Ngư, hoàn thành nhiệm vụ. ")
			p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
			if(GetSex() == 0) then
				AddItem(0, 5, 0, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
				Msg2Player("Lấy được đôi giày cỏ ")
			else
				AddItem(0, 5, 2, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
				Msg2Player("Lấy được đôi giày thêu. ")
			end
			AddRepute(5)		-- 加声望6点
			Msg2Player("Danh vọng của bạn tăng thêm 5 điểm")
		else
			SetTask(46, 1)
			Talk(1,"","Cô/chú vẫn chưa tìm được thuốc Tỳ Bà hoàn ư?Bệnh tình của bố cháu biết tính sao bây giờ, huhuhu……")
		end
	else							-- 非任务状态
		if (random(0,1) == 0) then
			Talk(1,"","Bố cháu là ngư dân trên Động Đình hồ,mỗi ngày đều phải ra hồ đánh cá, nếu hôm nào gặp sóng to gió lớn, có khi đến mấy ngày liền không thể về nhà. ")
		else
			Talk(1,"","Cháu rất lo cho bố, nếu cháu là con trai thì tốt quá, lúc đó cháu sẽ giúp bố đánh cá. ")
		end
	end
end;

function yes()
	Talk(1,"","Cháu nhớ lúc trước có nghe đại phu nói uống thuốc Tỳ Bà hoàn sẽ hết sốt, nhưng nhà chúng cháu nghèo quá không thể mua được. ")
	SetTask(46, 1)
	Msg2Player("Tiếp nhận nhiệm vụ: Bố của Tiểu Ngư bị bệnh, giúp ông ấy mua Tỳ Bà hoàn để chữa bệnh. ")
	AddNote("Tiếp nhận nhiệm vụ: Bố của Tiểu Ngư bị bệnh, giúp ông ấy mua Tỳ Bà hoàn để chữa bệnh. ")
end;

function no()
	Talk(1,"","Cháu phải ở đây tiếp tục chờ những người hảo tâm. ")
end;
