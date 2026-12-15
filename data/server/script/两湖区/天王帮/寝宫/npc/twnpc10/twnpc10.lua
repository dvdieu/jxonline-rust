--description: 天王帮寝宫 杨瑛　天王出师任务、重返门派任务
--author: yuanlan	
--date: 2003/4/28
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
--Dan_Deng(2003-07-24), 加入重返门派任务
-- Update: Dan_Deng(2003-08-16)
-- Update: Dan_Deng(2003-09-21)重新设计重返门派与镇派绝学相关
-- Update：Dan_Deng(2003-10-27)为重返师门任务加入取消任务功能，以及与新门派对应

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
	G_TASK:OnMessage("Thiên Vương", tbDailog, "DialogWithNpc")
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 1) then
		tbDailog:AddOptEntry("Học kỹ năng cấp 120.", lvl120skill_learn)
	end
	tbDailog:AddOptEntry("Muốn thỉnh giáo việc khác", oldentence)
	tbDailog:Show() 
	
end

function oldentence()
--	if (check_skill() == 0) then
--		return
--	end

	UTask_tw = GetTask(3);
	local nFactID = GetLastFactionNumber();

	if (UTask_tw == 70*256) and (GetFaction() == "tianwang") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_tw == 70*256) and (GetTask(7) >= 5*256) and (GetTask(7) < 10*256) then		-- 以前接过入门任务的
		SetTask(7,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_tw == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(3,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_tw == 80*256 and nFactID == 1 and GetCamp() == 3 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("tianwang");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_tw == 70*256 and nFactID == 1 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end
	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(1)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_tw = GetTask(3);
	if (GetTask(39) == 10) and (GetBit(GetTask(40),3) == 0) then				-- 世界任务：武林向背
		Talk(1,"","Triều đình nhà Tống ngu xuẩn, không đội trời chung với Dương gia ta. Năm xưa Sở Vương cùng cha ta thề quyết diệt Tống. Dương Anh tuy bất tài, nhưng cũng quyết thực hiện chí lớn!")
		Uworld40 = SetBit(GetTask(40),3,1)
		SetTask(40,Uworld40)
	elseif (GetSeries() == 0) and (GetFaction() == "tianwang") then
		if (UTask_tw == 60*256+40) and (HaveItem(96) == 1) then					--拿到天王遗书
			Talk(3, "L60_prise", "Thuộc hạ không dám khinh sứ mệnh, đã lấy được 'Thiên Vương Di Thư', xin Bang chủ xem qua! ", "Tốt quá! Lấy được 'Thiên Vương Di Thư' không những bảo toàn được bổn bang mà còn có thể ngăn chặn được tai ương trên chốn võ lâm! Ngươilàm rất tốt! Từ hôm nay trở đi, ngươicó thể tự do hành tẩu giang hồ!", "Chúc mừng bạn thành nghệ xuất sư! Bạn được phong là Kình Thiên Nguyên Soái, từ nay về sau có thể tự do hành tẩu giang hồ! Hy vọng bạn sẽ phát huy năng lực, phát triển tiền đồ!")
		elseif (UTask_tw == 60*256) and (GetLevel() >= 50) then
			Talk(3, "L60_get", "Nhớ năm xưa, Sở Vương khởi binh tại Động Đình Hồ, Nam kháng Triệu Tống, Bắc chống Kim binh. Sau khi Sở Vương băng hà, nghĩa quân còn lại tiến cử cha ta Đại Thánh Thiên Vương làm lãnh đạo. Nghĩa quân phát triển mạnh mẽ, triều đình hoảng sợ cử quân đến tìm diệt. Trong trận huyết chiến cha ta không may bị bọn phản bội bán đứng, đã hy sinh tại Thanh Loa Đảo", "Sau khi cha ta qua đời, ta lấy được áo bào, kiếm báu và một bộ binh thư giấu tại <color=Red>Thanh Loa Đảo<color>. Tên cuốn binh thư đó là <color=Red>'Thiên Vương Di Thư'<color>, bên trong không chỉ ghi lại phương pháp bố trận của cha ta, mà còn ghi chú chi tiết địa thế chiến lược của Động Đình Hồ, vì thế đây được xem như là bí kíp của bổn bang. ", "Thế nhưng gần đây không biết bị ai đó cung cấp thông tin ra ngoài, cuốn sách này bị quân Kim dò ra, chúng đã cử bọn sát thủ đến lấy cắp cuốn sách này. ")
		elseif (UTask_tw == 80*256) or (UTask_tw == 80) then						-- 重返后的自由出入
			Say("Thế nào! Muốn hành tẩu giang hồ một phen à?",2,"Vâng, xin Bang chủ ân chuẩn. /goff_yes","Không, ta tự thấy công phutập luyện vẫn chưa đủ. /no")
		elseif (UTask_tw > 60*256) and (UTask_tw < 70*256) then		--已经接到出师任务，尚未完成
			Talk(1,"","<color=Red>'Thiên Vương Di thư'<color> được giấu trong một <color=Red>Bảo rương <color>, Bảo rương được giấu ở <color=Red>phía bắc Thanh Loa đảo<color>, trước tiên cần phải tìm được <color=Red>Chìa khóa để mở Bảo rương<color>.")
		else
			Talk(1,"","Kim quốc có ý muốn ngông cuồng lật đổ võ lâm Trung Nguyên ta, nếu như huynh đệ chúng ta không đồng tâm, làm sao có thể chống được quân thù?")
		end
--	elseif (GetTask(7) == 5*256+10) then		-- 转派至少林派
--		Say("杨瑛：叛帮者要废去本帮全部武功，你真的要背弃本门投入少林派？",2,"不错，我意已决/defection_yes","不，我还是不改投少林了/defection_no")
	elseif (GetSeries() == 0) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_tw == 70*256) and (GetTask(7) < 5*256) then		-- 重返师门任务
		Talk(1,"return_select","Tốt lắm! Hành tẩu giang hồ nhớ giúp đỡ những người khốn khó!")
	elseif (GetCamp() == 4) and ((UTask_tw == 70*256+10) or (UTask_tw == 70*256+20)) then
		Say("Ngươi đã chuẩn bị đủ 5 vạn lượng chưa?",2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/no")
	elseif (UTask_tw >= 70*256) and (GetFaction() ~= "tianwang") then		--已经出师
		Talk(1,"","Sau khi rời khỏi Thiên Vương Bang, mọi người vẫn như anh em ruột thịt!")
	else
		Talk(1,"","Thiên Vương Bang đứng giữa mối thù Tống Kim vẫn đứng vững, thậm chí vẫn phát triển mạnh mẽ, đều do huynh đệ trong Bang đoàn kết một lòng")
	end
end

---------------------- 技能调整相关 ------------------------
function check_skill()
	x = 0
	skillID = 38					-- 盘古九式
	i = HaveMagic(skillID)
	if (i >= 0) then
		x = x + 1
		DelMagic(skillID)
		AddMagicPoint(i)
	end
	if (x > 0) then		-- 若有技能发生变化，则踢下线，否则返回继续流程
		Say("Vi sư lần này bế quan suy nghĩ mấy ngày, sáng chế ra được chiêu thức mới, bây giờ truyền lại cho ngươi. Học xong nhớ phải tịnh dưỡng một thời gian để khỏi làm tổn thương kinh mạch.",1,"Đa tạ sư phụ /KickOutSelf")
		return 0
	else
		return 1
	end
end

---------------------- 重返任务 ----------------------
function goff_yes()
	Talk(1,"","Tốt lắm! Hành tẩu giang hồ nhớ giúp đỡ những người khốn khó!")
	SetTask(3,70*256)
	AddNote("Rời khỏi Thiên Vương bang, tiếp tục hành tẩu giang hồ. ")
	Msg2Player("Ban đã rời khỏi Thiên Vương bang, tiếp tục hành tẩu giang hồ. ")
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
end

function defection_yes()
-- 刷掉技能
	n = 0
	i=29; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 斩龙诀
	i=23; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 天王枪法
	i=24; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 天王刀法
	i=26; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 天王锤法
	i=30; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 回风落雁
	i=31; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 行云诀
	i=32; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 无心斩
	i=33; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 静心诀
	i=34; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 惊雷斩
	i=35; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 阳关三叠
	i=36; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 天王战意
	i=37; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 泼风斩
	i=38; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 盘古九式（已取消技能）
	i=40; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 断魂剌
	i=41; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 血战八方
	i=42; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 金钟罩
	AddMagicPoint(n)
-- 刷完技能后继续转门派流程
	SetTask(7,5*256+20)
	SetTask(3,75*256)				-- 为原门派作个标记
	SetRank(79)						-- 头衔降为镇帮元帅
	if (GetRepute() < 200) then
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống "..GetRepute().."điểm!")
		AddRepute(-1 * GetRepute())
	else
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống 200 điểm! ")
		AddRepute(-200)
	end
	AddNote("Dương Anh phế bỏ võ công Thiên Vương bang của bạn, đoạt lại chức Kình Thiên Nguyên Soái dồng thời công bố cho thiên hạ bạn đã ra khỏi Thiên Vương Bang. Bây giờ ngươi có thể gia nhập Thiếu Lâm phái. ")
	Msg2Player("Dương Anh phế bỏ võ công Thiên Vương bang của bạn, đoạt lại chức Kình Thiên Nguyên Soái dồng thời công bố cho thiên hạ bạn đã ra khỏi Thiên Vương Bang. Bây giờ ngươi có thể gia nhập Thiếu Lâm phái. ")
	Talk(1,"KickOutSelf","Thật đáng tiếc! Ta phải thu hồi lại võ công đã dạy ngươi! Hủy bỏ danh xưng Kình Thiên Nguyên Soái của ngươi")
end

function defection_no()
	SetTask(7,1*256)				-- 为企图叛师作个标记，以备将来不时之需
	AddNote("Bạn từ bỏ ý định gia nhập Thiếu Lâm phái. ")
	Msg2Player("Bạn từ bỏ ý định gia nhập Thiếu Lâm phái. ")
end

function return_select()
	Say("Đúng vậy! Sức một con người chỉ có hạn, phải đoàn kết cùng mọi người thì mới nên chuyện. Bổn bang vẫn còn tuyệt kỹ trấn phái 'Kim Chung Tráo', chỉ truyền cho những đệ tử trung thành. Thế nào,có muốn quay lại bổn bang không?",2,"Vâng, ta muốn trở lại Thiên Vương bang /return_yes","Không, ta chỉ buột miệng nói vậy thôi. /return_no")
end;

function return_yes()
	Talk(2,"","Rất tốt! Trước mắt quân ta đang giao chiến với quân Tống, quân phí không đủ, ngươi nộp 50000 lượng thì có thể trở lại bổn bang học Kim Chung Tráo","Vâng! Xin để đệ tử chuẩn bị một chút. ")
	SetTask(3,70*256+20)
	AddNote("Hổ trợ 50000 lượng quân phí cho Thiên Vương bang có thể quay lại môn phái. ")
	Msg2Player("Hổ trợ 50000 lượng quân phí cho Thiên Vương bang có thể quay lại môn phái. ")
end;

function return_no()
	Talk(1,"","Ta chỉ là nhân tiện ghé thăm đồng môn thôi!")
end;

function return_complete()
	if(GetCash() >= 50000) then								-- 有50000两
		Talk(1,"","Rất tốt! Hoan nghênh ngươi trở lại Thiên Vương Bang, ta phong ngươi là Kình Thiên Nguyên Soái. ")
		Pay(50000)
		SetTask(3, 80*256)
		SetFaction("tianwang")
		SetCamp(3)
		SetCurCamp(3)
		SetRank(69)
--		if (HaveMagic(36) == -1) then
--			AddMagic(32)
--			AddMagic(41)
--			AddMagic(324)
--			AddMagic(36)
		add_tw(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Bạn học được tuyệt kỹ trấn phái của Thiên Vương bang: Thiên Vương Chiến ý, Võ Công Vô Tâm Trảm, Huyết Chiến Bát phương, Thừa Long Quyết. ")
--		end
		AddNote("Đã quay trở lại Thiên Vương bang. ")
		Msg2Faction(GetName().." đã trở lại Thiên Vương bang, được phong là Kình Thiên Nguyên Soái")
	else
		Talk(2,"","Hả?Hình như vẫn chưa đủ?","Xin lỗi! Để ta kiểm tra lại.")
	end
end;

---------------------- 出师任务 ----------------------
function L60_get()
	Say("<color=Red>'Thiên Vương Di thư'<color> tuyệt đối không thể để rơi vào tay người Kim. Ngươi hãy lập tức đến <color=Red>Thanh Loa đảo<color>, lấy <color=Red>'Thiên Vương Di thư'<color> về đây! Có làm được không?", 2, "Thuộc hạ tận lực thi hành /L60_get_yes", "E rằng khó có thể nhận nhiệm vụ /no")
end;

function L60_get_yes()
	Talk(1,"","<color=Red>'Thiên Vương Di thư'<color> được giấu trong một <color=Red>Bảo rương <color>, Bảo rương được giấu ở <color=Red>phía bắc Thanh Loa đảo<color>, trước tiên cần phải tìm được <color=Red>Chìa khóa để mở Bảo rương<color>. Ngươi hãy lập tức đi thuyền đến <color=Red>Thanh Loa đảo<color>. Nhớ pahỉ hết sức cẩn thận!")
	SetTask(3, 60*256+20)
	AddNote("Tại Tẩm cung Thiên Vương bang (223, 196) gặp Dương Anh, tiếp nhận nhiệm vụ đi Thanh Loa đảo thu hồi Thiên Vương Di Thư. ")
	Msg2Player("Tại Tẩm cung Thiên Vương bang (223, 196) gặp Dương Anh, tiếp nhận nhiệm vụ đi Thanh Loa đảo thu hồi Thiên Vương Di Thư. ")
end;

function L60_prise()
DelItem(96)
Msg2Player("Chúc mừng bạn đã xuất sư thành công, bạn được phong là Trấn Bang Nguyên Soái! Danh vọng tăng thêm 120 điểm! ")
--AddGlobalCountNews(GetName().."艺成出师，告别同门师弟开始闯荡江湖。", 1)
Msg2SubWorld("Thiên Vương"..GetName().."Xuất sư thành công, cáo biệt Dương bang chủ và các đồng môn huynh đệ, tiếp tục hành tẩu giang hồ. ")
AddRepute(120)
SetRank(79)
SetTask(3, 70*256)
SetFaction("")
SetCamp(4)			   				--玩家退出天王帮
SetCurCamp(4)
AddNote("Quay lại Tẩm cung Thiên Vương Bang, đưa Thiên Vương Di Thư cho Bang chủ Dương Anh, hoàn thành nhiệm vụ xuất sư. Thăng chức Kình Thiên Nguyên Soái.. ")
end;

function no()
end
