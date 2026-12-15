--description: 峨嵋派苏词馨 
--author: yuanlan	
--date: 2003/3/5
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Dan_Deng(2003-08-12)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_em = GetTask(1)
	if (GetSeries() == 2) and (GetFaction() == "emei") then
		if ((UTask_em == 40*256) and (GetLevel() >= 40) and (GetFaction() == "emei")) then
			Talk(2, "L40_get","Trong vô số tỷ muội, tình cảm của ta với Tần sư tỷ rất thân thiết. Tỷ ấy sắp mừng sinh nhật. Ta muốn tặng tỷ ấy 1 món quà. Tần sư tỷ tinh thông âm luật, tỷ luôn muốn có được khúc nhạc tuyệt phẩm <color=Red>'Bách Điểu Triều Phụng'<color>.","Ta tìm kiếm khắp nơi mới biết ở <color=Red>Thanh Thành sơn<color> có vị <color=Red>Cao Nhân<color> ẩn cư đang cất giữ quyển khúc phổ này, nhưng mãi không tìm được ông ta. Sinh nhật Tần sư Tỷ đã gần kề, phải làm sao đây?")
		elseif ((UTask_em == 40*256+80) and (HaveItem(22) == 1)) then					--得到百鸟朝凤曲谱
			L40_prise()
		elseif (UTask_em >= 50*256) and (GetFaction() == "emei") then   							--已经完成40级任务，尚未出师
			Talk(1,"","Tần sư tỷ nhìn thấy khúc phổ vui mừng khôn xiết, đều do công của muội!")
		else
			Talk(1,"","Gần đây giang hồ không yên, dường như lại có chuyện đại sự!")
		end
	elseif (UTask_em >= 70*256) then										--已经出师
		Talk(1,"","Tiểu sư muội, sau này hành hiệp giang hồ gặp khó khăn gì hãy quay về tìm ta!")
	else
		Talk(1,"","Âu Dương công sáng tác khúc 'Điệp Luyến Hoa' có câu 'Đình Viện thâm thâm thâm cơ hứa', công phu dùng chữ của câu này, thật khiến người đời thán phục!")
	end
end;

function L40_get()
	Say("Muội có bằng lòng giúp ta tìm vị cao nhân đó không?", 2, "Đồng ý!/L40_get_yes", "Không còn thời gian nữa /L40_get_no")
end;

function L40_get_yes()
	Talk(1,"","Tốt lắm! Vị <color=Red>Cao nhân<color> đó đang ẩn cư trong <color=Red>Thần Tiên động<color> ở Thanh Thành sơn.")
	SetTask(1, 40*256+10)
	AddNote("Bên Tả Thiên Điện Nga Mi phái gặp Tô Từ Hinh nhiệm vụ tiếp theo Khúc Phổ, tìm gặp  Bách Điểu Triều Phụng. ")
	Msg2Player("Tiếp nhận nhiệm vu, tìm Bách Điểu Triều Phụng khúc phổ ")
end;

function L40_get_no()
end;

function L40_prise()
	Talk(1,"","Khúc phổ 'Bách Điểu Triều Phụng'! Tốt lắm! Tần sư tỷ thấy được nhất định rất vui, cảm ơn tiểu sư muội! ")
	DelItem(22)
	SetRank(17)
	SetTask(1, 50*256)
--	AddMagic(86)
	add_em(50)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Đã trở thành Thanh Liên Tiên Tử. Học được Lưu Thuỷ. ")
	AddNote("Về Nga Mi, giao Bách Điểu Triều Phụng khúc phổ cho Tô Từ Hinh, hoàn thành nhiệm vụ. Thăng chức thành Thanh Liên Tiên Tử. ")
end;
