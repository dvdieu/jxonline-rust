--description: 峨嵋派妙如 
--author: yuanlan	
--date: 2003/3/4
--update: Dan_Deng(2003-07-22), 加入门派任务的等级要求
--update: Dan_Deng(2003-07-24), 加“重返门派”任务
-- Update: Dan_Deng(2003-08-12)
-- Update: Dan_Deng(2003-09-21)重新设计重返门派与镇派绝学相关（取消与此脚本相关部份）
Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_em = GetTask(1);
	if (GetSeries() == 2) and (GetFaction() == "emei") then
		if (UTask_em == 20*256) and (GetLevel() >= 20) then		--接到20级任务
			Say("Gần đây ở <color=Red>Hậu sơn sơn động<color> thường có <color=Red>Mãnh Hổ<color> xuất hiện, hại chết vô số bá tánh lên núi dâng hương. Ta thân là đệ tử Phật môn sao co thể mắt lấp tai ngơ nhìn Mãnh Hổ sát hại dân lành? Muội có thể đi thu phục hổ dữ không?", 2, "Đồng ý!/L20_get_yes", "Lực bất tòng tâm /L20_get_no")
		elseif (UTask_em == 20*256+80) then										--20级任务过程中
			L20_prise()
		elseif (UTask_em == 20*256+50) then
			Talk(1,"","Cầm tặc tiên cầm vương! Muội chỉ cần thu phục được <color=Red>Hổ vương <color>. Những con hổ còn lại sẽ không dám tác quái. Hổ vốn cứng đầu, muội phải thu phục nó <color=Red>3 lần <color>, nó mới biết khuất phục thật sự.")
		elseif (UTask_em >= 30*256) then   							--已经完成20级任务，尚未出师
			Skill150Dialog("Muội có đủ bản lĩnh vào hang Hổ thu phục Mãnh Hổ, thật xứng danh là đệ tử Nga Mi!")
		else
			Skill150Dialog("Võ học và Phật lý đều cần phải thấu rõ, chuyện trên đời chỉ cần có lòng ắt sẽ được thành tựu.")
		end
	elseif (UTask_em >= 70*256) then										--已经出师
		Skill150Dialog("Theo huệ căn của muội, ắt sẽ có thành tựu, đến lúc muội phải rời xa tỷ muội ta!")
	else
		Skill150Dialog("Võ học và Phật lý đều cần phải thấu rõ, chuyện trên đời chỉ cần có lòng ắt sẽ được thành tựu.")
	end
end;

function Skill150Dialog(szTitle)
	local nNpcIndex = GetLastDiagNpc();
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = format("<npc>%s", szTitle)
	G_TASK:OnMessage("Nga Mi", tbDailog, "DialogWithNpc")
	tbDailog:Show() 
end

function L20_get_yes()
	Talk(1,"","Cầm tặc tiên cầm vương! Muội chỉ cần thu phục được <color=Red>Hổ vương <color>. Những con hổ còn lại sẽ không dám tác quái. Hổ vốn cứng đầu, muội phải thu phục nó <color=Red>3 lần <color>, nó mới biết khuất phục thật sự.")
	SetTask(1, 20*256+50)
	AddNote("Gặp ni cô Diệu Như ở Giảng Kinh đường (240, 308) , nhận <color=red>nhiệm vụ phục hổ<color>, đi lên Mãnh Hổ động sau núi thu phục hổ dữ. ")
	Msg2Player("Gặp ni cô Diệu Như ở Giảng Kinh đường, nhận nhiệm vụ phục hổ, đi lên Mãnh Hổ động sau núi thu phục hổ dữ. ")
end;

function L20_get_no()
end;

function L20_prise()
	Talk(1,"","Muội có đủ bản lĩnh vào hang Hổ thu phục Mãnh Hổ, thật xứng danh là đệ tử Nga Mi!")
	SetRank(15)
	SetTask(1, 30*256)
--	AddMagic(93)
	add_em(30)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Đã được thăng làm Cẩm Y Ni! Học được Từ Hàng Phổ Độ. ")
	AddNote("Trở về giảng kinh đường của Nga Mi phái, phục mệnh Diệu Như, hoàn thành nhiệm vụ thu phục mãnh hổ, được phong là: Cẩm Y Ni. ")
end;
