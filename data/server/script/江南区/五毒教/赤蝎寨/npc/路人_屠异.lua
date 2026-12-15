-- 五毒 路人NPC 赤蝎寨主屠异 30级任务
-- by：Dan_Deng(2003-08-05)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_wu = GetTask(10)
	if (GetSeries() == 1) and (GetFaction() == "wudu") then
		if (UTask_wu == 30*256+10) then		-- 任务进行中
			if (HaveItem(87) == 1) then
				Talk(2,"L30_step1","Ngốc thật! Mộc Hương đỉnh này là giả!","Không sao! Cũng không trách được ngươi! Ngươi chưa từng thấy qua Mộc Hương Đỉnh. Mộc Hương Đỉnh thật sự sẽ phát ra ánh sáng xanh lam. Còn thứ này lại phát ra ánh sáng vàng")
			else
				Talk(1,"","Để ta tự tay đi bắt phản đồ. Ta muốn bắt hắn mang vào trong Ngũ Độc động, cho độc trùng cắn chết hắn ")
			end
		elseif (UTask_wu == 30*256+20) then		-- 任务完成
			if (HaveItem(221) == 1) then
				DelItem(221)
				L30_prise()
			else
				Talk(1,"","Nhớ đấy! Mộc Hương Đỉnh thật sự sẽ phát ra ánh sáng xanh lam. ")
			end
		elseif ((UTask_wu == 30*256) and (GetLevel() >= 30)) then		--30级任务
			Talk(4,"L30_get","Giáo quy của bổn giáo, phản đồ phải chết. Vậy mà vẫn còn những kẻ cuồng vọng ","Lẽ nào vẫn còn những kẻ muốn tự đi tìm chỗ chết ư?","Không ngờ kẻ thân tín nhất mà ta tin tưởng lại dám đánh cắp báu vật luyện công Mộc Hương Đỉnh cùa ta. Hắn đã chạy lên Vũ di sơn! Hừ! Hắn tưởng là có thể thoát khỏi Thủ Tâm Chưởng của ta ư? ","Đồ Trại Chủ dự định sẽ xử trí hắn thế nào?")
		else							-- 常规对话
			Talk(1,"","Không phải là ta không tin tưởng đệ tử, nhưng mà cái bọn này cứ rình ta có món nào lạ là trộm. Món bảo bối này ta đã cực khổ lắm mới có được nó ")
		end
	else
		Talk(1,"","Ta bình sinh rất hận những kẻ bội tín bội nghĩa")
	end
end;

function L30_get()
	Say("Bây giờ ta cho ngươi một cơ hội lập công, hãy đi đến Vũ di sơn để bắt bọn phản đồ đó, lấy lại Mộc Đỉnh Hương. Ngươi có đồng ý đi không? ",2,"Xin phụng mệnh của Đồ trại chủ. /L30_get_yes","Thuộc hạ công lực còn yếu, chỉ sợ không hoàn thành được nhiệm vụ. /L30_get_no")
end;

function L30_get_yes()
	Talk(1, "", "Được! Nếu ngươi có thể đoạt lại Mộc Hương Đỉnh, ta sẽ thăng ngươi là: Hắc ám Diêm La ")
	SetTask(10,30*256+10)
	AddNote("Lại lên Vũ Di sơn để lấy lại Mộc Hương Đỉnh ")
	Msg2Player("Lại lên Vũ Di sơn để lấy lại Mộc Hương Đỉnh ")
end;

function L30_get_no()
end;

function L30_step1()
	Talk(1,"","Dạ! Thuộc hạ lần này nhất định sẽ đem được Mộc Hương Đỉnh thật về ")
	SetTask(10,30*256+20)
	DelItem(87)
	AddNote("Lại lên Vũ Di sơn để lấy lại Mộc Hương Đỉnh thật ")
	Msg2Player("Lại lên Vũ Di sơn để lấy lại Mộc Hương Đỉnh thật ")
end;

function L30_prise()
	Talk(2,"","Mộc Hương Đỉnh! Tốt! Tốt! Ta sẽ thưởng phạt phân minh. Lần này ngươi lập đại công. Bắt đầu thừ hôm nay, ngươi sẽ được thăng là: Hắc ám Diêm La ","Đa tạ Đồ trại chủ!")
	SetTask(10,40*256)
	SetRank(52)
--	AddMagic(68)
--	AddMagic(384)
--	AddMagic(64)
--	AddMagic(69)
	add_wu(40)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng Bạn! Đã được thăng là Hắc ám Diêm La. Học được võ công: U Minh Khô Lâu, Bách Độc Xuyên Tâm, Băng Lam Huyền Tinh, Vô Hình Độc ")
	AddNote("Đoạt được Mộc Hương Đỉnh về cho Đồ Dị, được thăng là Hắc ám Diêm La ")
end;
