--description: 唐门唐不染 30级任务 
--author: yuanlan	
--date: 2003/3/11
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-13)
Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")


function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Tế Tổ Đình này là nơi tế liệt tổ liệt tông của bổn phái, phàm là người thường đừng có mà bén mãng vào đây!"
	G_TASK:OnMessage("Đường Môn", tbDailog, "DialogWithNpc")
	tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", main2)
	tbDailog:Show() 
end

function main2()
	UTask_tm = GetTask(2)
	Uworld123 = GetTask(123)
	if (GetFaction() == "tangmen") and (GetSeries() == 1) then		-- 唐门门派任务
		if (UTask_tm == 30*256) and (GetLevel() >= 30) then		--30级任务启动
			Talk(3, "L30_get", "<color=Red>phòng Hỏa khí<color> của <color=Red>Đường Vân<color> sư thúc thật đáng thương. Hai năm trước có một gã lai lịch bất minh bắt cóc Tiểu Xuyên, đứa con độc nhất của ông, muốn ép ông giao ra Bí kiếp <color=Red>'Hỏa Khí Phổ'<color> của bổn môn.", "Đường Vân sư thúc không dám quay lưng lại với môn quy. Kết quả là ngày thứ 2 gã kia đưa tới cánh tay của Tiểu Xuyên. Sư thúc chỉ có đứa con trai này, nhưng lại không thể giao 'Hỏa Khí phổ' cho chúng được. Nào ngờ, lại đổi lấy thi thể của Tiểu Xuyên. Sư thúc đau đớn tột cùng, thề nhất định phải trả mối thù sâu đậm!", "Nhưng vì Đường Vân sư thúc tiết lộ Đường Môn Bí kiếp, nên phải chịu sự trừng phạt của môn quy cả đời không thể rời khỏi Đường Môn nửa bước. Thù hận kia e rằng kiếp này không thể trả được!")
		elseif (UTask_tm == 30*256+50) then
			Talk(2, "", "Tại hạ đã tìm được tên thổ phỉ bắt cóc con trai của Đường Vân sư thúc, đoạt về <color=Red> 'Hỏa Khí Phổ'<color>.", " Tốt lắm,<color=Red>Đường Vân<color> sư thúc nhất định sẽ cảm thấy an ủi phần nào. Hãy giao <color=Red> 'Hỏa Khí Phổ'<color>cho ông ấy. Ông ta ở trong <color=Red>phòng Hỏa khí<color>.")
			Msg2Player("Về phòng tế tổ tìm Đường Bất Nhiễm, được biết Đường Vân sư thúc đang ở Hỏa Khí phòng. ")
			SetTask(2,30*256+60)
		elseif (UTask_tm == 30*256+60) then
			Talk(1, "", "Đường Vân sư thúc nhất định sẽ cảm thấy an ủi phần nào. Hãy đến <color=Red>phòng Hỏa khí<color> nói với ông ấy tin mừng này!")
		elseif (UTask_tm > 30*256) and (UTask_tm < 40*256) then					--已经接到30级任务，尚未完成
			Talk(1,""," Ta đã âm thầm dò la, tên thổ phỉ đó dường như thường xuất hiện ở <color=Red>Bạch Vân động<color> phía Đông Thanh Thành sơn.")
		elseif (UTask_tm >= 40*256) then					--已经完成30级任务，本门弟子
			Skill150Dialog("Ngươi có thể giúp Đường Vân sư thúc xóa đi nỗi oan khuất. Xem ra, ta thật kính nể ngươi!")
		else		
			Skill150Dialog("Tế Tổ Đình này là nơi tế liệt tổ liệt tông của bổn phái, phàm là người thường đừng có mà bén mãng vào đây!")
		end
	elseif (Uworld123 == 10) then											-- 唐门90级技能任务
		Say("Có thể thay ta chuyển một bức thư không?",2,"Tuân lệnh!/Uworld123_get","Thật áy náy, môn chủ vừa mới gọi ta qua chỗ ông ấy. /L30_get_no")
	elseif (Uworld123 == 20) and (HaveItem(379) == 0) then		-- 唐不染任务，道具丢了
		Talk(1,"","Ngươi thật là.., thư còn chưa cầm đã vội vã chạy đi!")
		AddEventItem(379)
		Msg2Player("Nhận lại thư của Đường Bất Nhiễm ")
	elseif (Uworld123 == 30) and (HaveItem(380) == 1) then		-- 唐不染任务，开打
		Talk(3,"Uworld123_step2","Ha haQuả nhiên diệu kế! Sẽ khiến Đường nhất Trần chết cũng không có đất dung thân!","Hử? Ngươi là ai? Sao không phải là A Tài?","Ngươi đã nghe thấy điều bí mật, muốn sống cũng không được, hãy xem chiêu của ta đây!")
	elseif (Uworld123 == 40) then											-- 没打完，继续打
		Talk(1,"Uworld123_step2","Đừng chạy! Hãy coi đây!")
	elseif (Uworld123 == 50) then
		if (GetSex() == 0) then
			sexstr = "Đại hiệp "
		else
			sexstr = "Nữ hiệp"
		end
		Talk(8,"Uworld123_step3","Công tử hà tất phải lo lắng. Tuy ta không thân với công tử nhưng cũng chẳng việc gì làm hỏng chuyện của công tử. ","Ngươi. Ngươi. ","Công tử thân là thiếu chủ Đường Gia Bảo. Ta tuy bất tài nhưng không giúp công tử chẳng lẽ đi giúp người ngoài. ","Không sai, đúng như vị anh hùng này nói, xin cho hỏi cao danh quí tánh? ","Tại hạ "..GetName().."Tiện thể. ","à, Ra vậy "..GetName()..sexstr.."Nghe danh đã lâu, nhưng không ngờ lần đầu gặp mặt lại trong hoàn cảnh này. ","Đại hiệp đã ủng hộ tại hạ như vậy, không biết có thể giúp ta mang quyển sách này trao cho Đoan Mộc Duệ được chăng? Quyển sách này đối với tại hạ là mấu chốt thuận lợi để nắm giữ Đường Môn. Sự việc vô cùng trọng đại, không thể nhờ vả người khác được. ","Chuyện nhỏ, giao cho ta được rồi. ")
	elseif (Uworld123 == 60) and (HaveItem(377) == 0) then		-- 秘笈丢了
		if (GetSex() == 0) then
			Talk(1,"","Đại hiệp quên mang Bí kiếp đi rồi!")
		else
			Talk(1,"","Nữ hiệp quên mang Bí kiếp đi rồi!")
		end
		AddEventItem(377)
		Msg2Player("Lấy lại bí kíp Đường môn ")
	elseif (Uworld123 == 70) or (Uworld123 == 75) then			-- 任务完成
		Talk(1,"Uworld123_prise","Ha ha ha. Ta sẽ đợi tin mừng của ngươi. Thật lòng cảm ơn ngươi!")
	elseif (Uworld123 >= 10) and (Uworld123 < 80) then		-- 唐不染任务进行中
		Talk(1,"","Chuyện ta nói ngươi mau làm ngay đi, không việc gì thì đừng lãng phí thời gian!")
	elseif (GetTask(51) >= 90) then		-- 一尘“洗清冤屈”任务之后，对话改变
		Talk(1,"","Tại sao cuối cùng hắn lại được sủng ái, còn ta thì bị đối xử tệ bạc? Quả thật bất công!")
	elseif (Uworld123 >= 80) then									-- 唐不染任务已经完成
		Talk(1,"","Chuyện lần này thật nhờ công của ngươi, khi ta trở thành môn chủ nhất định sẽ không quên công lao của ngươi!")
	elseif (UTask_tm >= 70*256) then							--已经出师
		Skill150Dialog("Ta luôn muốn ra đi nhưng cha ta không đồng ý.")
	else
		Skill150Dialog("Tế Tổ Đình này là nơi tế liệt tổ liệt tông của bổn phái, phàm là người thường đừng có mà bén mãng vào đây!")
	end
end;

function Skill150Dialog(szTitle)
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = format("<npc>%s", szTitle)
	G_TASK:OnMessage("Đường Môn", tbDailog, "DialogWithNpc")
	tbDailog:Show() 
end

function L30_get()
--	DelItem(42)							--防止重接任务后，玩家捡起任务道具
	Say(" Đường Vân sư thúc từng nói bất luận là ai, chỉ cần có thể giúp ông trả mối thù giết con, lấy về <color=Red> Hỏa Khí Phổ<color>, ông sẽ mang nặng ơn sâu!", 2, "Giúp ông ta báo thù. /L30_get_yes", "Ta không quan tâm!/L30_get_no")
end;

function L30_get_yes()
	Talk(1,""," Ta đã âm thầm dò la, tên thổ phỉ đó dường như thường xuất hiện ở <color=Red>Bạch Vân động<color> phía Đông Thanh Thành sơn.")
	SetTask(2, 30*256+20)
	AddNote("Gặp Đường Bất Nhiễm ở từ đường ( 514, 318) , nhận <color=Red>nhiệm vụ Hỏa Khí Phổ<color>, giúp Đường Vân sư thúc đoạt 'Hỏa Khí Phổ' về. ")
	Msg2Player("Nhận nhiệm vụ 'Hỏa Khí Phổ', giúp Đường Vân sư thúc đoạt 'Hỏa Khí Phổ' về. ")
end;

function Uworld123_get()
	Talk(1,"","Tốt! Mau kíp thay ta trao bức thư này đến Biện Kinh cho Bạch Công Tử. Đi sớm về sớm!")
	SetTask(123,20)
	Msg2Player("Nhận nhiệm vụ: Thay Đường Bất Nhiễm đem thư đến trao cho Bạch công tử. ")
	AddEventItem(379)
	Msg2Player("Nhận được thư của Đường Bất Nhiễm ")
end

function Uworld123_step2()
	DelItem(380)
	SetTask(123,40)
	SetFightState(1)
	NewWorld(229,1616,3195)
end

function Uworld123_step3()
	AddEventItem(377)
	SetTask(123,60)
	Msg2Player("Lấy được bí kíp Đường Môn. ")
end

function Uworld123_prise()
	AddRepute(10)
	Earn(20000)
	if (GetTask(123) == 70) then			-- 不是本门
		SetTask(123,245)
	else
		SetTask(123,255)
	end
	Msg2Player("Nhiệm vụ hoàn thành, bạn sẽ được thưởng 20000 lượng, thanh thế của bạn tăng 10 điểm. ")
	AddNote("Nhiệm vụ hoàn thành, bạn sẽ được thưởng 20000 lượng, thanh thế của bạn tăng 10 điểm. ")
end

function L30_get_no()
end;
