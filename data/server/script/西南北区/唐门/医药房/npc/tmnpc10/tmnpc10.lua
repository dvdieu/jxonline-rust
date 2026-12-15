--西南北区\唐门\医药房\npc\tmnpc10.lua
--description: 唐门唐野 40级任务 
--author: yuanlan	
--date: 2003/3/12
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-13)
-- Update: xiaoyang(2004\4\13)  加入90级五毒任务

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_tm = GetTask(2)
	Uworld124 = GetTask(124)
	if(GetFaction() == "tangmen") and (GetSeries() == 1) then
		if((UTask_tm == 40*256) and (GetLevel() >= 40) and (GetFaction() == "tangmen")) then		--40级任务启动
			Talk(4,"L40_get","Ta có một chuyện duy nhất mà đến nay vẫn chưa hoàn thành! Thật buồn quá!", "Lão phu từng có người bạn tên Cảnh Tử Kỳ, 10 năm trước, vợ Cảnh Tử Kỳ mắc bệnh lạ đến xin cứu giúp. Nhưng Bổn môn có quy định không phải là người trong Đường Môn không được cứu chữa. Bất luận Cảnh Tử Kỳ cầu xin lão phu vẫn cương quyết không ra tay giúp đỡ, kết quả không lâu sau vợ hắn qua đời, hai ta từ đó trở mặt thành thù.", "Mấy ngày trước, ta có nhận được 1 bức thư của Cảnh Tử Kỳ, hẹn ta ra gặp mặt. Ta biết hắn đến tìm ta để báo thù, ta nợ hắn 1 mạng trả lại hắn cũng không sao. Chỉ là ta không mặt mũi nào gặp lại cố nhân! ", "Sư thúc! Chuyện này không thể trách người được, người nên giải thích rõ nguyên nhân với ông ta, để ông ta hiểu rõ nỗi khổ năm xưa của người.")
		elseif(UTask_tm == 40*256+40) then 
			Talk(3, "L40_step44", "Đường Dã sư thúc! Con gái của Cảnh tiền bối và mẹ cô ta cùng mắc giống một chứng bệnh, tính mạng đang nguy kịch, nếu Sư thúc có thể cứu con của ông ta, ông ta nhất định sẽ không trách người nữa!", "Nhưng mà môn quy.....", "Sư thúc yên tâm, đệ tử đã nghĩ ra một biện pháp hay. Sư thúc không cần phá môn quy mà vẫn có thể cứu người. Chỉ cần cho Đệ tử biết phương thuốc là được!")
		elseif(UTask_tm == 40*256+80) then
			Talk(4, "L40_prise", "Phương thuốc mà Sư thúc đưa quả nhiên có hiệu quả, con gái của Cảnh tiền bối được cứu rồi! Ông ta đã không còn trách người nữa!", "Thật không? Thế thì hay quá! Nhưng con gái của ông ta không phải là do ta cứu mà là ngươi cứu, hiểu ý ta chứ?", "Dạ hiểu! Việc này không liên can đến Sư thúc, là do Đệ tử làm! ", "Ngươi qua nhiên thông minh, lão phu không nhìn lầm ngươi, ha ha ha! ")
		elseif(UTask_tm > 40*256) and (UTask_tm < 40*256+60) then					--40级任务中普通对话
			Talk(1,"","<color=Red>Cảnh Tử Kỳ<color> ẩn cư ở <color=Red>phía tây Thanh Thành sơn<color>.")
		elseif(UTask_tm >= 40*256+60) and (UTask_tm < 50*256) then					--尚未完成40级任务
			Talk(1,"","Dược liệu có 5 loại:<color=Red>da cóc<color>, <color=Red>gan rắn độc<color>,<color=Red>hạt anh túc<color>,<color=Red>đuôi rết độc<color>,<color=Red>đầu thiên tàm<color>. Những dược liệu này có nhiều ở <color=Red>Thanh Dương Lĩnh<color> <color=Red>Đông bắc Thanh Thành sơn<color>.")
		elseif(UTask_tm >= 50*256) and (GetFaction() == "tangmen") then					--已经完成40级任务，尚未出师
			Talk(1,"","Ngươi đã giúp lão phu hóa giải ân oán 10 năm nay, thật không biết sao để cảm tạ!")
		else
			Talk(1,"","Bạn bè trở mặt, thật khiến người ta đau lòng!")
		end
	elseif (Uworld124 == 20) and (HaveItem(385) == 1) then
		Talk (2,"Uworld_wdutask","Đường tiên sinh! ở đây có bức thư xin ngài xem qua!","Vứt nó đi! Ta không thèm xem!")
	elseif (Uworld124 == 20) then
		Msg2Player("Bức thư phải chăng đã bị mất trên đường đi, hãy đi tìm thử. ")
	elseif (Uworld124 == 25) then
		Talk (15,"Uworld_wdutask2","Chuyện gì vậy?","Tiểu tử! Ngươi suýt mất mạng có biết không?","Oh! Tại hạ ngu muội!","Nếu như ta không có nội gián trong Ngũ Độc Giáo xem ra hôm nay bị trúng kế của Vân lão nhi rồi. Có phải đây là bức thư Vân Bất Tà nhờ người chuyển giúp không?","Đúng vậy.","Haha! Ngươi trúng kế rồi! Thư này có độc vô hình đó, bề ngoài không thấy gì hết nhưng khi mở ra sẽ làm cho kinh mạch đảolộn, Vân lão nhi vốn dĩ muốn hại ta, không xem mạng sống của ngươi ra gì hết.","Huhu! Tính sao đây tiên sinh?","Đừng lo! Vân lão nhi hại ta là vì ta thường cứu những người mà lão hạ độc. Bệnh của ngươi giao cho lão phu.","Đường Dã sử dụng nội công trị độc cho bạn, bạn có cảm giác như có ngàn viên bi bắn ra xuống đất vậy.","Đường Dã: May là phát hiện sớm, không thì ngươi tiêu rồi.","Cám ơn Đường Lão gia.","Không phải làm công không đâu! Ngươi giúp ta đem bức thư này về bên đó ta có bỏ sẵn thuốc độc khác rồi chỉ cần ngươi nói là đã phát hiện ra âm mưu của hắn, hắn sẽ giựt ngay bức thư xem đến lúc ấy sẽ có người đến lấy mạng của hắn.","Vân Bất Tà nuôi độc hại người nhất định ta không tha cho hắn đâu.","Ngươi uống thuốc giải xong lên đường ngay đi.","Dạ!")
	elseif(Uworld124 == 30 ) and (HaveItem(386) == 0) then
		Talk (1,"","Tiểu tử nhà ngươi, lá thư ở đó, đi đường cẩn thận, Vân lão tặc tuyệt không dễ đối phó đâu. ") 
		AddEventItem(386)
		Msg2Player("Nhận lại thư của Đường Dã ")
	elseif(UTask_tm == 70*256) then							--已经出师
		Talk(1,"","Có rảnh đến uống rượu với lão phu!")
	else										--未完成40级任务（缺省对话）
		Talk(1,"","Đường mỗ này đã nói một lời quyết không thay đổi!")
	end
end;

function L40_step44()
	SetTask(2, 40*256+60)
	AddNote("Trở về phòng Y Dược gặp Đường Dã sư, biết được phương thuốc gồm có: Da Cóc, Gan Rắn độc, Đuôi Rết độc và Đầu Thiên tàm.")
	Msg2Player("Đi Thanh Thành Sơn,  đến Thanh Dương Phong tìm dược liệu")
	Talk(2,"", "Việc đến nước này chỉ đành vậy, muốn trị bệnh này cần có 5 loại độc vật:<color=Red>da cóc<color>,<color=Red>gan rắn độc<color>,<color=Red>vỏ anh túc<color>,<color=Red> đuôi bò cạp độc<color>,<color=Red>đầu con tằm<color>. Lấy độc trị độc.","5 loại độc vật này có ở nhiều ở <color=Red>Thanh Dương Lĩnh<color> trên <color=Red>Đông Bắc Thanh Thành sơn<color>. Nhưng mà ở đó thường có <color=Red> Hắc Ưng<color>,<color=Red>Hung thứu<color>,<color=Red>Linh Điêu<color> xuất hiện, ngươi phải cẩn thận!")
end;

function L40_get()
	Say("Hắn hận ta thấy chết không cứu, làm gì nghe ta giải thích.", 2, "Hóa giải ân oán giữa hai người/L40_get_yes", "Ta không thể giúp gì được/L40_get_no")
end;

function L40_get_yes()
	Talk(1,"","<color=Red>Cảnh Tử Kỳ<color> cứ ẩn cư ở <color=Red> phía tây Thanh Thành sơn<color>.")
	SetTask(2, 40*256+20)
	AddNote("Tại phòng Y Dược gặp Đường Dã, nhận <color=red> nhiệm vụ Cảnh Tử Kỳ<color>, hóa giải ân oán giữa Đường Dã và Cảnh Tử Kỳ.")
	Msg2Player("Nhận nhiệm vụ Cảnh Tử Kỳ từ Đường Dã: Hóa giải ân oán giữa Đường Dã và Cảnh Tử Kỳ.")
end;

function L40_get_no()
end;

function L40_prise()
	SetRank(29)
	SetTask(2, 50*256)
--	AddMagic(345)
	add_tm(50)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Bạn đã được thăng làm đệ tử Nhập Các! Có thể học võ công Hàn Băng Thích của Đường Môn. ")
	AddNote("Đến phòng thuốc Đường môn, phục mệnh Đường Dã, hoàn thành nhiệm vụ Cảnh Tử Kỳ, thăng làm đệ tử Nhập Các. ")
end;

function Uworld_wdutask()
	DelItem(385)
	Msg2Player("Bạn ném bỏ thư của Vân Bất Tà ")
	SetTask(124,25)
end

function Uworld_wdutask2()
	AddEventItem(386)
	Msg2Player("Chất độc đã giải hết, nhận được thư của Đường Dã, giao cho Vân Bất Tà ")
	AddNote("Đem thư trả lời của Đường Dã giao cho Vân Bất Tà. ")
	SetTask(124,30)
end
