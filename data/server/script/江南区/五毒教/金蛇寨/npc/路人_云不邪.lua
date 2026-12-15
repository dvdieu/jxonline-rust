-- 五毒 路人NPC 金蛇寨主云不邪 40级任务
-- by：Dan_Deng(2003-08-05)
-- update by: xiaoyang(2004\4\13) 加入90级门派任务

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
	tbDailog.szTitleMsg = "<npc>Ngũ Độc Giáo chúng ta có vô vàn độc dược, có một số độc dược là dùng hàng trăm loại độc vật mà luyện chế, loại độc bí truyền này, chỉ cần chạm nhẹ một chút thôi, thì sẽ chết không có vết tích"
	G_TASK:OnMessage("Ngũ Độc", tbDailog, "DialogWithNpc")
	tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", main2)
	tbDailog:Show() 
end

function main2()
	UTask_wu = GetTask(10)
	Uworld124 = GetTask(124)
	if(GetSeries() == 1) and (GetFaction() == "wudu") then
		if((UTask_wu == 40*256+10) and (HaveItem(143) == 1)) then		-- 任务进行中
			L40_prise()
		elseif((UTask_wu == 40*256) and (GetLevel() >= 40)) then		--40级任务
			Say("Ngươi hãy đi đến Kim Xà Huyết trạch bắt cho ta một con Nhãn Kính Vương Mãng Xà,ta muốn uống máu của nó để tăng cường công lực ",2,"Tuân lệnh!/L40_get_yes","Thuộc hạ vẫn còn một chuyện khác. /L40_get_no")
		else							-- 常规对话
			Skill150Dialog("Đây là một thế giới cường giả sinh tồn, muốn tiếp tục sống thì hãy nhanh nhanh mà đi luyện công đi!")
		end
	elseif (Uworld124 == 10) then
		Talk(9,"Uworld_envelop","Vân Bất Tà!","Ai da! Trông thật là đẹp trai! Ngươi tìm tiểu Vân này có việc gì?","Mau đưa thuốc giải Âm Dương Tiếu ra đây!","Thì ra là ngươi muốn là ah hùng! Được thôi! Chỉ cần ngươi chịu ở lại đây với ta thì muốn gì cũng được"," Phì! Ngươi là một kẻ nham hiểm độc ác, nếu không đưa thuốc giải ra đây, thì sẽ không ai còn nhận ra bộ dạng của ngươi nữa!","Hừ! Cái tên không biết tốt xấu là gì! Được! ở đây ta có một bức thư, ngươi hãy mang giúp ta đến Đường Môn giao cho Tuyệt Xuân Tẩu Đường Dã. Rồi ngươi sẽ có cái ngươi muốn. ","Ta dựa vào đâu để tin ngươi?","Lão tử đây mặc dù tiếng tăm trên giang hồ có hơi xấu. Nhưng mà ngươihãy cứ thử đi hỏi xem, có phải ta là người luôn biết giữ chữ Tín hay không","Tạm thời tin ngươi một lần")
	elseif (Uworld124 == 20 ) and (HaveItem(385) == 0) then
      Talk(1,"","Bằng hữu! Đừng có vội vàng như vậy! Thư ta vẫn còn chưa đưa,ngươi làm sao có thể đi gặp Đường Dã ")
      AddEventItem(385)
      Msg2Player("Tiếp nhận thư tín của Vân Bất Tà ")
	elseif (Uworld124 == 30) and (HaveItem(386) == 1) then
		DelItem(386)
		SetTask(124,35)
      Talk(5,"Uworld124_jump","Sao hả?","ầy! Đã bị hắn phát hiện ra trong thư có độc!","Sao lại thế được! Ta bỏ độc rất bí mật cẩn thận hắn làm sao có thể điều tra ra được! Đưa lại cho ta!","A!...Trên thư này lại có một loại kịch độc khác!","Vân Bất Tà! Hại người thì cũng sẽ đến lúc bị người hại! Ngươi sống không hết ngày hôm nay đâu!")        
	elseif (Uworld124 == 35) then
		Talk(1,"Uworld124_jump","Qua đây! Cùng chơi với tiểu Vân đi!")
	elseif (Uworld124 == 40) and (HaveItem(387) == 0) then
		SetTask(124,35)
		Talk(2,"Uworld124_jump","Vân lão tặc! Mau đưa một phần thuốc giải ra đây!","Phì! Lúc nãy ta có hơi sơ suất nên mới trúng kế của ngươi! Đừng có quá vọng tưởng! Xem đây! ")
	elseif (Uworld124 >= 40) then			-- 任务完成
		Talk(1,"","Ngươi. Thật quá ác độc! ")
	else
		Skill150Dialog("Ngũ Độc Giáo chúng ta có vô vàn độc dược, có một số độc dược là dùng hàng trăm loại độc vật mà luyện chế, loại độc bí truyền này, chỉ cần chạm nhẹ một chút thôi, thì sẽ chết không có vết tích")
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

function L40_get_yes()
	Talk(1,"","Được rồi! Hãy nhớ là phải đi tìm một miếng 'xạ hương' trước, nếu không ngươi sẽ không thể khống chế được rắn")
	SetTask(10,40*256+10)
	AddNote("Đi đến Kim Xà huyết trạch để bắt một con Nhãn Kính vương Mãng Xà cho Vân Bất Tà ")
	Msg2Player("Đi đến Kim Xà huyết trạch để bắt một con Nhãn Kính vương Mãng Xà cho Vân Bất Tà ")
end;

function L40_get_no()
end;

function L40_prise()
	Talk(1,"","Ngươi là một trong số những người đã vào trong Kim Xà trạch mà còn sống sót trở về. Xem ra thì bản lĩnh của ngươi quả không tầm thường chút nào")
	SetTask(10,50*256)
	DelItem(143)
	SetRank(53)
--	AddMagic(356)
--	AddMagic(73)
	add_wu(50)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng Bạn!: Đã được thăng làm: Vô Đổng La Sát! Học được võ công: Xuyên Y Phá Giáp, Vạn Độc Thực Tâm ")
	AddNote("Tiến vào Kim Xà trạch bắt được Nhãn Kính vương Mãng Xà, được thăng là Vô Ưu La Sát ")
end;

function Uworld_envelop()
	AddEventItem(385)
	SetTask(124,20)
	Msg2Player("Tiếp nhận thư tín của Vân Bất Tà. ")
	AddNote("Tiếp nhận thư tín của Vân Bất Tà, đi tìm Đường Dã. ")
end

function Uworld124_jump()
	SetFightState(1)
	NewWorld(234,1616,3195)
end
