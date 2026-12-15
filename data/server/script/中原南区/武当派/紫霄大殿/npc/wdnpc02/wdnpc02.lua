--description: 武当派道一真人　武当10级任务、40级任务、出师任务、重返门派任务
--author: yuanlan	
--date: 2003/5/14
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
--Dan_Deng(2003-07-24), 加入重返门派任务
-- Update: Dan_Deng(2003-08-17)
-- Update: Dan_Deng(2003-09-21)重新设计重返门派与镇派绝学相关
-- 修改Dan_Deng的错误：QBJ
-- Update：Dan_Deng(2003-10-27)为重返师门任务加入取消任务功能，以及与新门派对应

Include("\\script\\global\\skills_table.lua")
Include("\\script\\task\\lv120skill\\head.lua")
Include("\\script\\misc\\daiyitoushi\\toushi_function.lua")	-- 带艺投师
--dinhhq: new lunar year 2011

function main()
	oldMain()
end
function oldMain()
	
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 8) then
		Describe("Tìm ta có việc gì?", 2,
			"Học kỹ năng cấp 120./lvl120skill_learn",
			"Muốn thỉnh giáo việc khác/oldentence"
			);
		return
	end;
	
	oldentence()
end;

function oldentence()
	local UTask_wd = GetTask(5)
	local nFactID = GetLastFactionNumber();

	if (UTask_wd == 70*256) and (GetFaction() == "wudang") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_wd == 70*256) and (GetTask(9) >= 5*256) and (GetTask(9) < 10*256) then		-- 以前接过入门任务的
		SetTask(9,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_wd == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(5,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_wd == 80*256 and nFactID == 8 and GetCamp() == 1 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("wudang");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_wd == 70*256 and nFactID == 8 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end

	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(8)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_wd = GetTask(5)
	if (GetTask(39) == 10) and (GetBit(GetTask(40),5) == 0) then				-- 世界任务：武林向背
		Talk(1,"","Bây giờ Minh chủ lấy danh nghĩa ' Thiên hạ đại nghĩa' để mời, Võ Đang phái không thể không đến. Hãy chuyển lời tới Độc Cô minh chủ: Võ Đang phái tuân theo sự sắp xếp của Minh chủ.")
		Uworld40 = SetBit(GetTask(40),5,1)
		SetTask(40,Uworld40)
	elseif (GetSeries() == 4) and (GetFaction() == "wudang") then
		if (UTask_wd == 60*256+20) and (HaveItem(69) == 1 and HaveItem(70) == 1 and HaveItem(71) == 1) then
			Talk(2, "L60_prise", "Có thể làm người lo cho cái lo của thiên hạ, là đã đạt được một chữ 'hiệp'. Bây giờ thời thế lọan lạc, bệnh dịch, chiến tranh, bạo quyền, nhân dân đau khổ lầm than, ngươi có thể làm thuận theo lòng dân, đem võ nghệ đã học tạo phúc cho bá tánh", "Chúc mừng bạn thành nghệ xuất sư! Bạn được phong là Huyền Võ Thần Thị, Từ hôm nay có thể tự do hành hiệp giang hồ!Có thể chọn gia nhập vào môn phái khác tiếp tục học nghệ, cũng có thể tự lập bang hội mở rộng thế lực giang hồ, hoặc làm độc khách hành oai phong lẫm liệt! Giang hồ kiếm hiệp, trời cao đất rộng, hy vọng bạn sẽ tiếp tục phát triển tiền đồ của mình")
		elseif (UTask_wd == 60*256) and (GetLevel() >= 50) then					--出师任务
			Say("Trên <color=Red>Thái Tử Nham<color> có <color=Red>3 cái Bảo rương <color>, mỗi cái Bảo rương có niêm lá bùa, nếu ngươi có thể hoàn thành nhiệm vụ ghi trên lá bùa, thì có thể mở Bảo rương lấy <color=Red>3 món bảo vật<color> mang về đây!", 2, "Tiếp nhận nhiệm vụ /L60_get_yes", "Tạm thời không xuất sư /L60_get_no")
		elseif ((UTask_wd == 40*256+60) or (UTask_wd == 40*256+80)) and (HaveItem(164) == 1) then		--40级任务完成
			Talk(3, "L40_prise", " Sư phụ! Đệ tử thay Chu sư huynh đi núi Phục Ngưu một chuyến,đem thư giao cho Nhuận Nương, đây là thư trả lời của bà ấy!", "Thì ra là vậy.....việc này ngươi không nên nói lung tung, nhớ chưa?", " Đệ tử hiểu rõ! ")
--		为计时器错误打补丁，变量值为35、未学武当剑法(151)的，也可以接10级任务（已取消）
--		elseif ((UTask_wd == 10*256) or (((UTask_wd == 35) or (UTask_wd >= 20*256)) and (HaveMagic(151) == -1))) and (GetLevel() >= 10) and (GetFaction() == "wudang") then
		elseif (UTask_wd == 10*256) and (GetLevel() >= 10) then
			Talk(1,"","Đệ tử Võ Đang phái ta đều phải học thuộc <color=Red>'Đạo Đức Kinh'<color>. Ngươi hãy đến thỉnh giáo <color=Red>Diệp Tiếp Mỹ<color> sư thúc, học thuộc'Đạo Đức Kinh'. Sau đó quay lại lại tìm ta")
			SetTask(5, 10*256+20)
			AddNote("Tại Tử Tiêu đại điện gặp Đạo Nhất Chân Nhân, nhận nhiệm vụ Đạo Đức kinh, tìm Diệp Tiếp Mĩ học Đạo Đức kinh. ")
			Msg2Player("Tại Tử Tiêu đại điện gặp Đạo Nhất Chân Nhân, nhận nhiệm vụ Đạo Đức kinh, tìm Diệp Tiếp Mĩ học Đạo Đức kinh. ")
		elseif (UTask_wd == 10*256+50) then					--10级任务
			Talk(1,"L10_Q1","Đã thuộc chưa? Vi sư muốn kiểm tra ngươi, nghe rõ chưa?")
		elseif (UTask_wd == 10*256+60)  then
			L10_Q2()
		elseif (UTask_wd == 10*256+70)  then
			L10_Q3()
		elseif (UTask_wd == 80*256) then						-- 重返后的自由出入（新加技能）
			check_skill()
		elseif (UTask_wd == 10*256+20) then
			Talk(1,"","Đệ tử Võ Đang phái ta đều phải học thuộc <color=Red>'Đạo Đức Kinh'<color>. Ngươi hãy đến thỉnh giáo <color=Red>Diệp Tiếp Mỹ<color> sư thúc, học thuộc'Đạo Đức Kinh'. Sau đó quay lại lại tìm ta")
		elseif (UTask_wd > 60*256) and (UTask_wd < 70*256) then					--尚未完成出师任务
			Talk(1,"","Ngươi phải mở 3 bảo rương trên<color=Red>Thái Tử Nham<color>phía sau<color=Red>hậu sơn<color>, lấy được<color=Red>3 bộ bảo vật<color>bên trong, mới có thể xuất sư được!")
		elseif (UTask_wd >= 50*256) and (GetFaction() == "wudang") then					--已经完成40级任务，尚未接到出师任务
			Talk(1,"","Chuyện của Nhuận Nương không được nói lung tung, nhớ chưa?")
		else					--已经完成10级任务，尚未完成40级任务（缺省对话）
			Talk(1,"","Làm người có thể kết thành huynh đệ bằng hữu, đều là do duyên số cả!")
		end
--	elseif (GetTask(9) == 5*256+10) then		-- 转门派到昆仑
--		Say("道一真人：昆仑派门风不正，况且为免疑虑，转门派的话我必须收回你所有本派武艺。你真的执意要入昆仑？",2,"不错，我意已决/defection_yes","那我还是不去了/defection_no")
	elseif (GetSeries() == 4) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_wd == 70*256) and (GetTask(9) < 5*256) then		-- 重返师门任务
		Talk(2,"return_select","Hạ sơn trong những ngày này, ngươi cảm thấy thế nào?","Phiêu bạt giang hồ nhiều ngày mới biết võ công của mình thật tệ.")
	elseif (GetCamp() == 4) and ((UTask_wd == 70*256+10) or (UTask_wd == 70*256+20)) then		-- 重返师门任务中
		Say("Chuẩn bị đủ 5 vạn lượng chưa?",2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/return_uncompleted")
	elseif (UTask_wd >= 70*256) then							--已经出师
		Talk(1,"","Tuy ngươi đã xuất sư, ta cũng có vài lời muốn gửi gắm cùng ngươi: Với người tập võ, Đạo võ vốn rất quan trọng, Đức võ cũng càng phải chuyên tâm tu dưỡng. Người học võ mà không tu luyện Đức sẽ không thể đạt được cảnh giới võ học, mong ngươi cố gắng tu dưỡng!")
	else
		Talk(1,"","Võ học có đạo, theo đường chính đạo mới có thể đạt thành. Nếu đi nhầm đường, sẽ uổng công cả đời tu luyện")
	end
end;
---------------------- 技能调整相关 ------------------------
function check_skill()
--	if (HaveMagic(267) == -1) then
--		AddMagic(267)					-- 三环套月
--		Msg2Player("你学会了“三环套月”")
--		Say("道一真人：为师这次闭关苦思数日，新创了一招“三环套月”，现在传授于你。你学完后先回去好好休息一番，以免伤到经脉。",1,"多谢师父/KickOutSelf")
--	else
		Say("Võ nghệ của ngươi đã có nhiều tiến bộ! Chắc có thể hạ sơn thí luyện một phen!",2,"Dạ! Đệ tử đi liền /goff_yes","Đệ tử tập luyện vẫn chưa đủ /no")
--	end
end

-------------------------- 重返门派相关 ---------------------
function goff_yes()
	Talk(1,"","Được! Hãy ghi nhớ tôn chỉ của bổn phái: 'Luôn làm việc thiện, giúp đỡ kẻ yếu đuối nghèo khó'")
	SetTask(5,70*256)
	AddNote("Rời khỏi Võ Đang phái, lại chu du giang hồ. ")
	Msg2Player("Rời khỏi Võ Đang phái, lại chu du giang hồ. ")
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
end

function defection_yes()			-- 转派，收回原门派武功技能
-- 刷掉技能
	n = 0
	i=153; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 怒雷指
	i=151; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 武当剑法
	i=152; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 武当拳法
	i=155; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 沧海明月
	i=156; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 纯阳心法
	i=157; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 坐忘无我
	i=158; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 剑飞惊天
	i=159; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 七星阵
	i=160; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 梯云纵
	i=161; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 两仪心法
	i=162; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 玄一无象
	i=164; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 剥及而复
	i=165; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 无我无剑
	i=166; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 太极神功
	i=267; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 三环套月
	AddMagicPoint(n)
-- 刷完技能后继续转门派流程
	SetTask(9,5*256+20)
	SetTask(5,75*256)				-- 为原门派作个标记
	SetRank(63)
	if (GetRepute() < 200) then
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống "..GetRepute().."điểm!")
		AddRepute(-1 * GetRepute())
	else
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống 200 điểm! ")
		AddRepute(-200)
	end
	AddNote("Thu hồi võ công Võ Đang, hủy bỏ chức vị Huyền võ chân nhân. Bạn có thể gia nhập Côn Lôn phái. ")
	Msg2Player("Thu hồi võ công Võ Đang, hủy bỏ chức vị Huyền võ chân nhân. Bạn có thể gia nhập Côn Lôn phái. ")
	Talk(1,"KickOutSelf","Nếu đã như thế, ta đành phải thu lại võ nghệ bổn phái mà ngươi đã học!")
end

function defection_no()
	AddNote("Bạn từ bỏ suy nghĩ quay lại Côn Lôn phái. ")
	Msg2Player("Bạn từ bỏ suy nghĩ quay lại Côn Lôn phái. ")
	SetTask(9,1*256)			-- 为企图叛师做个标记，以备将来不时之需
end

function return_select()
	Say("Có rất nhiều người nghiên cứu và phát huy võ công của bổn phái. Thế nào? Ngươi có hứng thú quay lại cùng ta nghiên cứu võ học đến cảnh giới tối cao không?",2,"Đệ tử hy vọng có thể cùng nghiên cứu võ học /return_yes","Không cần đâu/return_no")
end;

function return_yes()
	Talk(1,"","Võ Đang sơn cò nhiều du khách thưởng lãm, sơn lộ cũng vì thế mà hư hỏng nhiều! Để thử thách ngươi, ngươi có thể quyên góp 5 vạn lượng tiền tu sửa sơn lộ không? ")
	SetTask(5,70*256+20)
	AddNote("Giao 50000 lượng bạc có thể quay lại Võ Đang phái. ")
	Msg2Player("Giao 50000 lượng bạc có thể quay lại Võ Đang phái. ")
end;

function return_no()
	Talk(1,"","Xin đa tạ hảo ý của Chưởng môn. Nhưng hiện đạo suy ma thịnh, sinh linh chịu cảnh thương tâm. Đệ tử sao có thể mắt lấp tai ngơ!")
end;

function return_complete()
	if(GetCash() >= 50000) then
		Talk(1,"","Hay lắm! Ta sẽ thông báo tin ngươi đã quay lại môn phái!")
		Pay(50000)
		SetTask(5, 80*256)
		SetFaction("wudang")
--		if (HaveMagic(166) == -1) then
--			AddMagic(165)
--			AddMagic(267)
--			AddMagic(166)
		add_wd(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Bạn học được trấn phái tuyệt học Thái Cực Thần Công, Vô Ngã Vô Kiếm, Tam Hoàn Thao Nguyệt. ")
--		end
		SetCamp(1)
		SetCurCamp(1)
		SetRank(73)
		AddNote("Đã trở về Võ Đang phái,đứng trong hàng ngũ. ")
		Msg2Player(GetName().."Được phong làm Huyền Võ Chân Quân của Võ Đang phái, tiếp tục ở lại Võ Đang tập luyện. ")
	else
		Talk(2,"","Hả? Hình như không đủ lắm!","à! Xin lỗi! Để đệ tử kiểm tra lại cái đã!")
	end
end;

function return_uncompleted()
	Talk(1,"","Nào, cố lên!")
end;

------------------- 10级任务 --------------------
function L10_Q1()
	Say("Câu thứ nhất khởi biên trong chương 1 'Đạo Đức Kinh' là gì?", 3, "Đạo sinh nhất, nhất sinh nhị, nhị sinh tam, tam sinh vạn vật /no", "Nhân pháp địa, địa pháp thiên, thiên pháp đạo, đạo pháp tự nhiên /no", "Đạo khả đạo, phi thường đạo; danh khả danh, phi thường danh /L10_Q2")
end;

function L10_Q2()
	SetTask(5,10*256+60)
	Say("Câu hỏi kế tiếp: 'Đại Tượng' trong 'Đại Tượng vô hình' là chỉ cái gì?", 3, "Một loại động vật /no", "Hình trạng lớn nhất /L10_Q3", "Thái tượng /no")
end;

function L10_Q3()
	SetTask(5,10*256+70)
	Say("Giỏi! Câu hỏi cuối cùng: Phía sau của câu 'Tri Nhân Giả Trí, Tự Tri Giả Minh' là câu gì?", 3, "Đại trực nhược khúc, đại xảo nhược chuyết /no", "Thắng nhân giả hữu lực, tự thắng giả cường /L10_prise", "Họa hề, phúc chi sở kì; họa hề, họa chi sở phục /no")
end;

function no()
	Talk(1,"","Xem ra ngươi chẳng có chút khổ công gì! Học thuộc 'Đạo Đức Kinh' rồi hãy đến!")
end;

function L10_prise()
	Talk(1,"","Xem ra ngươi đã bỏ chút công phu luyện tập! Giỏi lắm!")
	SetRank(8)
	SetTask(5, 20*256)
--	AddMagic(152)
--	AddMagic(151)
	add_wd(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	AddNote("Về Tử Tiêu đại điện, trả lời chính xác 3 câu hỏi của chưởng môn, hoàn thành nhiệm vụ Đạo Đức kinh. Trở thành Nhàn Tản đạo nhân. ")
	Msg2Player("Chúc mừng Bạn! Đã trở thành Nhàn Tản Đạo Nhân! Học được Võ Đang Quyền Pháp, Võ Đang Kiếm Pháp. ")
end

----------------------- 40级任务 -----------------------
function L40_prise()
	DelItem(164)
	SetRank(11)
	SetTask(5, 50*256)
--	AddMagic(160)
	add_wd(50)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng Bạn! Trở thành Nhập Quan Đạo Nhân! Học được võ công Thê Vân Tung của Võ Đang phái. ")
	AddNote("Đến Tử Tiêu đại điện, giao thư của Nhuận Nương cho Đạo Nhất Chân Nhân, hoàn thành nhiệm vụ. Trở thành Nhập Quan đạo nhân. ")
end;

------------------------- 出师任务 -------------------------
function L60_get_yes()
Say("Ngươi phải mở 3 bảo rương trên<color=Red>Thái Tử Nham<color>phía sau<color=Red>hậu sơn<color>, lấy được<color=Red>3 bộ bảo vật<color>bên trong, mới có thể xuất sư được!", 0);
SetTask(5, 60*256+20)	
AddNote("Gặp Đạo Nhất Chân Nhân tại Tử Tiêu đại điện, nhận nhiệm vụ xuất sư, ra vách Thái Tử Nham sau núi lấu 3 vật quý trong 3 Bảo rương. ")
Msg2Player("Gặp Đạo Nhất Chân Nhân tại Tử Tiêu đại điện, nhận nhiệm vụ xuất sư, ra vách Thái Tử Nham sau núi lấu 3 vật quý trong 3 Bảo rương. ")
end;

function L60_get_no()
	Talk(1,"","Cũng tốt! Vậy ngươi hãy ở lại Võ Đang học nghệ thêm một thời gian!")
end;

function L60_prise()
	DelItem(69)
	DelItem(70)
	DelItem(71)
--	AddGlobalCountNews(GetName().."艺成出师，告别各位师弟师妹出山闯荡江湖！", 1)
	Msg2SubWorld("Đệ tử Võ Đang phái "..GetName().."Xuất sư thành công, cáo biệt các sư đệ sư muội xuất sơn hành hiệp trượng nghĩa! ")
	SetRank(63)
	SetTask(5, 70*256)
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
	AddNote("Về Tử Tiêu đại điện, lấy 3 bản chân kinh giao cho chưởng môn Đạo Nhất Chân Nhân, hoàn thành nhiệm vụ xất sư. Trở thành người giúp việc, thuận lợi xuất sư. ")
	Msg2Player("Chúc mừng bạn xuất sư! Được phong làm Huyền Vũ Thần Thị! Danh vọng của bạn tăng thêm 120 điểm! ")
	AddRepute(120)
end;

function no()
end
