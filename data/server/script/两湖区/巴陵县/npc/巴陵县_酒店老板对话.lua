--description: 两湖区 巴陵县 酒店老板对话 天王入门任务
--author: yuanlan	
--date: 2003/4/24
-- Update: Dan_Deng(2003-08-16)

Include("\\script\\global\\timerhead.lua")

function main(sel)
	Uworld38 = GetByte(GetTask(38),1)
	if (Uworld38 == 20) then 							--天王帮入门任务
		Talk(4,"","Chủ quán! ởđây loại rượu nào là ngon nhất?","Rượu ngon nhất ở đây là <color=Red>Bồng Lai Xuân<color>, nấu loại rượu này tốn rất nhiều công sức, hơn nữa nguyên liệu rất khó tìm, vì thế giá cả sẽ không rẻ. ","Chỉ cần rượu ngon là được, ta muốn mua một hũ, hết bao nhiêu tiền?","Có bao nhiêu tiền cũng không đủ, bởi vì quán chúng ta từ lâu rồi không còn bán loại rượu này nữa, vì thiếu các loại nguyên liệu <color=Red>Linh Chi<color>, <color=Red>Huyền Sâm<color> và <color=Red>Hà Thủ Ô<color>. Nếu khách quan có thể giúp ta tìm ba món nguyên liệu này, ta sẽ làm giúp một hũ ")
		SetTask(38,SetByte(GetTask(38),1,40))
		AddNote("Đối thoại với chủ quán rượu Ba Lăng huyện, biết được cần tìm ba loại nguyên liệu để nấu rượu: Linh Chi, Huyền Sâm, Hà Thủ Ô. ")
		Msg2Player("Biết được cần tìm ba loại nguyên liệu để nấu rượu: Linh Chi, Huyền Sâm, Hà Thủ Ô. ")
	elseif (Uworld38 == 40) then
		if (HaveItem(116) == 1) and (HaveItem(135) == 1) and (HaveItem(144) == 1) then
			if (GetTimerId() > 0) then		-- 另有计时器在运行中
				Talk(1,"","Ngươi đang mang nhiệm vụ cấp bách như thế, mà còn chạy lung tung à?")
				return
			end
			Talk(2,"","Chủ quán! Ta đã tìm đủ ba loại nguyên liệu rồi, ông giúp ta nấu rượu Bồng Lai Xuân đi!","Được! Nhưng phải chờ một giờ đồng hồ mới xong. ")
			DelItem(116)
			DelItem(135)
			DelItem(144)
			SetTask(38,SetByte(GetTask(38),1,60))
			SetTimer(1 * CTime * FramePerSec, 1)									--开启计时器
			AddNote("Quay lại quán rượu Ba Lăng huyện, đưa nguyên liệu, biết được cần phải đợi một giờ. ")
			Msg2Player("Đưa nguyên liệu, biết được cần phải đợi một giờ. ")
		else
			Talk(1,"","Nghe nói ba loại cây thuốc này sinh trưởng tại <color=Red>phía Đông Bắc Vũ Lăng sơn<color>, nhưng ở đó có rất nhiều quái thú ăn thịt người, vì thế không ai có can đảm đến đó. ")
		end
	elseif (Uworld38 == 60) then			-- 为计时器容错加入手动超时处理
		i = GetRestSec(1)
		if (i > 0) then
			Talk(1,"","Chưa đến lúc đâu, rượu nấu chưa xong, ngươi còn phải đợi: "..i.."Giây, ")
		else
			StopTimer()						--结束计时
			SetTask(38,SetByte(GetTask(38),1,80))
			TWenroll_getitem()
		end
	elseif (Uworld38 == 80) and (HaveItem(90) == 0) then
		TWenroll_getitem()
	elseif (Uworld38 >= 80) then		-- 完成此任务后
		Talk(1,"","Thế nào?Bồng Lai Xuân của bổn tiệm không phải là hư danh chứ?")
	else
		Talk(1,"","Nơi đây chúng ta có đủ thức ăn, hải sản phong phú. Khách quan muốn ăn gì? Muốn uống rượu gì?")
	end
end;

function TWenroll_getitem()
	AddEventItem(90)
	Msg2Player("Lấy được một hũ rượu Bồng Lai Xuân. ")
--	SetTask(3, 8)
	AddNote("Một giờ sau, quay lại quán rượu lấy được Bồng Lai Xuân. ")
end
