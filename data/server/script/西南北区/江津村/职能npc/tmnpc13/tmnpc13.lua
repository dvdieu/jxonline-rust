--description: 唐门江津村唐元 50级任务
--author: yuanlan	
--date: 2003/3/12
-- Update: Dan_Deng(2003-08-13)

Include("\\script\\global\\repute_head.lua")

function main()
	UTask_tm = GetTask(2);
	Uworld123 = GetTask(123)
	Uworld37 = GetByte(GetTask(37),1)
	if (GetLevel() >= 90) and (Uworld123 < 10) and (Uworld37 == 127) and (GetReputeLevel(GetRepute()) >= 5) and (GetFaction() ~= "tangmen") then		-- 任务启动条件：90级、是唐门记名弟子、任务未做过、声望等级5级
		Talk(2,"U123_get","Gần đây Bất Nhiễm sư huynh hành tung kỳ lạ, có lẽ ta quá đa nghi chăng? Ta luôn cảm thấy có một mối nguy hiểm đang ẩn chứa bên trong!","Vậy sao? Ta hình như không cảm thấy!")
	elseif (Uworld123 >= 10) and (Uworld123 < 255) then			-- 任务进行中
		Talk(1,"","Những lời đó đừng bao giờ để truyền ra ngoài, Bất Nhiễm sư huynh là đứa con mà môn chủ nhất mực yêu thương. Nếu đến tay ông ta, chúng ta e rằng không toàn mạng!")
	elseif (UTask_tm == 50*256+40) then  				--50级任务
		Talk(7, "", "Tìm ta có việc gấp gì không?", "Ngũ sư huynh, tối qua huynh có đi qua phòng ám khí không?", "ĐCó, ta vào dọn dẹp, quét nhà xong thì đi ra!", "Huynh có thấy Tam Sư huynh không?", "Nói ra thật lạ! Tối qua ta thấy một người rất giống Tam sư huynh phía sau phòng ám khí. Ta có gọi 1 tiếng. Nào ngờ huynh ấy vội vã bỏ đi, ta còn cho là mình nhìn lầm!", "Huynh có biết Tam sư huynh bây giờ ở đâu không?", "Sáng nay khi ta ra ngoài, trông thấy huynh ấy đi về hướng <color=Red>Thanh Thành sơn<color>, có thể đi <color=Red>Hưởng Thủy động <color>, nghe nói có vài người bạn của huynh ấy ở đó.")
		SetTask(2, 50*256+60)
		Msg2Player("ở Giang Tân thôn tìm được Đường Nguyên, biết được Đường Hòa đi đến Hưởng Thuỷ động của Thanh Thành sơn ")
		AddNote("ở Giang Tân thôn tìm được Đường Nguyên, biết được Đường Hòa đi đến Hưởng Thuỷ động của Thanh Thành sơn ")
	elseif (UTask_tm == 50*256+60) then  
		Talk(1,"","Tam sư huynh có thể đi <color=Red>Hưởng Thủy động<color>, nghe nói có vài người bạn của huynh ở đó.")
	else
		Talk(1,"","Cha mẹ ta mất sớm, nhờ người cậu nuôi nấng nên người, cậu là người thân thuộc nhất của ta.")
	end
end;

function U123_get()
	if (GetCamp() == 0) and (GetTask(75) < 255) then		-- 白名未学野球拳的，不允许接任务
		Talk(1,"","Bỏ đi! Ngươi chẳng phải bản lĩnh gì, nói ra những lời này chỉ thêm phiền phức mà thôi!")
	else
		Say("Gần đây dường như ông tâm thần thường bất ổn….",2,"Nghe một lúc đã bắt đầu tin một chút /U123_get_yes","Chuyện của người khác không cần quá để tâm /no")
	end
end

function U123_get_yes()
	SetTask(123,10)
	Msg2Player("Nhiệm vụ giá hoạ Nhất Trần bắt đầu: Điều tra hành tung kỳ quái của Đường Bất Nhiễm ")
	AddNote("Nhiệm vụ giá hoạ Nhất Trần bắt đầu: Điều tra hành tung kỳ quái của Đường Bất Nhiễm ")
end

function no()
end
