-- 丐帮 帮主何人我　10级任务、50级任务、重返师门任务
-- by：Dan_Deng(2003-07-28)
-- Update：Dan_Deng(2003-10-27)重写重返师门任务，并重新整理脚本

Include("\\script\\global\\skills_table.lua")
Include("\\script\\task\\lv120skill\\head.lua")
Include("\\script\\misc\\daiyitoushi\\toushi_function.lua")	-- 带艺投师

Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

function main()
	
	local nNpcIndex = GetLastDiagNpc();
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì."
	G_TASK:OnMessage("Cái Bang", tbDailog, "DialogWithNpc")
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 6) then
		tbDailog:AddOptEntry("Học kỹ năng cấp 120.", lvl120skill_learn)
	end
	tbDailog:AddOptEntry("Muốn thỉnh giáo việc khác", oldentence)
	tbDailog:Show() 
end
	

function oldentence()
--	check_skill()
	local UTask_gb = GetTask(8)
	local nFactID = GetLastFactionNumber();

	if (UTask_gb == 70*256) and (GetFaction() == "gaibang") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_gb == 70*256) and (GetTask(4) >= 5*256) and (GetTask(4) < 10*256) then		-- 以前接过入门任务的
		SetTask(4,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_gb == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(8,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (GetTask(4) == 70*256) and (GetTask(8) == 70*256) then			-- 转门派错误修正
		SetTask(4,75*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_gb == 80*256 and nFactID == 6 and GetCamp() == 1 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("gaibang");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_gb == 70*256 and nFactID == 6 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end

	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(6)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_gb = GetTask(8)
	if (GetTask(39) == 10) and (GetBit(GetTask(40),8) == 0) then				-- 世界任务：武林向背
		Talk(1,"","Cái bang và Kim Quốc không đội trời chung, hơn nữa Minh chủ có lệnh, tại hạ không dám không nghe! Mời ngươi về chuyển lời: Cái Bang trên dưới sẽ nghe theo lệnh của ngài.")
		Uworld40 = SetBit(GetTask(40),8,1)
		SetTask(40,Uworld40)
	elseif (GetSeries() == 3) and (GetFaction() == "gaibang") then
		if (UTask_gb == 50*256+60) then		-- 50级任务完成
			Talk(1,"L50_prise","Chuyện này là như vậy đó, đệ tử đã đem tấm Trung Nguyên địa đồ giao cho Trương Đại Nhân, nhờ ông ta trình lên Hoàng Thượng.")
		elseif ((UTask_gb == 50*256+10) or (UTask_gb == 50*256+20)) and (HaveItem(199) == 0) then		--任务中，道具丢了
			Talk(2,"","Sao ngươi cẩu thả thế này! Ta dặn đi dặn lại mấy lần rồi phải cẩn thận giữ bức địa đồ chứ, sao có thể đánh rơi được!","ở đây còn một bản, lần này phải cẩn thận hơn đó, đừng để xảy ra chuyện nữa!")
			AddEventItem(199)
		elseif ((UTask_gb == 50*256) and (GetLevel() >= 50)) then		--50级任务启动
			Say("Trong cẩm hộp này là một bức tranh miêu tả Trung Nguyên địa đồ, cần người đem đến Lâm An dâng cho triều đình. Ngươi có đồng ý đi không?",2,"Đồng ý!/L50_get_yes","Đệ tử còn yếu kém quá! E không đương nỗi việc này!/no")
		elseif (UTask_gb == 10*256+40) and (HaveItem(76) == 1) and (HaveItem(77) == 1) and (HaveItem(78) == 1) and (HaveItem(79) == 1) and (HaveItem(80) == 1) then
			L10_prise()
		elseif (UTask_gb == 10*256) and (GetLevel() >= 10) then		--10级任务启动
			Talk(3,"L10_get","Người sống trên đời, đừng nên thù oán lẫn nhau, ăn uống no say qua ngày thì tốt biết mấy!","Bang chủ! Có phải ngài đã uống say rồi phải không?","Hahaha, càng say ta càng tỉnh đấy! Ta là ai! Ai là ta! Hahaha!")
		elseif (UTask_gb == 80*256) then						-- 重返后的自由出入
			Say("Khiếu hóa tử ta đây chí tại bốn phương ngươi đừng suốt ngày ngồi không ra đấy!",2,"Dạ! Đệ tử muốn ra giang hồ rèn luyện thêm!/goff_yes","Đệ tử tự thấy mình võ nghệ còn kém, chưa thể xuất sư!/no")
		elseif (UTask_gb > 10*256) and (UTask_gb < 20*256) then		--10级任务进行时的普通对话
			Talk(1,"","Sao rượu còn chưa mang đến? Lẹ đi nào, lẹ đi!")
		else
			Talk(1,"","Trước giờ Thánh nhân đều phiền muộn chỉ có như ta đây mới vui vẻ thôi.")
		end
--	elseif (UTask_gb == 5*256+20) then			-- 转门派完成
--		Talk(1,"defection_complete","何人我：很好，弃暗投明更是大智大勇。到抗金前线上去证明你的赤胆忠心吧！")
	elseif (GetSeries() == 3) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_gb == 70*256) and ((GetTask(4) < 5*256) or (GetTask(4) == 75*256)) then		-- 重返师门任务
		Talk(3,"return_sele","Khiếu hóa tử bên ngoài chịu nhiều lời đàm tiếu quá!","Đương nhiên, cho cơm ngươi ăn phải có chút gì đó chứ, chuyện đương nhiên thôi, haha!","Thường không cho cơm ăn còn bắt chúng tôi ra để trút giận nữa đấy!")
	elseif (GetCamp() == 4) and ((UTask_gb == 70*256+10) or (UTask_gb == 70*256+20)) then		-- 重返师门任务中
		Say("5 vạn lượng đã chuẩn bị xong chưa vậy?",2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/return_uncompleted")
--	elseif (GetTask(4) == 70*256+10) and (HaveMagic(128) >= 0) then		-- 天忍重返门派，收回亢龙有悔
--		Say("何人我：本帮与金国誓不两立，你竟想背弃本教投靠金国？",2,"属下心意已决/defection_yes","对不起，属下知错了/no")
	else
		Talk(1,"","Bả Tửu Đương Ca, Nhân Sinh Kỷ Hà.")
	end
end;
---------------------- 技能调整相关 ------------------------
function check_skill()		-- 目前没有玩家变动修改需求，没有60级技能
	x = 0
	skillID = 121					-- 
	i = HaveMagic(skillID)
	if (i >= 0) then
		x = x + 1
		DelMagic(skillID)
		AddMagicPoint(i)
	end
	if (x > 0) then		-- 若有技能发生变化，则踢下线，否则返回继续流程
		Say("Vi sư nay phải bế quan để suy nghĩ, nay đem võ nghệ tuyệt học bổn giáo truyền cho ngươi, học xong nên nghĩ ngơi một lát, tránh việc tổn thương kinh mạch.",1,"Đa tạ sư phụ /KickOutSelf")
	else
		return
	end
end

--------------------- 转门派相关 ------------------------
function defection_complete()
	SetRevPos(115,53)		  			--等待提供重生点
	SetTask(8, 10*256)				-- 直接入门
	SetFaction("gaibang")       			--玩家加入门派
	SetCamp(1)
	SetCurCamp(1)
	SetRank(37)
	AddMagic(117)
	Msg2Player("Hoan nghênh bạn gia nhập Cái bang,trở thành đệ tử không túi!")
	Msg2Player("Học được Kiến Nhân Thần Thủ, Diên Môn Thác Bát")
	AddNote("Gia  nhập Cái bang, trở thành Đệ tử không túi! Học được Kiến Nhân Thần Thủ, Diên Môn Thác Bát")
	Msg2Faction("gaibang",GetName().."Có thêm người của Thiên Nhẫn gia nhập, lực lượng Cái bang đã mạnh thêm",GetName())
end

--------------- 重返师门相关 ------------------------
function goff_yes()
	Talk(1,"","Tốt! nhớ đấy gặp chuyện bất bình, phải ra tay nghĩa hiệp đó!")
	SetTask(8,70*256)
	AddNote("Rời khỏi Cái bang, tiếp tục hành tẩu giang hồ ")
	Msg2Player("Bạn rời khỏi Cái bang, tiếp tục hành tẩu giang hồ ")
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
end

function return_sele()
	Say("Haha, mau trở về bổn bang đi, mọi người có thể cùng nhau ăn cơm, không ai trút giận ai đâu mà lo.",2,"Đa tạ Bang chủ!/return_yes","Thôi không cần đâu!/return_no")
end;

function return_yes()
	Talk(2,"","Chỉ tại bổn bang chi các khoản lớn, thường không đủ xoay sở, nếu ngươi muốn trùng phải bổn phái thì phải quyên góp 50000 lượng.","Được! Đệ tử chuẩn bị tiền ngay đây.")
	SetTask(8,70*256+20)
	AddNote("Giao nộp 50000 lượng, trùng phản Cái bang.")
	Msg2Player("Giao nộp 50000 lượng, trùng phản Cái bang.")
end;

function return_no()
	Talk(1,"","Sư phụ, con cảm thấy sống trên đời phải gầy dựng sự nghiệp, không thể ăn bám người khác qua ngày được. Vì vậy còn tính không quay lại đâu.")
end;

function return_complete()
	if(GetCash() >= 50000) then
		Talk(1,"","Haha, không ngờ ngươi chuẩn bị đủ số ngân lượng mà ta nói, tốt lắm! Ta lấy thân phận bang chủ cho ngươi trùng phản bổn phái đồng thời đảm nhiệm chức Cửu Đại Trưởng Lão của bổn giáo.")
		Pay(50000)
		SetTask(8,80*256)
		SetFaction("gaibang")
		SetCamp(1)
		SetCurCamp(1)
		SetRank(78)
--		if (HaveMagic(130) == -1) then
--			AddMagic(360)
--			AddMagic(130)
		add_gb(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Bạn học được tuyệt học trấn phái Túy Điệp Cuồng Vũ, võ công Tiêu Diêu Công")
--		end
		AddNote("Đã được phép trở lại Cái bang")
		Msg2Player(GetName().."Trùng phản Cái bang, được phong là Cửu Đại Trưởng Lão")
	else
		Talk(2,"","Đừng nghĩ ta đã say, ngân lượng thì ta nhìn rõ lắm, đây không đủ 5 vạn lượng mà!","Xin lỗi! Là tôi đếm nhầm, để tôi kiểm tra lại.")
	end
end;

function return_uncompleted()
	Talk(1,"","5 vạn lượng không phải số nhỏ, ngươi từ từ đi không sao đâu!")
end;

---------------- 门派任务相关 -----------------------
function L10_get()
	Say("Đi nhanh mua giúp ta 5 loại danh tửu Giang Nam đến đây gồm: Huệ Tuyền Tửu, Kim Lăng Xuân, Bách Hoa Nhưỡng, Kinh Hoa Lộ, Song Câu Đại Khúc.",2,"Đi mua rượu/L10_get_yes","Giả vờ như không nghe/no")
end;

function L10_get_yes()
	SetTask(8,10*256+10)
	AddNote("Tiếp nhận nhịêm vụ cấp 10, đi mua 5 loại rượu Huệ Tuyền Tửu, Kim Lăng Xuân, Bách Hoa Nhưỡng, Kinh Hoa Lộ, Song Câu Đại Khúc về cho Bang chủ.")
	Msg2Player("Tiếp nhận nhịêm vụ cấp 10, đi mua 5 loại rượu Huệ Tuyền Tửu, Kim Lăng Xuân, Bách Hoa Nhưỡng, Kinh Hoa Lộ, Song Câu Đại Khúc về cho Bang chủ.")
end;

function L10_prise()
	Talk(2,"","Bang chủ, rượu tôi đã mua về rồi!","Tốt! Huynh đệ lại uống chung đi nào?")
	DelItem(76)
	DelItem(77)
	DelItem(78)
	DelItem(79)
	DelItem(80)
	SetTask(8,20*256)
	SetRank(38)
--	AddMagic(116)
--	AddMagic(115)
	add_gb(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	AddNote("Mua đủ 5 lại rượu, hoàn thành nhiệm vụ cấp 10, trở thành Chấp Đại đệ tử ")
	Msg2Player("Chúc mừng bạn! Được phong là Chấp Đại đệ tử! Học được Cái bang Chưởng pháp, Cái bang Bổng pháp.")
end;

function L50_get_yes()
	Talk(1,"","Tấm Trung Nguyên địa đồ này quan hệ trọng đại, cẩn thận đừng để lọt vào tay người Kim đấy!")
	SetTask(8,50*256+10)
	AddEventItem(199)
	AddNote("Tiếp nhận nhiệm vụ cấp 50, hiến tặng bức Địa đồ Trung nguyên cho triều đình.")
	Msg2Player("Tiếp nhận nhiệm vụ cấp 50, hiến tặng bức Địa đồ Trung nguyên cho triều đình.")
end;

function L50_prise()
	Talk(1,"","Bang chủ: Ngươi làm tốt lắm, mong rằng việc làm lần này giúp cho sự nghiệp kháng Kim, để khỏi bỏ công không vô ích!")
	SetTask(8,60*256)
	SetRank(42)
--	AddMagic(128)
--	AddMagic(125)
	add_gb(60)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Được phong là Đại Long đầu! Học được võ công Kháng Long Hữu Hối, Bổng Đả ác Cẩu.")
	AddNote("Giao thành công bức Địa đồ Trung nguyên cho Trương Tuấn, hoàn thành nhiệm vụ cấp 50. Trở thành Đại Long đầu.")
end;

function no()
end;
