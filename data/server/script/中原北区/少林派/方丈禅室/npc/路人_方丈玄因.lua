-- 少林 路人NPC 方丈玄因 10级任务、40级任务
-- by：Dan_Deng(2003-08-01)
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
	G_TASK:OnMessage("Thiếu Lâm", tbDailog, "DialogWithNpc")
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 0) then
		tbDailog:AddOptEntry("Học kỹ năng cấp 120.", lvl120skill_learn)
	end
	tbDailog:AddOptEntry("Muốn thỉnh giáo việc khác", oldentence)
	tbDailog:Show() 
end

function oldentence()

	local UTask_sl = GetTask(7)
	local nFactID = GetLastFactionNumber();
	
	if (UTask_sl == 70*256) and (GetFaction() == "shaolin") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_sl == 70*256) and (GetTask(3) >= 5*256) and (GetTask(3) < 10*256) then		-- 以前接过入门任务的
		SetTask(3,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_sl == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(7,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (GetTask(3) == 70*256) and (GetTask(7) == 70*256) then			-- 转门派错误修正
		SetTask(3,75*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_sl == 80*256 and nFactID == 0 and GetCamp() == 1 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("shaolin");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_sl == 70*256 and nFactID == 0 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end
	
	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(0)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_sl = GetTask(7)
	if (GetTask(39) == 10) and (GetBit(GetTask(40),7) == 0) then				-- 世界任务：武林向背
		Talk(1,"","Độc Cô Minh chủ đã có hùng tài chí lớn thế này, lão nạp đây nhất định nghe theo. Chỉ là bổn tự đang lâm vào cảnh bị trong tay người Kim, lão nạp không thể không màng đến tính mạng các chúng tăng trong chùa, không dám tùy tiện hành sự. Phiền anh về nói với Độc Cô Minh chủ lão nạp đây xin khướt từ.")
		Uworld40 = SetBit(GetTask(40),7,1)
		SetTask(40,Uworld40)
	elseif (GetSeries() == 0) and (GetFaction() == "shaolin") then
		if (UTask_sl == 10*256+10) and (HaveItem(26) == 1) then
			L10_prise()
		elseif ((UTask_sl == 10*256) and (GetLevel() >= 10)) then		--10级任务启动
			Say("A Di Đà Phật! Tất cả đệ tử nhập môn đều phải qua khảo nghiệm, ngươi đã chuẩn bị xong chưa?",2,"Ta đã sẵn sàng!/L10_get_yes","Ta chưa sẵn sàng!/L10_get_no")
		elseif (UTask_sl == 40*256+50) then		-- 40级任务进行中
			SetTaskTemp(43,0)		-- 临时变量43,计数回答正确的话
			Talk(1,"L40_sele3_1","Hai vị Sư thúc tổ nhờ đệ tử đem năm câu này chuyển lời cho Chưởng môn, nói tâm ý của hai người đã nằm trong năm câu nói này:")
		elseif ((UTask_sl == 40*256) and (GetLevel() >= 40)) then		--40级任务启动
			Say("Sư thúc tổ bổn môn Tịch Diệt hai người võ công đã đạt đến cảnh giới thượng thừa, nhưng do năm xưa hai vị vì muốn tránh né sự cấu xé tranh giành trong bổn phái, đã vào mật thất phía sau núi bế quan không bước chân ra, giờ đây thiên hạ đại loại, Trung Nguyên nguy hiểm bốn bề, vi sư đây muốn nhờ ngươi thỉnh hai vị Sư thúc tổ ra tìm cách hóa giải, ngươi đồng ý đi mời họ ra không?",2,"Đồng ý!/L40_get_yes","Đệ tử năng lực yếu kém, e không gánh vác được /no")
		elseif (UTask_sl == 80*256) or (UTask_sl == 80) then						-- 重返后的自由出入，以及技能调整检查判断
			check_skill()
		else
			Talk(1,"","Tốt! Tốt! Cố gắng lên! Phật Tổ sẽ phù hộ cho ngươi đó.")
		end
--	elseif (UTask_sl == 5*256+20) then			-- 转门派完成
--		Talk(1,"defection_complete","玄因方丈：阿弥陀佛，既入空门，就好好收拾心情钻研藏经阁内典籍，不要再去挂虑战场厮杀，国恨家仇了。")
	elseif (GetSeries() == 0) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_sl == 70*256) and ((GetTask(3) < 5*256) or (GetTask(3) == 75*256)) then		-- 重返师门任务
		Talk(1,"return_sele","Sư phụ, đệ tử có thể mượn kinh điển trong Tàng Kinh Các được không vậy?")
	elseif (GetCamp() == 4) and ((UTask_sl == 70*256+10) or (UTask_sl == 70*256+20)) then		-- 重返师门任务中
		Say("5 vạn lượng đã chuẩn bị xong chưa?",2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/return_uncompleted")
--	elseif (GetTask(3) == 70*256+10) and (HaveMagic(21) >= 0) then		-- 少林派重返门派，收回金钟罩
--		Say("玄因方丈：天王帮与金兵战火正酣，你若投入天王帮，恐金兵以此向本寺启衅。",2,"为免师父烦恼，请收回弟子名号/defection_yes","弟子考虑未周，请师父原谅/no")
	else							-- 常规对话
		Talk(1,"","Đối với tăng nhân trong chùa Thiếu Lâm mà nói, công phu là sự tu hành, sự tọa thiền. Mục đích luyện công của chúng ta là muốn thay đổi tố chất của một người, các tăng nhân luyện võ trong Thiếu Lâm chính là tu hành đấy.")
	end
end;
---------------------- 技能调整相关 ------------------------
function check_skill()
--	if (HaveMagic(273) == -1) then
--		AddMagic(273)					-- 如来千叶手
--		Msg2Player("你学会了“如来千叶手”")
--		Say("玄因方丈：为师这次闭关苦思数日，新创了一招“如来千叶手”，现在传授于你。你学完后先回去好好休息一番，以免伤到经脉。",1,"多谢师父/KickOutSelf")
--	else
		Say("Khô Thiên Tu Bất Tận, Nhất Phiến Du Tử Tâm. Giờ ngươi đã trở thành người trong giang hồ rồi nếu muốn xuống núi thì hãy đi đi!",2,"Đạ tạ phương Trượng ân chuẩn /goff_yes","Đệ tử không dám làm xằng làm bậy /no")
--	end
end
--------------------- 转门派相关 ------------------------
function defection_complete()
	Msg2Player("Hoan nghênh bạn gia nhập Thiếu Lâm phái, trở thành Tảo Địa Tăng. ")
	SetRevPos(103,51)		  			--设置重生点
	SetTask(7,10*256)					-- 入门
	SetFaction("shaolin")       	--玩家加入门派
	SetCamp(1)
	SetCurCamp(1)
	SetRank(1)
	AddMagic(10)
	Msg2Player("Học được Kim Cang Phục Ma. ")
	AddNote("Gia nhập Thiếu Lâm phái, trở thành Tảo Địa Tăng, học được Kim Cang Phục Ma. ")
	Msg2Faction("shaolin",GetName().." từ Thiên Vương bang đến gia nhập Thiếu Lâm phái. Lực lượng bổn phái đã mạnh lại càng mạnh!",GetName())
end

---------------------- 重返门派相关 --------------------------
function goff_yes()
	Talk(1,"","Hồng Trần Vọng Bất Xuyên, Phân Tranh Kỷ Thời Đình. Đi đi! Nhưng nhớ lấy xuống núi vẫn phải giữ lòng từ bi đấy.")
	SetTask(7,70*256)
	AddNote("Rời khỏi Thiếu Lâm tự, xuống núi tiếp tục hành tẩu giang hồ. ")
	Msg2Player("Rời khỏi Thiếu Lâm tự, xuống núi tiếp tục hành tẩu giang hồ. ")
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
end

function return_sele()
	Say("Xuất sư xong đã không còn là đệ tử Thiếu Lâm, đương nhiên là không được rồi. Nhưng nếu muốn tham khảo Phật lý thì Thiếu Lâm luôn rộng mở đón ngươi trùng phản môn phái.",2,"Ta muốn quay lại Thiếu Lâm /return_yes","Không cần đâu/no")
end;

function return_yes()
	Talk(1,"","Tượng Phật lâu ngày không tu sửa nên có phần hư hại, nếu như ngươi hóa duyên cho bổn tự 50000 lượng thì có thể trùng phản Thiếu Lâm..")
	SetTask(7,70*256+20)
	AddNote("Nộp 50000 lượng bạc để quay lại Thiếu Lâm ")
	Msg2Player("Nộp 50000 lượng bạc để quay lại Thiếu Lâm ")
end;

function return_complete()
	if(GetCash() >= 50000) then								-- 有50000两
		Talk(1,"","Rất tốt! Căn cứ theo sự đóng góp của ngươi cho bổn tự, được vinh hạnh nhận chức danh Hộ Pháp Trưởng lão.")
		Pay(50000)
		SetTask(7,80*256)
		SetFaction("shaolin")
		SetCamp(1)
		SetCurCamp(1)
		SetRank(72)
--		if (HaveMagic(273) == -1) then
--			AddMagic(273)
--			AddMagic(21)
		add_sl(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Bạn học được tuyệt học trấn Thiếu Lâm phái Như Lai Thiên Diệp, võ công Dịch Cân Kinh. ")
--		end
		AddNote("Đã quay trở lại Thiếu Lâm phái. ")
		Msg2Faction(GetName().." đã trở lại Thiếu Lâm, được phong là: Hộ Pháp Trưởng lão ")
	else
		Talk(1,"","A Di Đà Phật, hình như không đủ 5 vạn lượng thì phải.")
	end
end;

------------------------- 门派任务相关 --------------------------------
function L10_get_yes()
	Talk(1, "", "Chỉ cần ngươi thuận lợi lấy được Kim Liên hoa trong hẽm Mộc Nhân thì có thể thông qua khảo nghiệm")
	DelItem(26)
	SetTask(7,10*256+10)
	AddNote("Tiếp nhận thử thách của Thiếu Lâm phái: lấy Kim Liên Hoa từ Mộc Nhân Hạng. ")
	Msg2Player("Tiếp nhận thử thách của Thiếu Lâm phái: lấy Kim Liên Hoa từ Mộc Nhân Hạng. ")
end;

function L10_get_no()
end;

function L10_prise()
	Talk(1,"","Rất tốt! Ngươi được thăng làm Hộ Viện Võ Tăng.")
	DelItem(26)
	SetTask(7,20*256)
	SetRank(2)
--	AddMagic(8)
--	AddMagic(4)
--	AddMagic(6)
	add_sl(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	AddNote("Lấy được Kim Liên Hoa, trở lại gặp Huyền Nhân phương Trượng, hoàn thành thử thách Thiếu Lâm phái. Thăng cấp Hộ Viện Võ Tăng. ")
	Msg2Player("Chúc mừng bạn! Bạn đã thăng cấp Hộ Viện Võ Tăng của Thiếu Lâm phái! Học được Thiếu Lâm Quyền Pháp, Thiếu Lâm Côn Pháp, Thiếu Lâm Đao pháp. ")
end;

function L40_get_yes()
	SetTask(7,40*256+10)
	AddNote("Nhận lệnh của Huyền Nhân phương Trượng, đi thỉnh Tịch Diệt Nhị Tăng xuất quan. ")
	Msg2Player("Nhận lệnh của Huyền Nhân phương Trượng, đi thỉnh Tịch Diệt Nhị Tăng xuất quan. ")
end;

function L40_sele3_1()
	Say("Câu thứ nhất là:",5,"Sinh diệt biến dị, hư ngụy vô chủ /L40_sele3_2","Tứ đại khổ không, ngũ âm vô ngã /L40_sele3_2","Như thị quan sát, tiệm li sinh tử /L40_sele3_2","Thế gian vô thường, quốc thổ nguy tuyệt /L40_sele3_correct1","Tâm thị ác nguyên, hình vi tội tẩu /L40_sele3_2")
end;

function L40_sele3_correct1()
	SetTaskTemp(43,GetTaskTemp(43) + 1)		-- 答对一个问题值加1，全对方可进入
	L40_sele3_2()
end;

function L40_sele3_2()
	Say("Câu thứ hai là:",5,"Thế gian vô thường, quốc thổ nguy tuyệt /L40_sele3_3","Tứ đại khổ không, ngũ âm vô ngã /L40_sele3_correct2","Sinh diệt biến dị, hư ngụy vô chủ /L40_sele3_3","Như thị quan sát, tiệm li sinh tử /L40_sele3_3","Tâm thị ác nguyên, hình vi tội tẩu /L40_sele3_3")
end;

function L40_sele3_correct2()
	SetTaskTemp(43,GetTaskTemp(43) + 1)		-- 答对一个问题值加1，全对方可进入
	L40_sele3_3()
end;

function L40_sele3_3()
	Say("Câu thứ ba là:",5,"Tâm thị ác nguyên, hình vi tội tẩu /L40_sele3_4","Như thị quan sát, tiệm li sinh tử /L40_sele3_4","Tứ đại khổ không, ngũ âm vô ngã /L40_sele3_4","Thế gian vô thường, quốc thổ nguy tuyệt /L40_sele3_4","Sinh diệt biến dị, hư ngụy vô chủ /L40_sele3_correct3")
end;

function L40_sele3_correct3()
	SetTaskTemp(43,GetTaskTemp(43) + 1)		-- 答对一个问题值加1，全对方可进入
	L40_sele3_4()
end;

function L40_sele3_4()
	Say("Câu thứ bốn là:",5,"Như thị quan sát, tiệm li sinh tử /L40_sele3_5","Tâm thị ác nguyên, hình vi tội tẩu /L40_sele3_correct4","Thế gian vô thường, quốc thổ nguy tuyệt /L40_sele3_5","Sinh diệt biến dị, hư ngụy vô chủ /L40_sele3_5","Tứ đại khổ không, ngũ âm vô ngã /L40_sele3_5")
end;

function L40_sele3_correct4()
	SetTaskTemp(43,GetTaskTemp(43) + 1)		-- 答对一个问题值加1，全对方可进入
	L40_sele3_5()
end;

function L40_sele3_5()
	Say("Câu thứ năm là:",5,"Tứ đại khổ không, ngũ âm vô ngã /L40_sele3_result","Sinh diệt biến dị, hư ngụy vô chủ /L40_sele3_result","Như thị quan sát, tiệm li sinh tử /L40_sele3_correct5","Tâm thị ác nguyên, hình vi tội tẩu /L40_sele3_result","Sinh diệt biến dị, hư ngụy vô chủ /L40_sele3_result")
end;

function L40_sele3_correct5()
	SetTaskTemp(43,GetTaskTemp(43) + 1)		-- 答对一个问题值加1，全对方可进入
	L40_sele3_result()
end;

function L40_sele3_result()
	if (GetTaskTemp(43) == 5) then		-- 五句全对
		Talk(1,"","Nhiệm vụ này ngươi hoàn thành tốt lắm, vi sư sẽ thăng ngươi làm đệ tử cấp 40, đừng làm ta thất vọng nhé!")
		SetTask(7,50*256)
		SetRank(5)
--		AddMagic(20)
		add_sl(50)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		AddNote("Lấy được lời chỉ bảo từ chỗ Tịch Diệt Nhị Tăng, hoàn thành nhiệm vụ Tịch Diệt Nhị Tăng. Thăng cấp Truyền Kinh La Hán. ")
		Msg2Player("Chúc mừng bạn. Bạn đã thăng cấp Truyền Kinh La Hán của Thiếu Lâm phái! Học được võ công Sư Tử Hống. ")
	else
		Talk(1,"","Năm câu nói này là sao đây, có phải ngươi đã đọc ngược không?")
	end
	SetTaskTemp(43,0)			-- 用完后释放变量
end;

function no()
end
