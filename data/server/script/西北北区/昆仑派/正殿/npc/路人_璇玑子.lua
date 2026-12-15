-- 昆仑 掌门 璇玑子 入门任务、出师任务、重返门派任务
-- by：Dan_Deng(2003-07-30)
-- Update：Dan_Deng(2003-10-27)重写重返师门任务，并重新整理脚本

Include("\\script\\global\\skills_table.lua")
Include("\\script\\global\\repute_head.lua")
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
	G_TASK:OnMessage("Côn Lôn", tbDailog, "DialogWithNpc")
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 9) then
		tbDailog:AddOptEntry("Học kỹ năng cấp 120.", lvl120skill_learn)
	end
	tbDailog:AddOptEntry("Muốn thỉnh giáo việc khác", oldentence)
	tbDailog:Show() 
end

function oldentence()
	local UTask_kl = GetTask(9);
	local nFactID = GetLastFactionNumber();

	if (UTask_kl == 70*256) and (GetFaction() == "kunlun") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_kl == 70*256) and (GetTask(5) >= 5*256) and (GetTask(5) < 10*256) then		-- 以前接过入门任务的
		SetTask(5,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_kl == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(9,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (GetTask(5) == 70*256) and (GetTask(9) == 70*256) then			-- 转门派错误修正
		SetTask(5,75*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_kl == 80*256 and nFactID == 9 and GetCamp() == 3 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("kunlun");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_kl == 70*256 and nFactID == 9 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end

	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(9)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_kl = GetTask(9);
	local Uworld31 = GetByte(GetTask(31),2)
	if (GetTask(39) == 10) and (GetBit(GetTask(40),9) == 0) then				-- 世界任务：武林向背
		Talk(1,"","Thân là thần dân đại Tống, chống giặc ngoại xâm tất nhiên nghĩa bất khả từ, nhưng nhạc phụ của Độc Cô Kiếm Trương Phong từng phục vụ cho người Kim. Để hắn thủ lĩnh, chỉ e khó lòng mà phục tùng")
		Uworld40 = SetBit(GetTask(40),9,1)
		SetTask(40,Uworld40)
	elseif (GetSeries() == 4) and (GetFaction() == "kunlun") then
		if ((UTask_kl == 60*256+20) and (HaveItem(16) == 1)) then	-- 出师任务完成
			Talk(2,"L60_prise","Chưởng môn! Đệ tử kinh trải trăm gian ngàn khổ, cuối cùng đã tìm được Ngũ Sắc thạch tại Hoàng Hà nguyên đầu!","Chỉ hy vọng viên Ngũ Sắc thạch này có thể mang lại hồng phúc cho bổn môn. Ngươicó thể hoàn thành nhiệm vụ to lớn khó khăn này, ta cũng cảm thấy rất yên vui! Từ đây ngươi có thể thuận lợi xuất sư rồi!")
		elseif ((UTask_kl == 60*256) and (GetLevel() >=50)) then		-- 出师任务
			Say("Truyền thuyết kể: năm xưa Nữ Oa luyện Ngũ Sắc thạch vá trời, vá xong trời, lấy những viên đá dư ra rải xuống trần gian, trong đó có 1 viên rơi ngay Hoàng Hà nguyên đầu. Ngũ Sắc thạch tượng trưng quang minh và hạnh phúc, ai có được Ngũ Sắc thạch, người đó sẽ gặp may tránh nạn. Nếu ngươicó thể giúp bổn ban tìm được Ngũ Sắc thạch, ngươicó thể thuận lợi xuất sư.",2,"Vậy đệ tử sẽ đi tìm /L60_get_yes","Chuyện đó như mò kim đáy biển, hay là thôi vậy. /L60_get_no")
		elseif (UTask_kl == 80*256) then						-- 重返后的自由出入
			check_skill()
			Say("Có vẻ như võ nghệ của ngươi cũng không kém, có thích xuống núi thực tiễn một phen?",2,"Đệ tử cũng đang có ý đó /goff_yes","Đệ tử muốn tập luyện thêm 1 thời gian nữa. /no")
		else
			Talk(1,"","Làm Chưởng môn không dễ dàng chút nào!")
		end
	elseif (Uworld31 == 20) then		--入门任务
		Talk(4,"enroll_prise","Nghe nói ngươi bắt cho con gái ta 1 con kim tơ hầu?","Đúng vậy!","Uhm! Thế thì ngươicó yêu cầu gì?","Vãn bối muốn bái tổ nhập Côn Lôn phái học nghệ ")
--	elseif (UTask_kl == 5*256+20) then			-- 转门派完成
--		Talk(1,"defection_complete","璇玑子：好，好！你也转了过来，武当派无人矣！")
	elseif (GetSeries() == 4) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_kl == 70*256) and ((GetTask(5) < 5*256) or (GetTask(5) == 75*256)) then		-- 重返师门任务
		Talk(1,"return_select","Sư phụ! Đệ tử ra giang hồ phiêu bạt đã được một thời gian, cảm thấy mình kiến thức kém cỏi, có thể cho đệ tử quay về tái nhập môn để tiến tu võ công?")
	elseif (GetCamp() == 4) and ((UTask_kl == 70*256+10) or (UTask_kl == 70*256+20)) then		-- 重返师门任务中
		Say("Đạo lý làm người như ngươi vừa nói đó, học được ở đâu vậy?",2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/return_uncompleted")
	elseif (GetTask(5) == 70*256+10) and (HaveMagic(182) >= 0) then		-- 武当重返门派，收回五雷正法
		Say("Võ Đang toàn một lũ tham danh lừa gạt mọi người, uổng công ta tận tâm lực đào tạo ngươi thế mà ngươi dám làm chuyện vô ơn bội nghĩa như vậy!",2,"Không sai, ý ta đã quyết. /defection_yes","Đệ tử đã biết lỗi rồi. /no")
	else
		Talk(1,"","Thiếu Lâm, Võ Đang thì đã là gì? Sẽ có một ngày, ta đạp bọn họ dưới gót giày")
	end
end;
---------------------- 技能调整相关 ------------------------
function check_skill()
--	if (HaveMagic(275) == -1) then
--		AddMagic(275)					-- 霜傲昆仑
--		Msg2Player("你学会了“霜傲昆仑”")
--		Say("璇玑子：为师这次闭关苦思数日，新创了一招“霜傲昆仑”，现在传授于你。你学完后先回去好好休息一番，以免伤到经脉。",1,"多谢师父/KickOutSelf")
--	else
		Say("Có vẻ như võ nghệ của ngươi cũng không kém, có thích xuống núi thực tiễn một phen?",2,"Dạ! Đệ tử đi liền /goff_yes","Đệ tử tập luyện vẫn chưa đủ /no")
--	end
end
--------------------- 转门派相关 ------------------------
function defection_complete()
	Msg2Player("Hoan nghênh bạn gia nhập Côn Lôn phái, trở thành Phất trần đệ tử. ")
	SetRevPos(131,57)		  				-- 设置重生点
	SetTask(9,10*256)						-- 入门
	SetFaction("kunlun")      			-- 玩家加入昆仑
	SetCamp(3)
	SetCurCamp(3)
	SetRank(19)
	AddMagic(169)
	Msg2Player("Học được Hô Phong pháp ")
	AddNote("Gia nhập Côn Lôn phái, trở thành Phất Trần đệ tử, học được Hô Phong pháp ")
	Msg2Faction("kunlun",GetName().." từ Võ Đang đến gia nhập Côn Lôn phái. Lực lượng bổn phái đã mạnh lại càng mạnh!",GetName())
end

-------------------------- 重返门派相关 ---------------------
function goff_yes()
	Talk(1,"","Được rồi! Ngươi hãy đi đi! Đừng quên rằng nhờ có chúng ta mà ngươi mới có được ngày hôm nay!")
	SetTask(9,70*256)
	AddNote("Rời khỏi Côn Lôn phái, lại tiếp tục phiêu bạt giang hồ ")
	Msg2Player("Rời khỏi Côn Lôn phái, lại tiếp tục phiêu bạt giang hồ ")
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
end

function return_select()
	Say("Điều này không hợp với quy định của môn phái. Nhưng nếu ngươi là người thấu hiểu đạo lý, ta có thể giúp ngươi nghĩ cách ",2,"Tặng 50000 lượng bạc /return_yes","Không trùng phản sư môn nữa /return_no")
end;

function return_yes()
	Talk(1,"","Tốt lắm! Quả nhiên là người biết điều. Ngươi đã ngộ ra những đạo lý làm người rồi, cũng nên nhanh chóng chuẩn bị đi!")
	SetTask(9,70*256+20)
	AddNote("Chỉ cần giao nạp 50. 000 lượng bạc thì có thể trùng phản sư môn ")
	Msg2Player("Chỉ cần giao nạp 50. 000 lượng bạc thì có thể trùng phản sư môn ")
end;

function return_no()
	Talk(1,"","Nếu như vậy chắc ta lại phải quay về giang hồ tiếp tục học tập thêm một thời gian nữa. ")
end;

function return_complete()
	if(GetCash() >= 50000) then
		Talk(1,"","Tốt lắm! Vậy thì ta sẽ đi thông báo tin ngươi đã quay trở lại môn phái. ")
		Pay(50000)
		SetTask(9,80*256)
		SetFaction("kunlun")
--		if (HaveMagic(275) == -1) then
--			AddMagic(182)
--			AddMagic(275)
		add_kl(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Bạn đã học tuyệt học Trấn phái Sương Ngạo Côn Lôn, Ngũ Lôi Chính Pháp")
--		end
		SetCamp(3)
		SetCurCamp(3)
		SetRank(75)
		AddNote("Đã quay trở lại Côn Lôn phái, lại ghi tên trong môn phái ")
		Msg2Player(GetName().."<#>Được phong làm Hộ Pháp Chân Quân của Côn Lôn phái, trở về phái Côn Lôn tiếp tục tu hành. ")
	else
		Talk(2,"","Chỉ nói miệng khơi khơi, không đưa ra hành động cụ thể nào sao?","Xin lỗi! Ta sẽ lập tức đi kiếm tiền!")
	end
end;

function return_uncompleted()
	Talk(1,"","Cứ ấm ấm úng úng như thế, làm sao cho người ta tin được thành ý của ngươi!")
end;

----------------------- 门派任务相关 -------------------
function enroll_prise()
	Talk(1,"","Muốn nhập môn thì chỉ bằng cái việc nhỏ nhặt như vậy thôi không đủ, nhưng thấy ngươithông minh lanh lẹ, bổn toạ cho phép ngươi làm Ký Danh đệ tử vậy! ")
	i = ReturnRepute(30,29,3)		-- 缺省声望，最大无损耗等级，每级递减
	AddRepute(i)
	Uworld31 = SetByte(GetTask(31),2,127)
	SetTask(31,Uworld31)
	AddNote("<#>Hoàn thành nhiệm vụ Kim Tơ Hầu, trở thành <color=Red>Ký Danh đệ tử<color>. Danh vọng của bạn tăng thêm "..i.."<#>điểm.")
	Msg2Player("Hoàn thành nhiệm vụ Kim Tơ Hầu, trở thành Ký danh đệ tử. ")
end;

function L60_get_yes()
	SetTask(9,60*256+10)
	AddNote("Tiếp nhận nhiệm vụ xuất sư: Đến Hoàng Hà Nguyên Đầu tìm Ngũ Sắc thạch ")
	Msg2Player("Tiếp nhận nhiệm vụ xuất sư: Đến Hoàng Hà Nguyên Đầu tìm Ngũ Sắc thạch ")
end;

function L60_get_no()
end;

function L60_prise()
	Talk(1,"","Đa tạ Chưởng môn! ")
	DelItem(16)
	SetRank(65)
	SetTask(9, 70*256)
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
	AddNote("Hoàn thành nhiệm vụ xuất sư, được phong là Tiên Phù Chân Quân ")
	Msg2Player("Chúc mừng Bạn! Thành nghệ xuất sư! Bạn đã được phong là Tiên Phù Chân Quân ")
end;
