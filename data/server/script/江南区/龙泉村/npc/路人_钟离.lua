--龙泉村 路人 钟离
--龙泉村新手任务：阳春白雪羹
-- By: Dan_Deng(2003-09-03)

Include("\\script\\global\\itemhead.lua")

function main(sel)
	UTask_world20 = GetTask(20)
	if (UTask_world20 == 0) and (GetLevel() >= 5) then 		--任务启动
		Talk(2,"W20_get","Tất cả các món ăn trong thiên hạ chưa có món nào mà ta chưa làm qua. Nhưng mà có một món gọi là'Âm Dương Bạch Tuyết Mỹ' là ta làm mãi vẫn chưa được ","Tại sao vậy?")
	elseif (UTask_world20 == 5) then
		if (HaveItem(231) == 1) and (HaveItem(232) == 1) then		-- 任务完成
			SetTask(20,10)
			DelItem(231)
			DelItem(232)
			Talk(1,"","Dương xuân Linh Chi! Bạch Tuyết Bách hợp. Tốt lắm! Thật không biết phải làm sao để cảm tạ ngươi. Đây là chút ít lòng thành, xin hãy nhận lấy ")
			AddNote("Mang Dương Xuân Linh Chi và Bạch Tuyết Bách Hợp giao cho Chung Cầm, hoàn thành nhịệm vụ ")
			Msg2Player("Mang Dương Xuân Linh Chi và Bạch Tuyết Bách Hợp giao cho Chung Cầm, hoàn thành nhịệm vụ ")
			p1,p2,p3,p4,p5,p6 = RndItemProp(6,15)
			if(GetSex() == 0) then
				AddItem(0, 9, 1, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
				Msg2Player("Nhận được một miếng Ngọc Bội ")
			else
				AddItem(0, 9, 0, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
				Msg2Player("Nhận được một túi xạ Hương màu đen ")
			end
			AddRepute(8)
			Msg2Player("Danh vọng của bạn tăng thêm 8 điểm ")
		else
			Talk(1,"","Sao hả? Hai món đồ đó ngươi đều tìm về được rồi à?")
		end
	elseif (UTask_world20 == 10) then		-- 任务已经完成
		Talk(1,"","Thật là cảm ơn ngươi")
	else
		Talk(1,"","Đi trong thiên hạ, ăn các món ăn của thiện hạ. Cả đời ta tâm huyết chỉ là được ăn tất cả các món ngon trong thiên hạ mà thôi ")
	end
end;

function W20_get()
	Say("Món ăn này cần phải có 'Dương Xuân Linh Chi và Bạch tuyết Bách hợp,nghe nói chỉ có ở thôn Long tuyền mới có hai thứ này. Ta đã tìm rất lâu rồi nhưng vẫn chưa tìm được chúng ",2,"Tìm giúp ông ta /W20_get_yes","Không màng đến /W20_get_no")
end

function W20_get_yes()
	SetTask(20,5)
	Talk(1,"","Để ta giúp ông tìm!")
	AddNote("Nhận nhiệm vụ giúp Chung Cầm đi tìm Dương Xuân Linh Chi và Bạch Tuyết Bách Hợp ")
	Msg2Player("Nhận nhiệm vụ giúp Chung Cầm đi tìm Dương Xuân Linh Chi và Bạch Tuyết Bách Hợp ")
end

function W20_get_no()
end
