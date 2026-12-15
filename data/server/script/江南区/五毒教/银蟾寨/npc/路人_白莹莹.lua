-- 五毒 路人NPC 毒仙子白莹莹 20级任务
-- by：Dan_Deng(2003-08-05)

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
	tbDailog.szTitleMsg = "<npc>Luôn luôn có kẻ ngu ngốc không biết sống chết là gì, không lẽ trẻ đẹp như bổn tiên tử ta đây lại là một điều sai trái hay sao?"
	G_TASK:OnMessage("Ngũ Độc", tbDailog, "DialogWithNpc")
	if getn(tbDailog.tbOptionList) > 0 then
		tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", old_main)
		tbDailog:Show()
	else
		old_main()
	end
end

function old_main()
	UTask_wu = GetTask(10)
	Uworld50 = GetTask(50)
	if (Uworld50 == 20) then			-- 点醒徐中原任务
		Talk(6,"Uworld50_20","Bạch cô nương! Xưa nay chánh tà đều không dung hợp, Từ Đại Nhạc hy vọng cô sẽ rời xa Từ Trung Nguyên ","Rời xa anh ấy thì ta sống còn ý nghĩa gì? Cũng vì muốn được suốt đời sống bên cạnh anh ấy mà ta đã thay đổi rất nhiều, tại sao các người không nhìn thấy được những điều này?","Cô thật sự là muốn kháng lại sự quyết định của lệnh tôn sao?","Ta chỉ muốn sớm được thành thân với Trung Nguyên đại ca, sau đó sẽ rút lui khỏi giang hồ chuyên tâm nuôi chồng nuôi con, không màng gì đến thế sự loạn lạc nữa. Như vậy thì có gì nên tội chứ?","Có thật sự như vậy không","Trời xanh chứng giám, nếu như tiểu nữ có nửa lời giả dối, xin hãy nổi sấm sét đánh chết tươi ngay. Tiểu nữ không hề oán trách")
	elseif (GetSeries() == 1) and (GetFaction() == "wudu") then
		if (UTask_wu == 20*256+10) then
			i = GetItemCount(85)				-- 人头
			if (i >= 7) then
				Talk(1,"L20_prise","Tiên tử! Thuộc hạ đã mang 7 cái đầu của 'La Tiêu Sơn Thất Quỷ 'về đây rồi ")
			else
				Talk(1,"","Chẳng phải là ngươi đã đi La Tiêu sơn rồi ư? Tại sao vẫn còn có mặt ở đây?")
			end
		elseif ((UTask_wu == 20*256) and (GetLevel() >= 20)) then		--20级任务
			Talk(4,"L20_get","ầy! Vừa mới đến! Có nhớ quy tắc không vậy? Đã lâu quá rồi, tại sao vẫn chưa giao 'Nhân Đầu Tráng' ra đây","Nhân Đầu Tráng là cái gì?","Đó là những cái đầu bọn nghịch phản với Ngũ Độc Giáo ","Thuộc hạ ngu đần! Xin tiên tử chỉ dạy thêm lần nữa")
		else							-- 常规对话
			Skill150Dialog("Luôn luôn có kẻ ngu ngốc không biết sống chết là gì, không lẽ trẻ đẹp như bổn tiên tử ta đây lại là một điều sai trái hay sao?")
		end
	else
		Skill150Dialog("Đối với bổn tiểu thư mà nói, cái loại gọi là nam nhân thì không mời họ họ cũng dẫn xác đến, đối xử tốt với họ một chút, thì một tên hai tên đang bán mạng cho ta đó thôi.")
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
	Say("Cái bọn La Tiêu Sơn đó rất thèm khát sắc đẹp của tiên tử này! Hừ! Cóc thối mà đòi ăn thịt thiên nga! Ngươi hãy chịu khó lên La Tiêu Sơn lần nữa, giết sạch hết bọn chúng cho ta",2,"Dạ! Thuộc hạ sẽ lập tức đi lấy đầu bọn chúng. /L20_get_yes","Thuộc hạ võ công kém cỏi, e rằng. /L20_get_no")
end;

function L20_get_yes()
	Talk(1, "", "Vậy thì ta sẽ đợi để nghe tin tốt của ngươi nhé!")
	SetTask(10,20*256+10)
	AddNote("Vì Bạch Doanh Doanh, đến La Tiêu sơn đễ giết La Tiêu Thất Quỷ ")
	Msg2Player("Vì Bạch Doanh Doanh, đến La Tiêu sơn đễ giết La Tiêu Thất Quỷ ")
end;

function L20_get_no()
	Talk(1,"","Ta đã vốn biết ngươi chỉ là một tên tiểu quỷ nhát gan. Thật là thứ vô dụng!")
end;

function L20_prise()
	Talk(1,"","Hahaha! Thật vui quá! Ngươi thật rất có bản lĩnh! Được! Tiên tử ta giữ lời thăng ngươi là Thôi Mệnh Sứ Giả ")
	i = GetItemCount(85)				-- 人头
	for j = 1,i do DelItem(85) end
	SetTask(10,30*256)
	SetRank(51)
--	AddMagic(70)
--	AddMagic(66)
	add_wu(30)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng Bạn! Đã được thăng là Ngũ Độc Giáo Thôi mệnh sứ giả Sẽ được học võ công: Xích Diệm Thực Thiên, Tạp Nan Dược Kinh ")
	AddNote("Vì Bạch Doanh Doanh, đi giết La Tiêu sơn thất quỷ, được thăng là: Thôi Mệnh Sứ Giả ")
end;

function Uworld50_20()
	SetTask(50,30)
	Msg2Player("Nghe những lời của Bạch Doanh Doanh, bạn cũng cảm thấy đồng cảm, thương xót, nhưng không biết làm cách nào để giúp đỡ ")
end
