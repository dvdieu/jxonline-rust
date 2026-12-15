--description: 峨嵋派清晓师太（峨嵋入门任务、50级任务、出师任务、重返门派任务）
--author: yuanlan	
--date: 2003/3/6
--update: Dan_Deng(2003-07-22), 加入门派任务的等级要求
--update: Dan_Deng(2003-07-24), 加“重返门派”任务
-- Update: Dan_Deng(2003-08-12)
-- Update: Dan_Deng(2003-09-21)重新设计重返门派与镇派绝学相关
-- Update：Dan_Deng(2003-10-27)为重返师门任务加入取消任务功能，以及与新门派对应
-- update: xiaoyang(2004\4\19) 峨嵋90级任务

Include("\\script\\global\\skills_table.lua")
Include("\\script\\global\\repute_head.lua")
Include("\\script\\task\\lv120skill\\head.lua")
Include("\\script\\misc\\daiyitoushi\\toushi_function.lua")	-- 带艺投师

Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

Include("\\script\\item\\skillbook.lua")

function main()
	
	local nNpcIndex = GetLastDiagNpc();
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì."
	G_TASK:OnMessage("Nga Mi", tbDailog, "DialogWithNpc")
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 4) then
		tbDailog:AddOptEntry("Học kỹ năng cấp 120.", lvl120skill_learn)
	end
	tbDailog:AddOptEntry("Muốn thỉnh giáo việc khác", oldentence)
	tbDailog:Show() 
	
end

function oldentence()
	local UTask_em = GetTask(1)
	local nFactID = GetLastFactionNumber();

	if (UTask_em == 70*256) and (GetFaction() == "emei") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_em == 70*256) and (GetTask(6) >= 5*256) and (GetTask(6) < 10*256) then		-- 以前接过入门任务的
		SetTask(6,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_em == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(1,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_em == 80*256 and nFactID == 4 and GetCamp() == 1 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("emei");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_em == 70*256 and nFactID == 4 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end

	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(4)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_em = GetTask(1)
	local Uworld125 = GetTask(125)
	if (GetTask(39) == 10) and (GetBit(GetTask(40),1) == 0) then				-- 世界任务：武林向背
		Talk(1,"","Bổn phái tuy là phận nữ lưu, nhưng chuyện Quốc gia hưng vong không thể đứng ngoài. Xin hồi đáp với Độc Cô minh chủ, Nga Mi tuân theo sự sắp xếp của người!")
		Uworld40 = SetBit(GetTask(40),1,1)
		SetTask(40,Uworld40)
	elseif (GetSeries() == 2) and (GetFaction() == "emei") then
		if (UTask_em == 80*256) then						-- 重返后的自由出入
			check_skill()
		elseif ((UTask_em == 60*256+50) and (HaveItem(24) == 1)) then		--拿到烟玉指环，出师任务完成
			DelItem(24)
			Talk(1,"L60_prise","Ngươi đã lấy được Trấn Phái chi Bảo về cho bổn phái, công lao thật không nhỏ! Với năng lực và trí tuệ của ngươi đã có thể thuận lợi xuất sư! Từ nay hành tẩu giang hồ phải giữ thân trong sạch, hãy nhớ lấy!")
		elseif (UTask_em == 60*256) and (GetLevel() >= 50) then		--出师任务启动
			DelItem(24)
			Say("Yên Ngọc Chỉ hoàn<color=Red> là tín vật của Chưởng môn, là trấn phái chi bảo của sư tổ bổn phái truyền lại. Nhưng mấy năm trước, bổn phái có một phản đồ <color=Red>Thanh Hòa<color>. Bà ta là sư tỷ của thầy, bởi không hài lòng ta làm chưởng môn nên đã lấy trộm <color=Red>Yên Ngọc Chỉ hoàn<color>, ngươi có bằng lòng giúp bổn phái đoạt <color=Red>Yên Ngọc Chỉ hoàn<color> về không?" , 2, "Đồng ý!/L60_get_yes", "Sợ không làm nổi /L60_get_no")
		elseif (UTask_em == 50*256+80) then													--50级任务完成
			L50_prise()
		elseif ((UTask_em == 50*256+50) or (UTask_em == 50*256+60)) and (HaveItem(23) == 0) then
			AddEventItem(23)
			Talk(1,"","Danh tiếng võ công của ngươi ngày một cao, quả là rường cột của bổn phái. Từ nay hành sự không được tùy tiện. Kim Cang Kinh này phải luôn mang theo mình!")
		elseif (UTask_em == 50*256) and (GetLevel() >= 50) then		--50级任务启动
			DelItem(23)
			Say("Ta với <color=Red>Tín Hải đại sư<color> trụ trì <color=Red>Tín Tướng tự<color> có quan hệ tri giao. Tín Tướng tự được xây dựng trong những năm đại nghiệp Tùy Dạng Đế, đến nay đã 555 năm. Để mừng ngày Tín Tướng tự thành lập, ta đây chuẩn bị một bộ Phật môn chí bảo <color=Red>'Kim Tuyến Tú Tượng Kim Cang Kinh'<color>để làm quà chúc mừng. Ngươi bằng lòng giúp ta tặng phần quà này chứ?", 2, "Đồng ý!/L50_get_yes", "Sợ không làm nổi /L50_get_no")
		elseif (UTask_em > 50*256) and (UTask_em < 60*256) then								--已经接到50级任务，尚未完成的普通对话
			Talk(1,"","Tặng được 'Kim Cang Kinh' chưa?")
		elseif (UTask_em > 60*256) and (UTask_em < 70*256) then				-- 出师任务中的普通对话
			Talk(1,"","<color=Red>Yên Ngọc Chỉ hoàn<color> là trấn phái chi bảo lưu lạc bên ngoài. Nghe nói gần đây <color=Red>Thanh Hòa<color> đang ở <color=Red>Trường Giang Nguyên đầu<color>, ngươi phải hết mực cẩn thận!")
		else
			Talk(1,"","Ngã Phật từ bi! Đã nhập môn phái ta, phải nghiêm thủ môn quy, mong ngươi chuyên tâm tu luyện, đừng phụ lòng kỳ vọng của ta!")
		end
--	elseif (UTask_em == 5*256+70) and (HaveItem(17) == 1) and (GetSeries() == 2) and (GetCamp() == 0) then		--拿到白玉如意，入门任务完成
--		enroll_prise()
	elseif (Uworld125 == 20) and (HaveItem(388) == 1)then
		Talk(7,"Uworld125_lose","Chào sư thái.","Các hạ là...?","Tại hạ nhận nhiệm vụ của Tiêu Bà Bà mang thánh vật Vô Tự Thiên Thư trao trả lại cho Nga Mi.","Thật hay lắm! Nào ngờ mấy trăm năm sau, thần công của sư tổ năm xưa đã trở về với Nga Mi. Này vị bằng hữu, xin đa tạ ngươi!","Không cần khách sáo!","Đây là Lệnh tiễn Chưởng môn tối cáo của Nga Mi. Hãy cầm lệnh tiễn đi Thành Đô tìm Tiêu Bà Bà nhận thù lao. Sau này quay về Nga Mi, có thể dùng lệnh tiễn điều động tất cả lực lượng của ta.","Đa tạ sư thái!.")
   elseif (Uworld125 == 30) and (HaveItem(389) == 0)then
   	Talk(1,"","Hãy yên tâm, Nga Mi ta đáp ứng điều kiện của ngươi quyết không hối hận. Lệnh bài đây!")
   	AddEventItem(389)
		Msg2Player("Lấy được lệnh tiễn của Nga Mi ")
   elseif (Uworld125 == 40) then
		Talk(5,"Uworld125_finish","Sư thái tìm tại hạ gấp thế, không biết có chuyện chi?","Nhiều đệ tử môn hạ ta vì luyện Vô Tự Thiên Thư mà kinh mạch đảo lộn, thân chịu trọng thương.","Sao? Không thể nào. Ta chưa hề động đến mật cấp.","Điều này ta biết. Chuyện xảy ra khi mang mật cấp trên người. Sư tổ luyện sách này dựa vào tài năng trời cho và sức mạnh nội lực. Nhưng chỉ người nào có duyên mới có thể lĩnh ngộ.","Hóa ra như thế.")
--	elseif (GetTask(6) == 5*256+10) then		-- 转派至翠烟门
--		Say("清晓师太：本门门规虽然不禁转投他派，但不可以带走本门任何武艺。你真的打算要投入翠烟门？",2,"不错，我意已决/defection_yes","不，我还是不改投了/defection_no")
	elseif (GetSeries() == 2) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_em == 70*256) and (GetTask(6) < 5*256) then		-- 重返师门任务
		Talk(5,"return_sele","Sư phụ ","Con lại trở lên núi chơi nữa hả? ","Dạ, quả thật con nhớ những ngày tháng trên núi vô cùng. ","ừ, ta cũng luôn nhớ đến những ngày con ở trên núi, chớp mắt một cái mà con đã xuống núi rồi. ","giang hồ hiểm ác, không thể lường hết mọi điều. Thật ra bây giờ con mong muốn được ở lại trên núi. ")
	elseif (GetCamp() == 4) and ((UTask_em == 70*256+10) or (UTask_em == 70*256+20)) then		-- 重返师门任务中
		Say("Đã chuẩn bị đủ 5 vạn lượng chưa?",2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/return_uncompleted")
	elseif (Uworld125 > 20) and (Uworld125 < 40)then
   	Talk(1,"","Nga Mi và các hạ vẫn còn chút duyên phận, sau này mong giúp đỡ thêm.")
	elseif (UTask_em < 10*256) and (GetSeries() == 2) then 								--尚未入门
		Talk(1,"","Đến hôm nay, Nga Mi ta đã có hơn 100 năm thu nhận đông đảo đệ tử, mở rộng thiện duyên, bất luận có nhập môn hay không, đã lên núi xem như người có duyên.")
	elseif (UTask_em == 70*256) then								--出师弟子（考虑重返门派的兼容）
		Talk(1,"","Ngươi đã xuất sư, từ nay hành tẩu giang hồ phải nhớ giữ thân trong sạch!")
	else														-- 非峨嵋派对话
		Talk(1,"","Tuy Nga Mi ta là phận nữ lưu, nhưng quyết không đứng sau các đại môn phái khác.")
	end
end;
---------------------- 技能调整相关 ------------------------
function check_skill()
--	if (HaveMagic(92) == -1) then
--		AddMagic(92)					--佛心慈佑
--		Msg2Player("你学会了“佛心慈佑”")
--		Say("清晓师太：为师这次闭关苦思数日，新创了一招“佛心慈佑”，现在传授于你。你学完后先回去好好休息一番，以免伤到经脉。",1,"多谢师父/KickOutSelf")
--	elseif  (HaveMagic(252) == -1) then
--		AddMagic(252)					--佛法无边
--		Msg2Player("你学会了“佛法无边”")
--		Say("清晓师太：为师这次闭关苦思数日，新创了一招“佛法无边”，现在传授于你。你学完后先回去好好休息一番，以免伤到经脉。",1,"多谢师父/KickOutSelf")
--	else
		Say("Lại muốn hạ sơn du ngoạn sao?",2,"Dạ vâng, xin sư phụ cho phép /goff_yes","Không, ta tự thấy công phutập luyện vẫn chưa đủ. /no")
--	end
end

----------------- 重返师门相关 ------------------
function goff_yes()				-- 重返后的自由出入（出）
	Talk(1,"","Tốt! Đi một ngày đàng học một sàng khôn.")
	SetTask(1,70*256)
	AddNote("Rời khỏi Nga Mi phái, lại ngao du giang hồ. ")
	Msg2Player("Bạn rời khỏi Nga Mi phái, lại ngao du giang hồ ")
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
end

function defection_yes()			-- 转派，收回原门派武功技能
-- 刷掉技能
	n = 0
	i=80; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 飘雪穿云
	i=101;x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 治疗术
	i=77; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 峨嵋剑法
	i=79; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 峨嵋掌法
	i=81; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 秋风叶
	i=82; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 四象同归
	i=83; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 望月
	i=84; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 风雨飘香
	i=85; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 一叶知秋
	i=86; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 流水
	i=87; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 冰心决
	i=88; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 不灭不绝
	i=89; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 梦蝶
	i=91; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 佛光普照
	i=93; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 慈航普渡
	i=252;x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 佛法无边
	i=92; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 佛心慈佑
	AddMagicPoint(n)
-- 刷完技能后继续转门派流程
	SetTask(6,5*256+20)
	SetTask(1,75*256)				-- 为原门派作个标记
	SetRank(74)
	if (GetRepute() < 200) then
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống "..GetRepute().."điểm!")
		AddRepute(-1 * GetRepute())
	else
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống 200 điểm! ")
		AddRepute(-200)
	end
	AddNote("Thanh Hiểu Sư Thái đã phế bỏ võ công, lấy lại danh hiệu Thánh nữ Kim Đỉnh, thông báo với thiên hạ là đã đuổi ngươi ra khỏi Nga Mi. Ngươi có thể gia nhập vào Thúy Yên môn rồi. ")
	Msg2Player("Thanh Hiểu Sư Thái đã phế bỏ võ công, lấy lại danh hiệu Thánh nữ Kim Đỉnh, thông báo với thiên hạ là đã đuổi ngươi ra khỏi Nga Mi. Ngươi có thể gia nhập vào Thúy Yên môn rồi. ")
	Talk(1,"KickOutSelf","Nào ngờ võ công năm xưa ta đích thân truyền dạy cho ngươi, nay ngươi lại muốn phế truất. Thật là thế sự trái ngang!")
end

function defection_no()
	AddNote("Ngươi bỏ ý định gia nhập Thúy Yên phái. ")
	Msg2Player("Ngươi bỏ ý định gia nhập Thúy Yên phái. ")
	SetTask(6,1*256)			-- 为企图叛师做个标记，以备将来不时之需
end

function return_sele()
	Say("Ngươi đã có thành ý, ta không nỡ chối từ!",2,"Đa tạ sư phụ /return_yes","Thôi không cần đâu/return_no")
end;

function return_yes()				-- 重返的检查
	Talk(3,"","Đa tạ sư phụ! Đệ tử phiêu bạt giang hồ cũng dành dụm được chút ngân lượng, không biết sư môn có cần không?"," Nào ngờ ngươi lại có lòng như vậy, thế thì quyên góp 50000 ngân lượng tu sửa Nga Mi sơn lộ nhé!","Dạ! Để đệ tử chuẩn bị! ")
	SetTask(1,70*256+20)
	AddNote("Góp 50 ngàn lượng bạc để tu sửa lại con đường lên núi Nga Mi, sẽ được quay về sư môn. ")
	Msg2Player("Góp 50 ngàn lượng bạc để tu sửa lại con đường lên núi Nga Mi, sẽ được quay về sư môn. ")
end;

function return_no()
	Talk(2,"","Giang hồ không đường về, luôn cần tự mình xông tới, đa tạ mỹ ý của sư phụ!","Không sao đâu, nếu muốn quay lại, Nga Mi ta lúc nào cũng rộng mở!")
end;

function return_complete()			-- 重返成功
	if (GetCash() >= 50000) then
		Talk(1,"","Được! Đây 5 vạn lượng đã nhận được. Ngươi được phong là Kim Đỉnh Thánh Nữ của bổn phái, hy vọng ngươi cố gắng giúp bổn phái phát dương quang đại.")
		Pay(50000)
		SetTask(1,80*256)
		SetFaction("emei")
		SetCamp(1)
		SetCurCamp(1)
		SetRank(64)
--		if (HaveMagic(252) == -1) then
--			AddMagic(88)
--			AddMagic(91)
--			AddMagic(282)
--			AddMagic(252)
		add_em(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Bạn học được tuyệt học trấn phái: Phật Pháp Vô Biên, Võ Công Bất Diệt Bất Tuyệtt, Phật Quang Phổ Chiếu, Thanh Âm Phạn Xướng. ")
--		end
		AddNote("Đã quay về Nga Mi phái, đứng trong hàng ngũ ")
		Msg2Player(GetName().."Được phong thành Kim Đỉnh Thánh Nữ, lại quay về Nga Mi phái. ")
	else
		Talk(2,"","Dường như ngươi không có đem nhiều tiền theo ","A. Xin lỗi, ta đi lấy tiền. ")
	end
end;

--------------- 入门任务 ----------------------
function enroll_prise()		-- 入门任务完成
	Talk(1,"","Ngã Phật từ bi, đã có lòng thành, bần ni sẽ thu nhận ngươi làm môn đồ, đừng phụ lòng kỳ vọng của ta.")
	DelItem(17)
	SetFaction("emei")    			
	SetCamp(1)
	SetCurCamp(1)
	SetRank(13)
	AddMagic(80)
	AddMagic(101)
	SetRevPos(13, 13)
	SetTask(1, 10*256)
	AddNote("Giao Bạch Ngọc Như ý cho Thanh Hiểu Sư Thái, hoàn thành nhiệm vụ nhập môn. Gia nhập Nga Mi phái, trở thành Bố Y Ni, học được Phiêu Tuyết Xuyên Vân, Trị Liệu thuật ")
	Msg2Player("Giao Bạch Ngọc Như ý cho Chưởng môn Thanh Hiểu Sư Thái, hoàn thành nhiệm vụ nhập môn. ")
	Msg2Player("Hoan nghênh bạn gia nhập Nga Mi phái, trở thành Bố Y Ni ")
	Msg2Player("Học được võ công 'Phiêu Tuyết Xuyên Vân'. ")
	Msg2Player("Học được tuyệt kỹ Nga Mi phái 'Trị Liệu Thuật' ")
end;

--------------------- 50级任务 -----------------------
function L50_get_yes()
	Talk(1,"","<color=Red>Từ Hải đại sư <color> bế quan đã lâu, bình thường không muốn gặp người ngoài, ngươi có thể đi tìm sư đệ <color=Red>Từ Vân Pháp sư<color>của ông. ")
	AddEventItem(23)
	Msg2Player("Nhận nhiệm vụ đến Tín Tướng tự: Đưa Kim Tuyến Tú Tượng Kim Cang kinh đến Tín Tướng tự ở Thành Đô. ")
	Msg2Player("Nhận được Kim Tuyến Tú Tượng Kim Cang Kinh. ")
	SetTask(1, 50*256+50)
	AddNote("Gặp Thanh Hiểu Sư Thái ở Chánh điện, nhận nhiệm vụ đến Tín Tướng tự, giao Kim Tuyến Tú Tượng Kim Cang kinh. ")
end;

function L50_get_no()
	Talk(1,"","Vậy hãy tìm ông đi!")
end;

function L50_prise()
	Talk(1,"","Chuyện này ngươi làm rất tốt, ngươi tư chất thông minh, chỉ cần tiếp tục cố gắng, tiền đồ nhất định rộng mở!")
	AddNote("Quay về Chánh điện phục mệnh Thanh Hiểu Sư Thái, hoàn thành nhiệm vụ Tín Tướng tự. Được thăng chức Tán Hoa Thiên Nữ, học được Phật Quang Phổ Chiếu, Phật Tâm Từ Hữu, Từ Hàng Phổ Độ. ")
	SetRank(18)
	SetTask(1, 60*256)
--	AddMagic(92)
	add_em(60)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Bạn đã được thăng chức Tán Hoa Thiên Nữ! Học được Phật Tâm Từ Hữu. ")
	AddNote("Nhiệm vụ hoàn thành, được phong Tán Hoa Thiên Nữ ")
end;

----------------------- 出师任务 ------------------------
function L60_get_yes()
	Talk(1,"","Nghe nói gần đây <color=Red>Thanh Hòa<color> xuất hiện ở <color=Red>Trường Giang nguyên đầu<color>, ngươi phải hết sức cẩn thận! ")
	SetTask(1, 60*256+50)
	AddNote("Gặp Thanh Hiểu Sư Thái ở Chánh điện, nhận nhiệm vụ xuất sư, giành lại Yên Ngọc Chỉ Hoàn. ")
	Msg2Player("Nhận nhiệm vụ xuất sư Nga Mi phái: Đoạt về tín vật của chưởng môn Yên Ngọc Chỉ Hoàn. ")
end;

function L60_get_no()
	Talk(1,"","Xem ra ta chỉ có thể đem trọng trách này giao cho người khác thôi!")
end;

function L60_prise()
	Talk(1, "","Chúc mừng bạn thành nghệ xuất sư! Bạn được phong là Thánh Nữ. Từ hôm nay có thể tự do hành hiệp giang hồ! Bạn có thể chọn gia nhập môn phái khác tiếp tục học nghệ, cũng có thể xây dựng bang hội mở rộng thế lực trên giang hồ. Hoặc làm một độc hành nữ hiệp cũng rất oai phong! Giang hồ kiếm hiệp, biển rộng trời cao, hy vọng bạn phát triển quyền cước, nhất triển hồng đồ!")
	Msg2Player("Chúc mừng ngươi đã học thành tài! Ngươi đã được phong là Thánh nữ Nga Mi phái! Danh vọng tăng thêm 120 điểm! ")
--	AddGlobalCountNews("峨嵋"..GetName().."艺成出师，告别同门师妹下山闯荡江湖", 1)
	Msg2SubWorld("Đệ tử Nga Mi phái "..GetName().."Thành tài xuất sư, từ biệt các sư muội đồng môn để xuống núi hành tẩu giang hồ ")
	AddRepute(120)
	SetRank(74)
	SetTask(1, 70*256)
	SetFaction("") 		   					--玩家退出峨嵋派
	SetCamp(4)
	SetCurCamp(4)
	AddNote("Về đến Chánh điện giao Yên Ngọc Chỉ Hoàn cho Thanh Hiểu Sư Thái, hoàn thành nhiệm vụ xuất sư. Được thăng làm Thánh nữ. ")
end;

function no()
end;

-------------------- 世界任务 ---------------------
function Uworld125_lose()
	DelItem(388)
	AddEventItem(389)
	SetTask(125,30)
	Msg2Player("Đưa ra Vô Tự Thiên Thư, lấy Nga My lệnh tiễn. ")
	AddNote("Lấy được lệnh tiễn, về Thành Đô tìm Tiếu Bà Bà lãnh thưởng. ")
end

function Uworld125_finish()
	if (GetTask(1) >= 70*256) and (GetTask(1) ~= 75*256) then
		Talk(4,"","Xem ra, duyên phận giữa Nga Mi với thiên thư đã tận, sứ mạng này là của các hạ mới đúng!","Tại hạ?","Phải, có lẽ chỉ có ngươi mới thấu hiểu được bí mật bên trong. Bần ni sẽ đem những chiêu thức ghi trên sách truyền thụ cho ngươi, mong ngươi có thể đạt thành, đừng uổng phí một lần luyện công khó nhọc!","Đệ tử nhất định không phụ lòng. Từ nay có gì dặn dò, đệ tử nhất nhất tuân theo!")
		if (HaveMagic(328) == -1) then		-- 必须没有技能的才给技能
			AddMagic(328,1)
		end
		if (HaveMagic(380) == -1) then		-- 必须没有技能的才给技能
			AddMagic(380,1)
		end
		if (HaveMagic(332) == -1) then		-- 必须没有技能的才给技能
			AddMagic(332)
		end
		CheckIsCanGet150SkillTask()
		Msg2Player("Ngươi đã học Tam Nga Tề Tuyết, Phong Lộ Thúy ảnh, Phổ Độ Tùng Sinh ")
		SetTask(125,255)  --学得技能的设置变量255
	else
		Talk(1,"","Quyển thiên thư này vốn không có người nào tu luyện được nên đành phải phải để trong Kinh Lâu chờ đợi hậu nhân. Ngươi bôn ba vất vả đã lâu, món quà nhỏ này xin gửi tặng ngươi!","Vậy đệ tử cũng không khách sáo!")
	   SetTask(125,245)  --获得声望的设置变量245
	end
	add_repute = ReturnRepute(30,100,4)			-- 声望奖励：最大30点，从100级起每级递减4%
	AddRepute(add_repute)
	Msg2Player("Thiên thư Nga My quay về như đã định, nhiệm vụ hoàn thành. Danh vọng tăng thêm "..add_repute.."điểm.")
	AddNote("Thiên thư Nga My quay về như đã định, nhiệm vụ hoàn thành. ")
end
