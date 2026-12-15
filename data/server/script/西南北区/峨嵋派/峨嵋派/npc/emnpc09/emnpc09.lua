--description: 峨嵋派穆云慈 
--author: yuanlan	
--date: 2003/3/5
--update: Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-12)
Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_em = GetTask(1)
	if (GetSeries() == 2) and (GetFaction() == "emei") then
		if (UTask_em == 30*256+50) then				-- 30级任务中
			if (HaveItem(120) == 1) then		-- 任务完成
				L30_prise()
			else
				Talk(1,"","Phiền muội đến<color=Red>bờ hồ ở hậu sơn<color>tìm xem. <color=Red>Hỏa hồ<color>thích ăn<color=Red>đùi gà<color>nhất.Hãy dùng đùi gà để dụ nó trở về, nếu không nó sẽ không đi với kẻ lạ mặt đâu.")
			end
		elseif (UTask_em == 30*256) and (GetLevel() >= 30) then		-- 30级任务启动
			Say("<color=Red>Hỏa hồ<color> của ta không thấy nữa, muội có thể giúp ta tìm không?", 2, "Tìm giúp /L30_get_yes", "Không còn thời gian nữa /L30_get_no")
		elseif (UTask_em >= 40*256) then   							--已经完成30级任务，尚未出师
			Skill150Dialog("Tiểu sư muội, cám ơn muội giúp ta!")
		else
			Skill150Dialog("Hỏa Hồ đâu, Hỏa Hồ ngươi ở đâu, ngươi chạy đâu rồi hả? Nhanh ra đây mau!")
		end
	elseif (UTask_em == 70*256) then								--已经出师
		Skill150Dialog("Tiểu sư muội phải hạ sơn à? Ta và hỏa hồ sẽ rất nhớ muội.")
	else
		Skill150Dialog("Hỏa Hồ của ta đã thông linh rồi, không thể nào là người bất lương được.")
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

function L30_get_yes()
	Talk(1,"","Tốt lắm! Phiền muội đến <color=Red>bờ hồ ở hậu sơn<color> tìm xem. Hỏa hồ thích ăn <color=Red>đùi gà<color>. Hãy dùng đùi gà để dụ nó trở về, nếu không nó sẽ không đi với kẻ lạ mặt đâu.")
	SetTask(1, 30*256+50)
	AddNote("ở gần hậu đường Nga Mi phái (242, 305) gặp Mục Vân Tư, nhận <color=red>nhiệm vụ Hoả Hồ<color>, đi đến phái sau núi Ngạc Ngư tìm Hoả Hồ. ")
	Msg2Player("Tiếp nhận nhiệm vụ Hoả Hồ của Mục Vân Tư, đi đến phía sau núi Ngạc Ngư tìm Hoả Hồ. ")
end;

function L30_get_no()
end;

function L30_prise()
	Talk(1,"","Hỏa hồ à! Muội thật là đồ tinh ranh, lần sau không để ngươi chạy lung tung nữa! Cảm ơn muội đã giúp ta!")
	DelItem(120)
	SetRank(16)
	SetTask(1, 40*256)
--	AddMagic(385)
--	AddMagic(82)
--	AddMagic(89)
	add_em(40)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Được phong là: Bạch Liên Tiên Tử ")
	AddNote("Mang Hoả Hồ giao cho Mục Vân Từ, hoàn thành nhiệm vụ Hoả Hồ, được phong là: Bạch Liên Tiên Tử ")
end;	
