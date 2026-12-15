--description: 唐门唐一尘 20级任务、50级任务
--author: yuanlan	
--date: 2003/3/12
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-13)
-- Update: Dan_Deng(2004-05-25) 洗清冤屈任务

Include("\\script\\global\\repute_head.lua")

function main()
	UTask_tm = GetTask(2);
	Uworld51 = GetTask(51)
	if (GetTask(123) >= 80) and (Uworld51 < 10) and (GetReputeLevel(GetRepute()) >= 8) then		-- 洗清冤屈任务启动
				Talk(2,"Uworld51_get", 13429, 13430)
	elseif (Uworld51 == 20) then
		Talk(5,"Uworld51_30","Ta cũng không khohuynh ấyy đứng nhìn, vẫn đang tìm cách. Chỉ vì cha ta hiện đang nghi ngờ ta, ta hành động e không tiện.","Nhưng ta đã biết được mấy ngày trước có mấy vị cao thủ Thiếu Lâm gặp nạn, thương tích rất giống với tuyệt kỹ của Bổn môn gây ra, cha ta nghi ngờ ta đã tiết lộ tuyệt kỹ của môn phái.","Người nơi đi gặp Môn chủ giải thích rõ!","Vô dụng thôi! Cha ta đang tức giận vốn không cho ta cơ hội giải thích. Ngay cả tin này ta cũng chỉ nghe Đường Hạc nói thôi.","Nếu vậy Môn chủ không có thành kiến với ta, có lẽ ta có thể giúp ông.")
	elseif (Uworld51 == 55) then
		Talk(6,"Uworld51_60","Nhất Trần công tử, ta vừa nghe tin tức từ Thiên Nhẫn giáo, chuyện ám sát cao thủ Thiếu Lâm quả nhiên là do họ làm. Bất Nhiễm công tử vì muốn tranh quyền với người đã đem Mật tịch Bổn môn đưa cho Thiên Nhẫn giáo.","Co chuyện vậy sao? Bất Nhiễm cho dù muốn trở thành Môn chủ cũng không nên làm vậy.","Đánh tiếc ta đang bị nghi ngờ, cha ta lại không tin ta nói, ta phải lập tức đến thương lượng với Đường Hạc sư phụ một chút.","Mục tiêu thích sát tiếp theo của Thiên Nhẫn giáo là Cái Bang, xin công tử nhắc nhở Cái Bang tránh để Thiên Nhẫn giáo thừa cơ hãm hại.","Bí kiếp Bổn môn lọt vào tay đối thủ nhất định phải lấy lại, hay là nhờ ngươi tiêu diệt tên thích khách, lấy lại bí kiếp.","Được thôi!")
	elseif (Uworld51 == 70) and (HaveItem(377) == 1) then				-- 洗清冤屈任务：已经夺回秘笈
		Talk(2,"Uworld51_80","Nhất Trần công tử! Tại hạ đã hoàn thành sứ mệnh lấy lại bí kiếp.","Đa tạ ngươi! Ta đã thương lượng với Đường Hạc sư phụ, xin ngươi hãy nói rõ chân tướng với cha ta. Vì chuyện này do ngươi điều tra được, chỉ có ngươi nói mới có sức thuyết phục.")
	elseif (Uworld51 == 90) then
		Talk(2,"Uworld51_100","Cha ta nói thế à? Hay quá! Ta phải báo tin này cho Hàm Yên mới được."," Ha ha! Để ta đi một chuyến, lần trước là báo tin xấu, lần này phải để ta bù đắp.")
	elseif (GetFaction() == "tangmen") and (GetSeries() == 1) then
		if (UTask_tm == 20*256) and (GetLevel() >= 20) then		--20级任务启动
			Talk(2, "L20_get", " Ta có 1 người cô tên là <color=Red>Đường U<color>, là người muội muội duy nhất của cha ta, nhưng vì đã làm trái môn quy, kết hôn với người bên ngoài, đã bị Tổ phụ trục xuất khỏi gia môn, hai mươi năm nay chưa từng gặp mặt, ta biết cha ta ngoài mặt không nói, nhưng trong lòng rất nhớ đến muội muội.", "Vậy sao Chưởng môn không đón bà ta về, cả nhà đoàn viên?")
		elseif (UTask_tm == 20*256+60) then 
			Talk(2, "", "Đường U sư cô đã tha thứ cho Chưởng môn. Bà ta bảo ta đem <color=Red>Kim Hạng khuyên<color> này giao cho Chưởng môn.", "Thật à? Hay quá! Ngươi quả là có bản lĩnh, mau đem<color=Red> Kim Hạng khuyên<color> giao cho cha ta! Ông ta đang ở <color=Red>phòng khách<color>.")
			Msg2Player("Về phòng Nghị Sự tìm Đường Nhất Trần, được biết Chưởng môn Đường Cừu đang ở Phòng khách.")
			SetTask(2,20*256+70)
		elseif (UTask_tm == 20*256+70) then
			Talk(1, "", "Tốt quá! Mau đem Kim Hạng khuyên giao cho cha ta! Ông ta đang ở <color=Red>phòng khách<color>.")
		elseif (UTask_tm == 50*256+20) then		--50级任务
			Talk(4, "", "Đại sư huynh! Huynh biết tối qua ai vào phòng ám khí không?", "Tối qua hình như <color=Red>Tam sư đệ Đường Hòa<color> và <color=Red>Ngũ sư đệ Đường Nguyên <color> ở đó.", "Không biết hiện giờ họ đang ở đâu?", "<color=Red>Ngũ sư đệ<color> vừa mới vội vã đến <color=Red>Giang Tân thôn<color> để thăm người cậu bị bệnh, tam sư đệ ra ngoài nhưng không biết đi đâu. ")
			SetTask(2, 50*256+40)
			Msg2Player("Tại phòng Nghị sự, từ Đường Nhất Trần biết được tam sư huynh Đường Hòa và ngũ sư huynh Đường Nguyên có đi qua phòng ám Khí, biểu hiện khả nghi nhất.")
			AddNote("Tại phòng Nghị sự, từ Đường Nhất Trần biết được tam sư huynh Đường Hòa và ngũ sư huynh Đường Nguyên có đi qua phòng ám Khí, hai người có vẻ khả nghi. Đường Nguyên đi Giang Tân Thôn thăm người cậu, còn Đường Hòa không biết đi đâu nữa.")
		elseif (UTask_tm == 50*256+40) then							--50级任务
			Talk(1,"","Sao ngươi lại hỏi ai đã vào phòng ám khí? Đã xảy ra chuyện gì phải không?")
		elseif (UTask_tm > 20*256) and (UTask_tm < 30*256) then					--已经接到20级任务，尚未完成
			Talk(1,"","Chồng cô chết đi, cô cô cứ đến ở trong ngôi nhà tranh ở hậu sơn <color=Red>Vô Tâm cốc<color>. Từ đó bà ấy không muốn gặp mặt người trong Đường môn, ta đã đến đó nhiều lần nhưng chỉ đứng <color=Red>trước cửa<color> thỉnh an bà, lần này nhờ người vậy! ")
		elseif (UTask_tm >= 30*256) then					--已经完成20级任务，尚未出师
			Talk(1,"","Đa tạ ngươi đã hóa giải ân oán giữa cha ta và cô cô! ")
		else
			Talk(1,"","Đường môn là một trụ cột trong giới võ lâm, không những dựa vào võ công mà còn là công phu ám khí. Về mặt ám khí là thế mạnh của chúng ta.")
		end
	elseif (Uworld51 >= 10) and (Uworld51 < 100) then		-- 洗清冤屈任务：进行中
		Talk(1,"","Nhất Trần tuy là bất tài tự nhưng không vì thế mà đem tuyệt học võ công truyền ra ngoài. ")
	elseif (Uworld51 >= 100) then					-- 洗清冤屈任务：已经完成
		Talk(1,"","Nếu không phải ngươi giúp ta rửa sạch oan tình, chuyện này không biết sẽ ra sao nữa, ta và Hàm Yên phải cám ơn ngươi mới đúng!")
	elseif (UTask_tm >= 70*256) then							--已经出师
		Talk(1,"","Có rảnh nhớ về thăm chúng ta.")
	else
		Talk(1,"","Ngươi là đệ tử mới nhập môn phải không?")
	end
end;

function L20_get()
	DelItem(41)							--防止重接任务后，玩家捡起任务道具
	Say("thượng lượng", 2, "Để ta nghĩ cách xem sao/L20_get_yes", "Không có cách/L20_get_no")
end;

function L20_get_yes()
	Talk(1,"","Chồng cô chết đi, cô cô cứ đến ở trong ngôi nhà tranh ở hậu sơn <color=Red>Vô Tâm cốc<color>. Từ đó bà ấy không muốn gặp mặt người trong Đường môn, ta đã đến đó nhiều lần nhưng chỉ đứng <color=Red>trước cửa<color> thỉnh an bà, lần này nhờ người vậy! ")
	SetTask(2, 20*256+20)
	AddNote("Tại phòng Nghị sự (507,319) gặp Đường Nhất Trần, nhận<color=red> nhiệm vụ Đường U<color>, đến Vô Tâm Cốc hóa giải ân oán huynh đệ giữa sư cô Đường U và chưởng môn.")
	Msg2Player("Tại sãnh Nghị sự gặp Đường Nhất Trần, nhận nhiệm vụ: Đi Vô Tâm Cốc hướng Bắc hóa giải ân oán huynh đệ giữa sư cô Đường U và chưởng môn.")
end;

----------------------- 世界任务 --------------------------
function Uworld51_get()
	Say("Ai da! nói ra dài lắmcó thể giúp ta giúp ta chuyển lời Doãn Hàm Yên?",2,"Chuyện đó dễ thôi, mà nội dung trong tin là gì vậy?/Uworld51_get_yes","ta nhức đầu lắm, ngài tìm người khác giúp đỡ đi./L20_get_no")
end

function Uworld51_get_yes()
	Talk(1,"","Nói với cô ta: Cha ta không biết thế nào đột nhiên lại phản đối hôn sự của chúng ta, hôn lễ có thể thể sẽ khó khăn, nhưng cô ta đừng quá lo lắng.")
	SetTask(51,10)
	Msg2Player("Tiếp nhận nhiệm vụ: Giúp Đường Nhất Trần mang tin tới Doãn Hàm Yên.")
	AddNote("Tiếp nhận nhiệm vụ 'Rửa sạch oan ức': Giúp Đường Nhất Trần đưa tin tới cho Doãn Hàm Yên.")
end

function Uworld51_30()
	SetTask(51,30)
	Msg2Player("Bạn quyết định đi gặp Môn chủ Đường Cừu, giúp Đường Nhất Trần giải thích.")
end

function Uworld51_60()
	SetTask(51,60)
	Msg2Player("Đường Nhất Trần mời bạn đi Tiến Cúc động tiêu diệt thích khách Kim Quốc, đoạt bí kiếp về.")
end

function Uworld51_80()
	SetTask(51,80)
	Msg2Player("Đường Nhất Trần cảm ơn bạn giúp đỡ, đồng thời hy vọng bạn có thể giúp ông ta nói rõ với Môn chủ Đường Cừu.")
end

function Uworld51_100()
	SetTask(51,100)
	i = random(35,45)
	AddRepute(i)		-- 加声望
	Msg2Player("Đường Nhất Trần cám ơn sự giúp đỡ của bạn, Danh vọng của bạn tăng thêm"..i.."điểm.")
	Msg2Player("Bạn tự nguyện đem tin tốt báo cho Doãn Hàm Yên, giúp cô ta giảm bớt sự lo âu chờ đợi.")
end

function L20_get_no()
end;
