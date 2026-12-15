-- 少林 路人NPC 玄慈 50级任务
-- by：Dan_Deng(2003-08-04)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_sl = GetTask(7)
	if (GetSeries() == 0) and (GetFaction() == "shaolin") then
		if ((UTask_sl == 50*256+30) and (HaveItem(28) == 1)) then		-- 50级任务进行中
			L50_prise()
		elseif ((UTask_sl == 50*256) and (GetLevel() >= 50)) then		--50级任务启动
			Talk(2,"L50_get","Dịch Cốt Kinh, 'Dịch Cân kinh' và 'Tẩy Tủy Kinh' được gọi là 'Thiếu Lâm Tam Kinh', tương truyền do Đạt Ma Sư Tổ viết, chính là tinh túy võ học của bổn phái.","Năm xưa Kim binh Nam hạ, để tránh Bảo điển rơi vào tay giặc, trong lúc hỗn loạn, đệ tử của bổn tọa là Trừng Viễn đã đem tam kinh đi giấu trong khu rừng tùng phía sau tự. Trong cuộc chiến, Trừng Viễn do bảo vệ Tàng Kinh các nên đã tử thương. Về sau các tăng chúng vào rừng tùng chỉ tìm được 'Dịch Cân Kinh' và 'Tẩy Tủy Kinh' còn 'Dịch Cốt Kinh' thì vẫn chưa tìm thấy.")
--		elseif (UTask_sl == 70*256+10) then			-- 重返门派任务完成
--			Say("玄慈：十顶僧帽你收集齐了吗？",2,"已经准备好了/return_completed","请再等一段时间/return_sele_no")
--		elseif (UTask_sl == 70) then			-- 重返门派任务
--			Talk(1,"return_sele","玩家：师父，我出师了还可以借阅藏经阁中的书籍吗？")
		else							-- 常规对话
			Talk(1,"","Cổ tịch bảo điển của bổn tự rất nhiều, Kim quốc nhòm ngó đã lâu.")
		end
	else
		Talk(1,"","Tàng Kinh Các còn là pháp đường, là nơi các cao tăng thuyết kinh giảng pháp, Tàng Kinh Các của bổn tự có rất nhiều kinh Phật, rất nhiều tuyệt bản trân phẩm.")
	end
end;

function L50_get()
	Say("Nếu 'Dịch Cốt Kinh' thật sự đã bị đệ tử ta làm mất, thì thật hổ thẹn với Phật Tổ!",2,"Tìm giúp /L50_get_yes","Ta không quan tâm!/L50_get_no")
end

function L50_get_yes()
	SetTask(7,50*256+10)
	AddNote("Nhận nhiệm vụ tìm kinh của Thiếu Lâm: Tìm lại quyển Dịch Cốt Kinh được Trừng Viễn giấu. ")
	Msg2Player("Nhận nhiệm vụ tìm kinh của Thiếu Lâm: Tìm lại quyển Dịch Cốt Kinh được Trừng Viễn giấu. ")
end;

function L50_get_no()
end;

function L50_prise()
	Talk(1,"","Đây đúng là 'Dịch Cốt Kinh'! Hay quá.....")
	SetTask(7,60*256)
	DelItem(28)
	SetRank(6)
--	AddMagic(271)
--	AddMagic(11)
--	AddMagic(19)
	add_sl(60)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	AddNote("Tìm được Dịch Cốt Kinh, hoàn thành nhiệm vụ tìm kinh. Thăng cấp Phục ma Thiên Vương. ")
	Msg2Player("Chúc mừng bạn! Bạn đã thăng chức Phục ma Thiên Vương của Thiếu Lâm phái! Học được võ công Long Trảo Hổ Trảo, Hoành Quy Lục Hợp, Ma Ha Vô Lượng. ")
end;
