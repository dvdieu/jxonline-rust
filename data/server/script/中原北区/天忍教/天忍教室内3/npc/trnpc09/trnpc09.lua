--description: 天忍教教主完颜宏烈　天忍教出师任务、重返门派任务
--author: yuanlan	
--date: 2003/5/19
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
--Dan_Deng(2003-07-24), 加入重返门派任务
-- Update: Dan_Deng(2003-08-14)
-- Update: Dan_Deng(2003-09-21)重新设计重返门派与镇派绝学相关
-- Update：Dan_Deng(2003-10-27)为重返师门任务加入取消任务功能，以及与新门派对应

Include("\\script\\global\\skills_table.lua")
Include("\\script\\task\\lv120skill\\head.lua")
Include("\\script\\misc\\daiyitoushi\\toushi_function.lua")	-- 带艺投师
--dinhhq: new lunar year 2011

function main()
	oldMain()
end
function oldMain()
	
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 7) then
		Describe("Tìm ta có việc gì?", 2,
			"Học kỹ năng cấp 120./lvl120skill_learn",
			"Muốn thỉnh giáo việc khác/oldentence"
			);
		return
	end;
	
	oldentence()
end;

function oldentence()
	local UTask_tr = GetTask(4);
	local nFactID = GetLastFactionNumber();

	if (UTask_tr == 70*256) and (GetFaction() == "tianren") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_tr == 70*256) and (GetTask(8) >= 5*256) and (GetTask(8) < 10*256) then		-- 以前接过入门任务的
		SetTask(8,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_tr == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(4,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_tr == 80*256 and nFactID == 7 and GetCamp() == 2 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("tianren");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_tr == 70*256 and nFactID == 7 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end

	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(7)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_tr = GetTask(4);
	if (GetTask(39) == 10) and (GetBit(GetTask(40),4) == 0) then				-- 世界任务：武林向背
		Talk(1,"","Độc Cô Kiếm bị mất trí à? Bổn giáo vốn là Đại Kim quốc giáo, Độc Cô Kiếm phái ngươi đến hỏi lão phu chuyện này. Được! Ngươi nói lại với Độc Cô Kiếm rằng: Các người chỉ là lũ quân ô hợp, dám chống với đại quân hùng mạnh của Đại Kim, hãy lo chuyện hậu sự trước rồi hãy nói! Ha ha ha!")
		Uworld40 = SetBit(GetTask(40),4,1)
		SetTask(40,Uworld40)
	elseif (GetSeries() == 3) and (GetFaction() == "tianren") then
		if (UTask_tr == 60*256) and (GetLevel() >= 50) then		-- 出师任务启动
			Say("Thánh thư của bổn giáo là cuốn sách ghi rõ về quốc giáo của Đại Kim-- <color=Red>cuốn sách da dê<color> của Tát Mãn Giáo Kinh Văn, cuốn sách này được Giáo chủ cất giấu tại <color=Red>Thánh Động<color>, nghe nói ai vào Thánh Động sẽ không có đường về. Ngươi vốn là Hộ Giáo Pháp Vương của bổn giáo, có dám vào Thánh Động lấy cuốn sách đó không?", 2, "Thuộc hạ tận lực thi hành /L60_get_yes", "Thuộc hạ e rằng không đảm nhiệm nổi/L60_get_no")
		elseif (UTask_tr == 60*256+20) and (HaveItem(127) == 1 and HaveItem(128) == 1 and HaveItem(129) == 1 and HaveItem(130) == 1 and HaveItem(131) == 1) then 
			DelItem(127)
			DelItem(128)
			DelItem(129)
			DelItem(130)
			DelItem(131)
			SetTask(28,0)		-- 将子变量复位，圣洞中再继续使用
			SetTask(4,60*256+50)		-- 拿齐五把断剑后先找完颜洪烈才能进圣洞，简化程序处理。
			AddNote("Sau khi tìm đủ năm Thanh đoản kiếm, quay lại Thiên Nhẫn Giáo, được phép vào Thánh Động. ")
			Msg2Player("Bạn đã được phép vào Thánh Động ")
			Talk(1,"","Rất tốt! bây giờ ngươi có thể vào Thánh Động lấy cuốn sách da dê mang về đây.")
		elseif (UTask_tr == 60*256+70) and (HaveItem(132) == 1) then		-- 出师任务完成
			Talk(2, "L60_prise", "Đây quả nhiên là Thánh thư của bổn giáo! Tốt! Tốt! Lão phu đã không nhìn lầm người, với trình độ võ công cũng như lòng cam đảm của ngươi hiện giờ, có ngày sẽ làm nên những chuyện kinh thiên động địa! Hy vọng sau khi ngươi xuất sư, sẽ không trở thành kẻ thù của lão phu! Ha ha ha!", "Chúc mừng bạn có thể xuất sư! Bạn được phong là Tát Mãn Pháp Sư của Thiên Nhẫn giáo, từ nay về sau có thể tự do hành tẩu giang hồ! Hy vọng bạn sẽ phát huy năng lực, phát triển tiền đồ!")
		elseif (UTask_tr == 80*256) then						-- 重返后的自由出入
			check_skill()
		elseif (UTask_tr > 60*256) and (UTask_tr < 60*256+50) then					--已经接到出师任务，尚未拿到五把断剑
			Talk(1,"","Trước khi vào <color=Red>Thánh Động<color> lấy <color=Red>cuốn sách da dê<color>, ngươi phải đến <color=Red>Biện Kinh<color> tìm <color=Red>năm thanh đoản kiếm<color> đang lưu lạc.")
		elseif (UTask_tr >= 60*256+50) and (UTask_tr <= 60*256+70) then					--已经接到出师任务，尚未拿到羊皮书
			Talk(1,"","<color=Red>cuốn sách da dê<color> ở phía sau trong <color=Red>Thánh Động<color>.")
		else
			Talk(1,"","Xưa nay, quyền cao chức trọng luôn hấp dẫn mọi người, năm xưa Thánh Thượng tuy rất ân sủng ta, nhưng vẫn có lòng đố kỵ, nếu không sao lại phái Thất công chúa đến bổn giáo làm một Đường chủ nhỏ nhoi này? Ôi! Lão phu không hề hổ thẹn lương tâm, nhưng cũng không quản nổi những lời phỉ báng dèm pha!")
		end
--	elseif (GetTask(8) == 5*256+10) then		-- 转门派到丐帮
--		Say("完颜洪烈：丐帮与本帮誓不两立，你竟想背弃本教改投丐帮？小心我废了你的功夫！",2,"对不起，但吾意已决/defection_yes","我还是不去了/defection_no")
	elseif (GetSeries() == 3) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_tr == 70*256) and (GetTask(8) < 5*256) then		-- 重返师门任务
		Talk(1,"return_sele","Thưa Giáo chủ, những người xuất sư rồi có thể quay trở lại môn phái tiếp tục phụng sự không?")
	elseif (GetCamp() == 4) and ((UTask_tr == 70*256+10) or (UTask_tr == 70*256+20)) then		-- 重返师门任务中
		Say("Đã chuẩn bị đủ 5 vạn lượng chưa?",2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/return_uncompleted")
	elseif (UTask_tr >= 70*256) then							--已经出师
		Talk(1,"","Thật là hậu sinh khả úy! Với trình độ võ công cũng như lòng cam đảm của ngươi, sẽ có ngày làm nên những chuyện kinh thiên động địa! Hy vọng sau khi ngươi xuất sư, sẽ không trở thành kẻ thù của lão phu!")
	else
		Talk(1,"","Chỉ cần những ai có tài, thật lòng muốn gia nhập bổn giáo, bổn giáo sẵn sàng hoan nghênh.")
	end
end;
---------------------- 技能调整相关 ------------------------
function check_skill()
--	if (HaveMagic(150) == -1) then
--		AddMagic(142)
--		AddMagic(148)
--		AddMagic(150)
--		AddNote("你学会了镇派绝学天魔解体、武功偷天换日、魔焰七杀。")
--		Msg2Player("你学会了镇派绝学天魔解体、武功偷天换日、魔焰七杀。")
--		Say("完颜宏烈：为师这次闭关苦思数日，改进了本门武功，现在传授于你。你学完后先回去好好休息一番，以免伤到经脉。",1,"多谢师父/KickOutSelf")
--	else
		Say("Ngươi có muốn đi Nam triều thăm dò tình hình?",2,"Được, thuộc hạ cũng đang muốn thâm nhập giang hồ một phen. /goff_yes","Thuộc hạ tự thấy luyện tập chưa đủ /no")
--	end
end

----------------------- 重返门派相关 --------------------
function goff_yes()
	Talk(1,"","Tốt! Nhớ đừng sa vào những cám dỗ của Nam triều. ")
	SetTask(4,70*256)
	AddNote("Rời khỏi Thiên Nhẫn Giáo, tiếp tục hành tẩu giang hồ. ")
	Msg2Player("Ban rời khỏi Thiên Nhẫn Giáo, tiếp tục hành tẩu giang hồ. ")
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
end

function defection_yes()			-- 转派，收回原门派武功技能
-- 刷掉技能
	n = 0
	i=135; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 残阳如血
	i=131; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 天忍刀法
	i=132; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 天忍矛法
	i=134; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 天忍锤法
	i=136; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 火莲焚华
	i=137; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 幻影飞狐
	i=138; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 推山填海
	i=139; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 浑水摸鱼
	i=140; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 飞鸿无迹
	i=141; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 烈水睛天
	i=142; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 偷天换日
	i=143; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 厉魔夺魂
	i=145; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 弹指烈焰
	i=146; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 五行阵
	i=147; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 玄冥吸星
	i=148; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 七杀神拳
	i=149; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 蚀骨血刃
	i=150; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 天魔解体
	i=254; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 三味真火
	AddMagicPoint(n)
-- 刷完技能后继续转门派流程
	SetTask(8,5*256+20)
	SetTask(4,75*256)				-- 为原门派作个标记
	SetRank(71)
	if (GetRepute() < 200) then
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống "..GetRepute().."điểm!")
		AddRepute(-1 * GetRepute())
	else
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống 200 điểm! ")
		AddRepute(-200)
	end
	AddNote("Sau khi bỏ đi các kỹ năng và danh hiệu trưởng lão của Thiên Nhẫn Giáo, Bây giờ bạn có thể gia nhập Cái Bang. ")
	Msg2Player("Sau khi bỏ đi các kỹ năng và danh hiệu trưởng lão của Thiên Nhẫn Giáo, Bây giờ bạn có thể gia nhập Cái Bang. ")
	Talk(1,"KickOutSelf","Đã thế, hãy phế bỏ võ công, ngươi thích thế nào sẽ như thế đó. ")
end

function defection_no()
	AddNote("Bạn từ bỏ ý định gia nhập Cái Bang. ")
	Msg2Player("Bạn từ bỏ ý định gia nhập Cái Bang. ")
	SetTask(8,1*256)			-- 为企图叛师做个标记，以备将来不时之需
end

function return_sele()
	Say("Ngươi nói muốn quay lại bổn giáo ư?",2,"Tuân lệnh!/return_yes","Không. /return_no")
end;

function return_yes()
	Talk(2,"","Để nhớ đến quá trình phát triển từ gian khổ của bổn giáo, bổn giáo quy định những đệ tử ngao du giang hồ như ngươi muốn quay trở lại phải giao nộp 50000 lượng. ","Vâng, đệ tử đã đem 5 vạn lượng đến.")
	SetTask(4,70*256+20)
	AddNote("Giao nộp 5 vạn lượng để quay lại Thiên Nhẫn Giáo. ")
	Msg2Player("Giao nộp 5 vạn lượng để quay lại Thiên Nhẫn Giáo. ")
end;

function return_no()
	Talk(1,"","Sau này sẽ quay về phục vụ bổn giáo, còn bây giờ vẫn còn chuyện tại hạ chưa làm xong. ")
end;

function return_complete()
	if(GetCash() >= 50000) then
		Talk(1,"","Rất tốt! Ngươi đã trở thành Ký danh đệ tử của bổn giáo. Ta sẽ đề cử ngươi với Thánh Giáo Trưởng Lão của bổn giáo, đừng làm ta thất vọng.")
		Pay(50000)
		SetFaction("tianren")	
		SetCamp(2)
		SetCurCamp(2)
		SetRank(81)
		SetTask(4, 80*256)
--		if (HaveMagic(150) == -1) then
--			AddMagic(142)
--			AddMagic(148)
--			AddMagic(150)
		add_tr(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Bạn đã học được trấn phái tuyệt học: Thiên Ma Giải Thể, Du Thiên Hoán Nhật, Ma Diệm Thất Sát. ")
--		end
		AddNote("Quay trở lại Thiên Nhẫn Giáo, lại đứng vào hàng ngũ. ")
		Msg2Player(GetName().."Quay trở lại Thiên Nhẫn Giáo, được phong làm Thánh Giáo trưởng lão. ")
	else
		Talk(2,"","Sao? Ngươi chỉ đem bao nhiêu ngân lượng thôi sao?","Xin lỗi! Để ta kiểm tra lại.")
	end
end;

function return_uncompleted()
	Talk(1,"","ừ, nhanh lên!")
end;

----------------------- 出师任务 ------------------------
function L60_get_yes()
	Talk(1,"","Lão phu quả không nhìn lầm người, ngươi quả có lòng can đảm! Nhưng trước khi vào Thánh động, phải tìm được <color=Red>5 thanh đoản kiếm<color> lưu lạc ở <color=Red>Biện Kinh<color> cho ta.")
	SetTask(4, 60*256+20)
	AddNote("Gặp Giáo chủ Hoàn Nhan Hùng Liệt, tiếp nhận nhiệm vụ xuất sư. Trước tiên phải đi Biện Kinh tìm 5 thanh đoản kiếm. ")
	Msg2Player("Gặp Giáo chủ Hoàn Nhan Hùng Liệt, tiếp nhận nhiệm vụ xuất sư. Trước tiên phải đi Biện Kinh tìm 5 thanh đoản kiếm. ")
end;

function L60_get_no()
	Talk(1,""," Lẽ nào ngươi không chú trọng hư danh sao?")
end;

function L60_prise()
	DelItem(132)
--	AddGlobalCountNews(GetName().."艺成出师，告别各位教友南下江湖。", 1)
	Msg2SubWorld("Tín đồ Thiên Nhẫn Giáo "..GetName().."Xuất sư thành công, cáo biệt chư vị giáo hữu trở về phương Nam. ")
	SetRank(71)
	SetTask(28,0)		-- 将子变量复位
	SetTask(4, 70*256)
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
	AddNote("Quay lại Thiên Nhẫn Đại đình, đưa quyển sách da dê cho Hoàn Nhan Hùng Liệt, hoàn thành nhiệm vụ xuất sư. Thăng cấp Tát Mãn Pháp Sư. ")
	Msg2Player("Chúc mừng Bạn! Xuất sư thành công! Được phong là Tát Mãn Pháp Sư! Danh vọng tăng thêm 120 điểm! ")
	AddRepute(120)
end;

function no()
end
