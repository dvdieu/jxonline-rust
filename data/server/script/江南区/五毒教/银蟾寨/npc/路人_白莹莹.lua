-- Ngũ Độc - NPC Lộ nhân Độc Tiên Tử Bạch Doanh Doanh - Nhiệm vụ cấp 20
-- by: Dan_Deng(2003-08-05)

Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\global\\skills_table.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Luôn có kẻ ngu ngốc không biết sống chết là gì, chẳng lẽ xinh đẹp trẻ trung như bổn tiên tử đây lại là một cái tội sao?"
	G_TASK:OnMessage("Ngũ Độc", tbDailog, "DialogWithNpc")
	if getn(tbDailog.tbOptionList) > 0 then
		tbDailog:AddOptEntry("Ta đến tìm tiên tử có việc khác", old_main)
		tbDailog:Show()
	else
		old_main()
	end
end

function old_main()
	UTask_wu = GetTask(10)
	Uworld50 = GetTask(50)
	if (Uworld50 == 20) then			-- Nhiệm vụ thuyết phục Từ Trung Nguyên
		Talk(6,"Uworld50_20","Bạch cô nương! Xưa nay chánh tà khó dung hòa, Từ Đại Nhạc mong cô rời xa Từ Trung Nguyên.","Rời xa huynh ấy thì ta còn sống có ý nghĩa gì? Cũng vì muốn suốt đời ở cạnh huynh ấy mà ta đã đổi thay rất nhiều, sao các người không hiểu điều đó?","Cô thật sự muốn chống lại quyết định của gia phụ sao?","Ta chỉ muốn sớm thành thân cùng Trung Nguyên đại ca, sau đó lui về ở ẩn chăm lo gia đình, không bận tâm thế sự loạn lạc nữa. Như vậy thì có gì sai trái chứ?","Thật sự là như vậy sao?","Trời cao đất dày chứng giám, nếu tiểu nữ có nửa lời dối trá, xin chịu lôi phạt đánh chết ngay lập tức, tuyệt không oán thán.")
	elseif (GetSeries() == 1) and (GetFaction() == "wudu") then
		if (UTask_wu == 20*256+10) then
			i = GetItemCount(85)				-- Nhân Đầu Tráng
			if (i >= 7) then
				Talk(1,"L20_prise","Tiên tử! Thuộc hạ đã mang đủ 7 thủ cấp của 'La Tiêu Sơn Thất Quỷ' về đây rồi.")
			else
				Talk(1,"","Chẳng phải ngươi đã lên La Tiêu Sơn rồi sao? Sao vẫn còn đứng đây?")
			end
		elseif ((UTask_wu == 20*256) and (GetLevel() >= 20)) then		-- Nhiệm vụ cấp 20 Ngũ Độc
			Talk(4,"L20_get","À! Mới tới đó hả? Nhớ quy tắc của bản môn chưa? Lâu thế rồi mà còn chưa giao 'Nhân Đầu Tráng' ra đây?","'Nhân Đầu Tráng' là thứ gì vậy ạ?","Là thủ cấp của bọn phản nghịch, ngang ngược với Ngũ Độc Giáo chúng ta.","Thuộc hạ ngu muội! Xin tiên tử chỉ dạy thêm.")
		else							-- Đối thoại thường
			Skill150Dialog("Luôn có kẻ ngu ngốc không biết sống chết là gì, chẳng lẽ xinh đẹp trẻ trung như bổn tiên tử đây lại là một cái tội sao?")
		end
	else
		Skill150Dialog("Với bổn tiểu thư mà nói, hạng nam nhân không mời mà tới thì nhiều vô kể, chỉ cần đối đãi tử tế một chút là đã có kẻ sẵn sàng liều mạng vì ta rồi.")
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
	G_TASK:OnMessage("Ngũ Độc", tbDailog, "DialogWithNpc")
	tbDailog:Show()
end


function L20_get()
	Say("Bọn La Tiêu Sơn kia dám dòm ngó sắc đẹp của tiên tử! Hừ, cóc ghẻ mà đòi ăn thịt thiên nga! Ngươi hãy lên La Tiêu Sơn một chuyến, trừ sạch bọn chúng cho ta.",2,"Dạ! Thuộc hạ lập tức đi lấy thủ cấp bọn chúng. /L20_get_yes","Thuộc hạ võ công còn kém, e rằng khó lòng... /L20_get_no")
end;

function L20_get_yes()
	Talk(1, "", "Vậy ta sẽ đợi tin tốt của ngươi!")
	SetTask(10,20*256+10)
	AddNote("Nhận lời Bạch Doanh Doanh, lên La Tiêu Sơn tiêu diệt La Tiêu Thất Quỷ.")
	Msg2Player("Nhận lời Bạch Doanh Doanh, lên La Tiêu Sơn tiêu diệt La Tiêu Thất Quỷ.")
end;

function L20_get_no()
	Talk(1,"","Ta biết ngay ngươi chỉ là tiểu quỷ nhát gan, thật vô dụng!")
end;

function L20_prise()
	Talk(1,"","Ha ha ha! Hay lắm! Ngươi quả thực có bản lĩnh! Được, tiên tử giữ lời, phong ngươi làm Thôi Mệnh Sứ Giả!")
	i = GetItemCount(85)				-- Nhân Đầu Tráng
	for j = 1,i do DelItem(85) end
	SetTask(10,30*256)
	SetRank(51)
--	AddMagic(70)
--	AddMagic(66)
	add_wu(30)			-- Gọi hàm trong skills_table.lua, tham số là cấp kỹ năng nhận được
	Msg2Player("Chúc mừng bạn! Được thăng làm Ngũ Độc Giáo Thôi Mệnh Sứ Giả, học được võ công: Xích Diệm Thực Thiên, Tạp Nan Dược Kinh.")
	AddNote("Giúp Bạch Doanh Doanh tiêu diệt La Tiêu Sơn Thất Quỷ, được phong Thôi Mệnh Sứ Giả.")
end;

function Uworld50_20()
	SetTask(50,30)
	Msg2Player("Nghe lời Bạch Doanh Doanh tâm sự, bạn thấy vừa cảm thông vừa xót xa, nhưng chưa biết xoay xở ra sao.")
end
