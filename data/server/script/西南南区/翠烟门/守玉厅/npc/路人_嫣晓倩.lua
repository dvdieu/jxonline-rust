-- 翠烟门 嫣晓倩 20级任务、40级任务
-- by：Dan_Deng(2003-07-26)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_cy = GetTask(6)
	if (GetSeries() == 2) and (GetFaction() == "cuiyan") then		-- 任务相关以及门派对话
		if (UTask_cy >= 20*256+10) and (UTask_cy < 30*256) then		--20级任务进行中
			if (GetTimerId() == 8) then
				StopTimer()								--解毒了
				Msg2Player("Độc mà bạn trúng vẫn chưa giải ")
				Talk(1,"L20_check","Sư muội mau qua đây, ta giúp muội giải độc.")
			else
				L20_check()
			end
		elseif (UTask_cy == 20*256) and (GetLevel() >= 20) then		--20级任务
			Say("Bổn môn nuôi rất nhiều ong vàng, một số ong vàng này phải ăn một loại mật hoa, mật hoa của hoa Đại Mạn Đà La. Gần đây mật hoa đã hết, ngươi có thể giúp ta đi lấy 10 bông hoa về được không? ",2,"Được!/L20_get_yes","Đệ tử công phu còn kém, e rằng khó làm nên chuyện /L20_get_no")
		elseif (UTask_cy == 40*256+30) then							--40级任务完成
			L40_prise()
		elseif ((UTask_cy == 40*256) and (GetLevel() >= 40)) then		--40级任务启动
			Say("Nghe nói ở thành Đại Lý có một tên ác bá, chuyên đi cưỡng hiếp dân nữ, không biết đã hại biết bao nhiêu thiếu nữ, ngươi có bằng lòng giúp ta đi tiêu diệt tên đốn mạt này không?",2,"Lần này ta sẽ vì dân trừ hại /L40_get_yes","Đệ tử võ công yếu kém, sợ không làm nổi chuyện này /L40_get_no")
		elseif (UTask_cy > 40*256) and (UTask_cy < 50*256) then		--40级任务进行中
			Talk(1,"","Dưới tay hắn có nhiều thuộc hạ, sư muội hãy cẩn thận!")
		else
			Talk(1,"","Đàn ông không có thứ gì tốt, muội phải cẩn thận, những việc hắn làm đều thối tha.")
		end
	else
		Talk(1,"","Đàn ông không có gì tốt! ")
	end
end;

function L20_get_yes()
	Talk(3,"","Đại Mạn Đà La hoa mọc ở trên sườn núi của Tây Bắc. Lúc mà ngươi hái hoa phải cẩn thận, Đại Mạn Đà La có độc do đó phải hái hoa trong thời gian nhất định, nếu không sẽ bị trúng độc mà chết. ","Trong 1 thời gian ngắn mà hái 10 đóa hoa thì thật là phiền phức.","Cho nên Sư muội hái đủ 10 đóa mau chóng đem về.")
	SetTask(6,20*256+10)
	AddNote("Đi hái 10 đóa hoa Đại Man Đà La. Cẩn thận hoa có độc, trong một thời gian ngắn phải lấy được 10 đóa hoa đem về. ")
	Msg2Player("Đi hái 10 đóa hoa Đại Man Đà La. Cẩn thận hoa có độc, trong một thời gian ngắn phải lấy được 10 đóa hoa đem về. ")
end;

function L20_get_no()
end;

function L20_check()
	i = GetItemCount(1)
	for j = 1, i do DelItem(1) end			-- 检查有没有10朵花
	if (i >= 10) then		--如果有10个则完成任务
		Talk(1,"","<#> Yên Hiểu Trái:"..i.."<#> Đại Man Đà La Hoa đã đủ rồi. Sư muội quả là có bản lĩnh, có thể trở thành Nhị Phẩm Hoa Sứ.")
		SetTask(6,30*256)
		SetRank(33)
--		AddMagic(269)
		add_cy(30)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Chúc mừng bạn! Đã được thăng Thúy Yên môn Nhị Phẩm Hoa Sứ! Học được võ công Băng Tâm Trái ảnh. ")
		AddNote("Hái được 10 đóa Đại Man Đà La Hoa, hoàn thành nhiệm vụ Đại Man Đà La Hoa. Được thăng là Nhị Phẩm Hoa Sứ. ")
	else
		Talk(2,"","Nhưng ngươi vẫn chưa hái đủ 10 đoá Đại Mạn Đà La hoa, một lần chưa hái đủ 10 đoá là chưa dùng được.","Xin sư muội hãy đi thêm một chuyến nữa.")
		SetTask(6,20*256+10)
	end
end;

function L40_get_yes()
	Talk(1,"","Được! Việc này giao cho ngươi.")
	SetTask(6,40*256+10)
	AddNote("Tiếp nhận nhiệm vụ: Giáo huấn tên ác bá trong thành Đại Lý ")
	Msg2Player("Tiếp nhận nhiệm vụ: Giáo huấn tên ác bá trong thành Đại Lý ")
end;

function L40_get_no()
end;

function L40_prise()
	Talk(2,"","Yên sư tỷ! Ta đã cứu được tất cả những người con gái bị tên ác bá bắt đi, và đã cho hắn một bài học, hắn sẽ không dám làm chuyện xấu ấy nữa đâu!","Chỉ cần đệ tử Thuý Yên Môn chúng ta ra tay thì không có việc gì là không thành, bản lĩnh của ngươi ngày càng cao, tiếp tục nỗ lực thêm nhé!")
	SetTask(6,50*256)
	SetRank(77)
--	AddMagic(100)
	add_cy(50)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Đã được thăng là Thúy Yên môn Hoa Thần Sứ Giả! Học được võ công Hộ Thể Hàn Băng. ")
	AddNote("Cứu thoát các dân nữ bị tên ác bá bắt cóc, dạy hắn một bài học. Hoàn thành nhiệm vụ cấp 40. Được thăng là Thúy Yên môn Hoa Thần Sứ Giả! ")
end;
