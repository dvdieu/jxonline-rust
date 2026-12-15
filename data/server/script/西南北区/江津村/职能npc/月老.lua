-- 月老.lua 结婚申请人NPC，NPC所在地待定
-- By: Dan_Deng(2003-12-27)
-- Uworld67 == GetTask(67)　各字位意义：1-7(结婚任务各状态)，8-15(结婚次数)，16-23(待定)，24(婚否)，25-32(待定)
-- PS：2（是否送过戒指）
-- GetTaskTemp(5)：记录是否已提亲（或被提亲）
-- GetTaskTemp(6)：记录提亲者的在线ID
-- GetTaskTemp(7)：记录被提亲者的在线ID
-- 结婚条件：未婚, 等级>=20, 男方做队长, 男方去找月老说话, 然后女方再去说话，接受求亲
-- By: Dan_Deng(2004-03-02) 重写脚本结构，以便维护
-- Update: Dan_deng(2004-03-02) 协议离婚
-- Update: Fanghao_Wu(2004-8-20) 七夕送礼
-- Update: 子非鱼 (2007-10-12) 修改修复婚状态

Include("\\script\\global\\teamhead.lua");
Include("\\script\\event\\valentine2007\\event.lua");
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\activitysys\\answer.lua")

TK_DATE_APPLYDIV = 1779; --单方离婚任务号
TOTALSEC_OF_DAY = 60 * 60 * 24; -- 1天等于多少秒，用于把天数转成秒
COSTOFSIMGLEDIV = 1000000; --单方离婚花费

function main(sel)
	if (check_married() == 1) then
		SetTask(67, SetBit(GetTask(67), 24, 0));
		Msg2Player("<color=yellow>Tình trạng hôn phối của bạn đã thay đổi<color>");
	end;
	
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog)
	
	if (GetSex() == 0) and (GetTaskTemp(5) == 1) then	
		tbDailog.szTitleMsg = "<#><npc>ý trung nhân của ngươi vẫn chưa trả lời ngươi, có cần mời cô ta nhanh nhanh một chút không?"
		tbDailog:AddOptEntry("Ta nghĩ việc cầu hôn của ta quá đường đột, người có thể hủy bỏ cho ta được không?", male_cancel)
		tbDailog:AddOptEntry("Được, ta đi thử xem", male_hurry)
	elseif (GetSex() == 1) and (GetTaskTemp(5) == 1) then	
		tbDailog.szTitleMsg = "<#><npc>anh ta đang đợi ngươi trả lời kìa, đã suy nghĩ kỹ là muốn cùng với anh ta đi suốt cuộc đời hay chưa?"
		tbDailog:AddOptEntry("Vâng, Ta nguyện suốt đời nâng khăn sửa áo cho anh ta, cùng nhau đi hết cuộc đời.", female_yes)
		tbDailog:AddOptEntry("Không! Ta không muốn trong lúc bồng bột đưa ra quyết định cả đời người mình.", female_cancel)
	else
		tbDailog.szTitleMsg = "<#><npc>Thực ra lão già này suốt ngày bận rộn, nhưng có thể xem và giải quyết được tình duyên của người trẻ tuổi."
		tbDailog:AddOptEntry("Ta đã có ý trung nhân, muốn cầu hôn với cô ấy", Qmarry)
		tbDailog:AddOptEntry("Tính của chúng ta không hợp nhau, muốn li hôn cho rồi.", divorce)
		tbDailog:AddOptEntry("Phu Thê chúng tôi cãi vã suốt ngày, xin Nguyệt Lão giúp tôi vài lời khuyên.", fix_marry)
		tbDailog:AddOptEntry("Xin đơn phương ly hôn", singlediv_apply)
		tbDailog:AddOptEntry("Thủ tục xét xử đơn phương ly hôn.", sure_process_dinglediv)
		tbDailog:AddOptEntry("Không có gì, ta chỉ qua đường mà thôi.", no)
	end
	
	tbDailog:Show()
end
-----------单方面离婚----------------
--申请单方面离婚
function singlediv_apply()
	if (check_marrystate() == 0) then
		return
	end;
	
	local nDays = get_passdays();
	local str = "Thời gian xin ly hôn chưa đủ <color=yellow>1 ngày<color>, ";
	if (nDays > 0) then
		str = format("Ngươi xin ly hôn đã được <color=yellow>%d ngày<color> rồi, ",nDays);
	end;
	if (GetTask(TK_DATE_APPLYDIV) ~= 0) then
		Say(format("Nguyệt Lão: %s không cần phải xin ly hôn nữa.", str), 0);
		return
	end;
	
	Say(format("Trăm năm tu mới có thể cùng thuyền, ngàn kiếp tu mới có thể nên duyên.Trong biển người mênh mông, gặp nhau, thương yêu nhau há phải chuyện dễ dàng! Đơn phương ly hôn cần nạp phí  <color=yellow>%d lượng<color>. Ngươi thật sự muốn đoạn tuyệt mối duyên này chứ?",COSTOFSIMGLEDIV), 2,
		"Xin ly hôn đơn phương/makesure_apply",
		"Để ta xem lại/no");
end;

--确认申请：单方面离婚
function makesure_apply()
	local nDate = GetCurServerTime();
	SetTask(TK_DATE_APPLYDIV, nDate);
	
	WriteLog(format("%s\tAccount:%s[Name:%s] đã xin ly hôn đơn phương.",
				GetLocalDate("%Y-%m-%d %H:%M:%S"),
				GetAccount(),
				GetName() ));	
	Say("Nguyệt Lão: Tuy ngươi đã quyết, nhưng chỉ e sau này lại hối hận, ta sẽ cho ngươi thời gian để suy nghĩ lại, một tuần sau hãy đến gặp ta.", 0);
	informother(Say, format("Phối ngẫu %s đã đến gặp Nguyệt Lão xin đơn phương ly hôn, 1 tuần sau sẽ tự động <color=yellow>đoạn tuyệt quan hệ phối ngẫu<color>.",GetName()), 0);
end;

--通知配偶
function informother(proc, ...)
	local Lover = GetMateName();
	if (Lover == "") then 
		return 1
	end;
	
	local nOldPlayer = PlayerIndex
	local nIdx = SearchPlayer(Lover);
	if (nIdx <= 0) then
		return 1;
	end;
	
	if (not proc or type(proc) ~= "function") then
		return 1;
	end;
	PlayerIndex = nIdx;
	call(proc, arg);
	
	PlayerIndex = nOldPlayer;
end;


--申请单方面离婚
function sure_process_dinglediv()
	if (check_marrystate() == 0) then
		return
	end;
	
	if (GetTask(TK_DATE_APPLYDIV) == 0) then
		Say("Nguyệt Lão: Ngươi muốn xin đơn phương đoạn tuyệt quan hệ phối ngẫu?", 2,
			"Xin ly hôn đơn phương/singlediv_apply",
			"Nhân tiện ghé qua thôi/no");
		return
	end;
	
	local nDays = get_passdays();
	local str = "Thời gian xin ly hôn chưa đủ <color=yellow>1 ngày<color>, ";
	if (nDays > 0) then
		str = format("ngươi xin ly hôn chỉ mới <color=yellow>%d ngày<color>, ",nDays);
	end;
	if (nDays < 7) then
		Say(format("Nguyệt Lão: Ngươi nóng lòng quá rồi, %s vẫn chưa đủ 1 tuần, hãy quay về suy nghĩ cho kỹ.",str), 0);
		return 0;
	end;
	
	Say(format("Trăm năm tu mới có thể cùng thuyền, ngàn kiếp tu mới có thể nên duyên.Trong biển người mênh mông, gặp nhau, thương yêu nhau há phải chuyện dễ dàng! Đơn phương ly hôn cần nạp phí  <color=yellow>%d lượng<color>. Ngươi thật sự muốn đoạn tuyệt mối duyên này chứ?", COSTOFSIMGLEDIV), 2,
		"Làm thủ tục ly hôn đơn phương/process_dinglediv",
		"Để ta xem lại/no");
end;

--进行单方面离婚
function process_dinglediv()
	if (GetCash() < COSTOFSIMGLEDIV) then
		Say(format("Nguyệt Lão: Đơn phương ly hôn cần nạp <color=yellow>%d<color> lượng, tiền ngươi mang theo chưa đủ!",COSTOFSIMGLEDIV), 0);
		return 0;
	end;
	
	if (Pay(COSTOFSIMGLEDIV) == 0) then
		return
	end;
	
	divorce_dateproc(PlayerIndex);
	WriteLog(format("%s\tAccount:%s[Name:%s] đã tiến hành đơn phương ly hôn.",
				GetLocalDate("%Y-%m-%d %H:%M:%S"),
				GetAccount(),
				GetName() ));
	Say("Nguyệt Lão: Hiện giờ ngươi đã ly hôn rồi, ngươi có thể đi tìm tình yêu đích thực để chung sống những ngày còn lại.", 0);
	
	Msg2Player(format("Đã nạp <color=yellow>%d lượng<color> lệ phí đơn phương ly hôn.", COSTOFSIMGLEDIV));
	Msg2Player("Tình trạng hôn nhân hiện tại là độc thân.");
	informother(divorce_dateproc);
	informother(Say, format("Phối ngẫu %s đã đến gặp Nguyệt Lão xin <color=yellow>đơn phương ly hôn<color>, đoạn tuyệt quan hệ phối ngẫu với bạn.",GetName()), 0);
end;

--获得申请了多少天
function get_passdays()
	local nApplyDate = GetTask(TK_DATE_APPLYDIV);
	local nDate = GetCurServerTime();
	if (nApplyDate == 0 or nDate < nApplyDate) then
		return -1;
	end;
	
	local nDays = floor((nDate - nApplyDate) / TOTALSEC_OF_DAY);
	return nDays;
end;

--设置单方离婚设置
function divorce_dateproc()
	local nWorld67 = GetTask(67);
	nWorld67 = SetBit(nWorld67,24,0);
	SetTask(TK_DATE_APPLYDIV, 0);
	UnMarry();
	
	nRepute = GetRepute();				-- 声望相关处理
	if (nRepute > 10) then
		nRepute = 10;
	end;
	AddRepute(-1 * nRepute)								-- 声望10点(不足10点则降为0);
	
	nDivorceTimes = GetByte(nWorld67,2) + 1
	if (nDivorceTimes > 100) then
		nDivorceTimes = 100;
	end;
	nWorld67 = SetByte(nWorld67, 2, nDivorceTimes);
	SetTask(67,nWorld67);
end;

--检查婚姻和申请单方面离婚的状态
function check_marrystate()
	local nLvl = GetLevel();
	local nSex = GetSex();
	local bMarried = GetBit(GetTask(67),24);
	
	if (nLvl < 20) then
		Say("Nguyệt Lão: Đừng đùa với ta, ngươi vẫn chưa đến tuổi thành gia lập thất.", 0);
		return 0;
	end;
	
	local str = "Cô nương";
	if (nSex == 1) then
		str = "chàng trai";
	end;
	
	if (bMarried == 0) then
		Say(format("Nguyệt Lão: Đừng đùa với ta, ngươi vẫn chưa kết hôn mà lại xin ly hôn, hãy mau đi tìm %s để kết hôn đi.", str), 0);
		return 0;
	end;
	return 1;
end;
function check_married_team()
	local nOldPlayer = PlayerIndex;
	local nTeamSize = GetTeamSize();
	if (nTeamSize ~= 2) then
		return 1;
	end;
	local mem = {};
	mem[1] = GetTeamMember(1);
	mem[2] = GetTeamMember(2);
	local szName = "";
	for i = 1, nTeamSize do
		PlayerIndex = mem[i];
		if (check_married() == 1) then --如果单方面离婚了
			szName = GetName();
			SetBit(GetTask(67),24,0);
			SetTask(67,1);
		end;
		PlayerIndex = nOldPlayer;
	end;
	if (szName == "") then
		return 1
	end;
	
	local str = format("<color=yellow>Trạng thái hôn nhân %s đã thay đổi<color>",szName)
	for i = 1, nTeamSize do
		OtherPlayer(mem[i], Msg2Player, str);
	end;
	return 1;
end;


function check_married()
	if (GetMateName() == "" and GetBit(GetTask(67),24) == 1) then
		return 1;
	end;
	return 0;
end;

----------------------- 七夕活动用9块爱恋巧克力换取奖励 ------------------
function chocolate()
	Say("9 miếng sô cô la có thể đổi 999 vạn điểm kinh nghiệm, cũng có thể nhận lấy những phẩn thưởng bất ngờ, ngươi chọn loại nào?",3,"Đổi 999 vạn điểm kinh nghiệm/chocolate_exp","Đổi phần thưởng vật phẩm/chocolate_gift","Không có gì, ta chỉ đi ngang qua thôi!/no");
end

function chocolate_exp()
	local nNowDate = tonumber(date("%d"));
	if(CalcEquiproomItemCount( 6, 1, 833, 1) < 9) then
		Say("Hình như trên ngươi không có đủ 9 miếng sô cô la thì phải? Nhớ đấy một miếng cũng không thể thiếu đó!",0);
		return
	end
	if(GetTask(1564) == nNowDate) then
		if(GetTask(1565) > 0) then
			Say("Nếu lấy sô cô la đổi điểm kinh nghiệm thì một ngày chỉ có thể đổi một lần thôi, hơn nữa người già  đừng nên ăn nhiều đồ ngọt.",0);
			return
		end
		ConsumeEquiproomItem( 9, 6, 1, 833, 1);
		AddOwnExp(9990000);
		SetTask(1565,GetTask(1565)+1);
	else
		ConsumeEquiproomItem( 9, 6, 1, 833, 1);
		AddOwnExp(9990000);
		SetTask(1565,1);
		SetTask(1564,nNowDate);
	end
end

function chocolate_gift()
	if(CalcEquiproomItemCount( 6, 1, 833, 1) < 9) then
		Say("Hình như trên ngươi không có đủ 9 miếng sô cô la thì phải? Nhớ đấy một miếng cũng không thể thiếu đó!",0);
		return
	end
	ConsumeEquiproomItem( 9, 6, 1, 833, 1);	
	local i = random(1,1000);
	if(i <= 300) then
		AddEventItem(353);
		Msg2Player("Bạn nhận được 1 Tinh Hồng Bảo Thạch");
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Tại lễ hội tháng bảy nhận được một viên Tinh Hồng Bảo Thạch");	
	elseif(i > 300 and i <= 460) then
		AddEventItem(238);
		Msg2Player("Bạn nhận được 1 Lam Thủy Tinh");
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Tại lễ hội tháng bảy nhận được một viên Lam Thủy Tinh");		
	elseif(i > 460 and i <= 620) then
		AddEventItem(240);
		Msg2Player("Bạn nhận được 1 Lục Thủy Tinh");
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Tại lễ hội tháng bảy nhận được  một viên Lục Thủy Tinh");		
	elseif(i > 620 and i <= 800) then
		AddEventItem(239);
		Msg2Player("Bạn nhận được 1 Tử Thủy Tinh");
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Tại lễ hội tháng bảy nhận được một viên Tử Thủy Tinh");		
	elseif(i > 800 and i <= 949) then
		AddItem(6,1,147,6,0,0);
		Msg2Player("Bạn nhận được 1 Huyền Tinh Khoáng Thạch cấp 6");
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Tại lễ hội tháng bảy nhận được một viên Huyền Tinh Khoáng Thạch cấp 6 ");		
	elseif(i > 949 and i <= 979) then
		AddItem(6,1,147,7,0,0);
		Msg2Player("Người nhận được một viên Huyền Tinh Khoáng Thạch cấp 7");
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Tại lễ hội tháng bảy nhận được một viên Huyền Tinh Khoáng Thạch cấp 7");		
	elseif(i > 979 and i <= 989) then
		AddItem(6,1,147,8,0,0);
		Msg2Player("Bạn nhận được 1 Huyền Tinh Khoáng Thạch cấp 8");
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Tại lễ hội tháng bảy nhận được một viên Huyền Tinh Khoáng Thạch cấp 8");		
	elseif(i > 989 and i <= 990) then
		AddItem(6,1,147,9,0,0);
		Msg2Player("Bạn nhận được 1 Huyền Tinh Khoáng Thạch cấp 9");
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Tại lễ hội tháng bảy nhận được một viên Huyền Tinh Khoáng Thạch cấp 9");		
	elseif(i > 990 and i <= 1000) then
		AddItem(6,1,398,9,0,0);
		Msg2Player("Bạn nhận được 1 Khoáng Thạch Thần Bí.");
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Tại lễ hội tháng bảy nhận được một viên Khoáng Thạch Thần Bí ");		
	else
	end
end
----------------------- 七夕活动用9块爱恋巧克力换取奖励 ------------------

----------------------- 通用功能函数 ------------------
function default_talk()			-- 缺省对话
	Talk(1,"","Nếu hai bên đã có ý với nhau, chỉ cần đã trưởng thành và chưa kết hôn với ai, cùng nhau đến đây ta sẽ tác hợp lương duyên. Ngươi hãy nói ý muốn cầu thân với ta, ta sẽ thay ngươi chuyển cho người ấy, giúp ngươi tác thành hôn sự!")
end

function check_team()
	Player1_ID = GetTeamMember(1)
	Player2_ID = GetTeamMember(2)
-- 查询队伍中的女性成员，若有则记录她的ID到临时变量
	if (OtherPlayer(Player2_ID,GetSex) == 1) then
		His_ID = Player1_ID
		Her_ID = Player2_ID
		Her_world67 = OtherPlayer(Her_ID,GetTask,67)
		His_world67 = OtherPlayer(His_ID,GetTask,67)
	elseif (OtherPlayer(Player1_ID,GetSex) == 1) then
		His_ID = Player2_ID
		Her_ID = Player1_ID
		Her_world67 = OtherPlayer(Her_ID,GetTask,67)
		His_world67 = OtherPlayer(His_ID,GetTask,67)
	else
		His_ID = 0
		Her_ID = 0
	end
	return His_ID,Her_ID,His_world67,Her_world67
end

function do_qmarry_cancel()
	His_ID,Her_ID,His_world67,Her_world67 = check_team()
	if (OtherPlayer(His_ID,GetTaskTemp,0,5) == 1) and (OtherPlayer(Her_ID,GetTaskTemp,0,5) == 1) and (OtherPlayer(Her_ID,GetTaskTemp,0,6) == His_ID) and (OtherPlayer(His_ID,GetTaskTemp,0,7) == Her_ID) then	-- 双方数据能对上，允许删除
		OtherPlayer(His_ID,SetTaskTemp,5,0)
		OtherPlayer(His_ID,SetTaskTemp,6,0)
		OtherPlayer(His_ID,SetTaskTemp,7,0)
		OtherPlayer(Her_ID,SetTaskTemp,5,0)
		OtherPlayer(Her_ID,SetTaskTemp,6,0)
		OtherPlayer(Her_ID,SetTaskTemp,7,0)
--		Msg2Player("求婚取消成功。")
--	else
--		Msg2Player("无法取消求婚。")
	end
end

function OtherPlayer_talk(PlayerId, msg)		-- 为别人发消息
	OldPlayer = PlayerIndex
	PlayerIndex = PlayerId
	Talk(1,"",msg)
	PlayerIndex = OldPlayer
end
----------------------- 求婚相关 -----------------------
function Qmarry()			-- 求婚以及结婚合法性检测
	if (GetFaction() == "shaolin") or (GetFaction() == "emei") then		-- 和尚尼姑不准结婚
		Talk(1,"","Ngươi là người xuất gia sao dám nghĩ đến chuyện hồng trần? Hay đã vứt bỏ hết môn quy?")
	elseif (GetSex() == 1) then											-- 普通的对女性的说话
		Talk(1,"","Chuyện thành thân này, đường đường là một cô gái như ngươi sao lại chủ động thái quá vậy? Hãy để tân lang đến cầu thân!")
	elseif (GetTeamSize() ~= 2) or (IsCaptain() ~= 1) then		-- (队伍人员不对)或(自己不是队长)，转缺省对话
		default_talk()
	else					-- 检测各种条件，并且开始求婚过程
		His_ID,Her_ID,His_world67,Her_world67 = check_team();
--		check_married_team();
		if (Her_ID == 0) then				-- 队伍中无女性成员，转缺省对话
			Talk(1,"","Hai vị đường đường là đại nam nhân lại muốn kết hôn gì chứ? Đừng đem lão già này ra đùa giỡn!")
--			default_talk()
		elseif (OtherPlayer(Her_ID,GetFaction) == "emei") then		-- 不准娶尼姑
			Talk(1,"","Muốn cưới ni cô sao? Nếu các ngươi thật tâm yêu nhau, tốt nhất hãy đến khuyên cô ta hoàn tục!")
		elseif (GetBit(His_world67,24) == 1) then				-- 男方已婚
			Talk(1,"","Ngươi đã có thê tử rồi! Lẽ nào lại muốn tam thê tứ thiếp!?")
		elseif (GetBit(Her_world67,24) == 1) then		-- 女方已婚
			Talk(1,"","<#> Người ta"..OtherPlayer(Her_ID,GetName).."<#> đã gả qua rồi, sao có thể một vợ gả cho hai chồng được!")
		elseif (GetLevel() < 20) or (OtherPlayer(Her_ID,GetLevel) < 20) then		-- 有人等级不够
			Talk(1,"","Tuổi ngươi còn nhỏ, việc hôn nhân đại sự đợi đến lúc trưởng thành hãy tính!")
		else									-- 符合所有条件
			SetTaskTemp(7,Her_ID)
			SetTaskTemp(6,His_ID)
			Say("Chàng trai trẻ! Có phải muốn kết duyên cùng cô gái bên cạnh ngươi?",2,"Dạ! Con muốn hỏi cưới cô ta/qmarry_get","Không, chúng ta chỉ tình cờ đi ngang qua thôi/qmarry_no")
		end
	end
end

function qmarry_get()			-- 男方：启动提亲
	SetTaskTemp(5,1)
	His_ID,Her_ID,His_world67,Her_world67 = check_team()
	if (GetTeamSize() ~= 2) or (GetTaskTemp(7) ~= Her_ID) then			-- 队伍发生了改变，拒绝。。。
		Talk(1,"","Ngươi do dự quá lâu, cô nương đó đã đi mất rồi!")
	else
		Her_Name = OtherPlayer(Her_ID,GetName)
		Talk(1,"","<#> Tốt! Ngươi và "..Her_Name.."<#> quả nhiên trời sinh một cặp, ta lập tức đến nói với cô ấy xem ý kiến thế nào.")
		Msg2Player("<#> Bạn quyết định cầu hôn "..Her_Name.."<#> đem tâm tư của mình nói cho Nguyệt Hạ Lão Nhân nghe xong, bắt đầu im lặng chờ đợi sự phản ứng của cô ta.")
		OtherPlayer(Her_ID,Msg2Player,GetName().."<#> cầu hôn với ngươi, ngươi đồng ý gả cho anh ta không? Mau đem những tâm tư trong lòng nói  cho Nguyệt Hạ Lão Nhân nghe đi.")
		OtherPlayer(Her_ID,SetTaskTemp,5,1)
		OtherPlayer(Her_ID,SetTaskTemp,6,His_ID)
		OtherPlayer(Her_ID,SetTaskTemp,7,Her_ID)
	end
end

function male_cancel()			-- 男方：取消提亲
	do_qmarry_cancel()
	Talk(1,"","Cưỡng ép không hạnh phúc, nếu cô ta nhất thời chưa thể quyết định được thì đành phải đợi 1 thời gian sau hay tính!")
	Msg2Player("Người đẹp trước mặt ngươi lại tỏ vẻ nhút nhát, bỏ ý niệm cầu hôn với cô ấy.")
	OtherPlayer(Her_ID,Msg2Player,GetName().."<#> tư chối lời cầu hôn của bạn.")		-- 消息是发到女方，注意消息内容相符
end

function male_hurry()		-- 求婚：催促
	Her_ID = GetTaskTemp(7)
	OtherPlayer(Her_ID,Msg2Player,GetName().."<#> cầu hồn với ngươi, ngươi đồng ý gả cho anh ta không? Mau đem những tâm tư trong lòng nói  cho Nguyệt Hạ Lão Nhân nghe đi!")
end

----------------------- 答复求婚、确认婚姻 -------------
function female_cancel()		-- 女方：拒绝提亲
	do_qmarry_cancel()
	Talk(1,"","Ngươi không bằng lòng, ta đành phải báo tin này cho hắn thôi!")
	Msg2Player("Con cóc mà cứ tưởng là Thiên nga? Bạn đã ko do dự cự tuyệt ngay lời cầu hôn này.")
	OtherPlayer(His_ID,Msg2Player,GetName().."<#> đã cự tuyệt lời cầu hôn của ngươi, tiểu tử tiếp tục cố gắng lên!")
end

function female_yes()			-- 女方：接受提亲
	His_ID,Her_ID,His_world67,Her_world67 = check_team()
	His_Name	= OtherPlayer(His_ID,GetName)
	Her_Name	= GetName()
	if (GetBit(Her_world67,24) == 1) then				-- 已婚
		Talk(1,"","Ngươi đã có phu quân, sao còn muốn lấy người khác?")
	elseif (GetTeamSize() ~= 2) then		-- 队伍人数已改变
		Talk(1,"","Ta còn chưa thấy tân lang của ngươi. Nếu ngươi muốn ta tác hợp, phải cùng nhau đến nói chuyện với ta!")
	elseif (His_ID ~= GetTaskTemp(6)) then			-- 队长不是求婚者
		Talk(1,"","Hình như ngươi muốn cầu hôn với người khác chăng? Rốt cuộc ngươi muốn lấy ai đây? Ta có chút mơ hồ!")
	else				-- 数据已经对上，进行结婚处理
		DoMarry(GetTeam())
		
				-- 在这里判断婚姻关系是否真正确立，否则直接返回 by zero 2007/06/27
		local szMaleName, szFemaleName = "","";
		local nOldPlayerIndex = PlayerIndex;
		
			PlayerIndex = His_ID;
			szMaleName = GetMateName();
			PlayerIndex = nOldPlayerIndex;
			szFemaleName = GetMateName();
			
		if szMaleName == "" or szFemaleName=="" then
			Msg2Player("<color=yellow>Chưa tạo được quan hệ phối ngẫu, hãy thử lại sau!<color>");
			OtherPlayer(His_ID, Msg2Player, "<color=yellow>Chưa tạo được quan hệ phối ngẫu, hãy thử lại sau!<color>");
			return
		end;
		
		
		SetTaskTemp(5,0)		--取消求婚状态
		SetTaskTemp(6,0)
		SetTaskTemp(7,0)
		OtherPlayer(His_ID,SetTaskTemp,5,0)
		OtherPlayer(His_ID,SetTaskTemp,6,0)
		OtherPlayer(His_ID,SetTaskTemp,7,0)
		Her_world67 = SetBit(Her_world67,24,1)		-- 设置结婚变量
		His_world67 = SetBit(His_world67,24,1)
		if (GetBit(Her_world67,2) == 0) and (GetLevel() >= 50) then		-- 女方送戒指
			Her_world67 = SetBit(Her_world67,2,1)		-- 设置结婚变量（已送戒指）
			present_ring(Her_ID)
		end
		if (GetBit(His_world67,2) == 0) and (OtherPlayer(His_ID,GetLevel) >= 50) then		-- 男方送戒指
			His_world67 = SetBit(His_world67,2,1)		-- 设置结婚变量（已送戒指）
			present_ring(His_ID)
		end
		SetTask(67,Her_world67)
		OtherPlayer(His_ID,SetTask,67,His_world67)

		Msg2Player("<#> Bạn đã chấp nhận lời cầu hôn của "..His_Name.."<#> chúc mừng hai  vị bách niên giai lão, trăm năm hạnh phúc!")
		OtherPlayer(His_ID, Msg2Player, Her_Name.."<#> đã tiếp nhận lời cầu hôn của bạn, chúc mừng hai vị bách niên giai lão, trăm năm hạnh phúc!")
		OtherPlayer_talk(His_ID, "Chúc mừng hai vị, dây tơ hồng đã thắt chặt mối lương duyên này rồi!")
		OtherPlayer_talk(Her_ID, "Chúc mừng hai vị, dây tơ hồng đã thắt chặt mối lương duyên này rồi!")
		AddGlobalCountNews("<#> chúng ta cùng chúc mừng"..His_Name.."<#> với"..GetName().."<#> hai vị tân nhân vĩnh kết đồng tâm, bách niên giai lão!",3)
		
	end
end

function present_ring(PlayerId)			-- 送戒指（判断、置变量已移至结婚过程中）
	OldPlayer = PlayerIndex
	PlayerIndex = PlayerId

	item_level = floor(GetLevel() / 10) + 2
	if (item_level > 10) then
		item_level = 10
	end
--	item_lucky = (item_level - 3) * 5
	p = {0,0,0,0,0,0}
	j = item_level - 6
	if (j > 6) then j = 6 end
	for i=1,j do
		if (item_level - i - 2 < 0) then
			p[i] = 0
		else
			p[i] = item_level - i - 2
		end
	end
	AddItem(0,3,0,item_level,random(0,4),5,p[1],p[2],p[3],p[4],p[5],p[6])
	Msg2Player("Nguyệt Lão tặng cho bạn một chiếc nhẫn ")
	PlayerIndex = OldPlayer
end

----------------------- 修复婚姻关系 -------------------
function fix_marry()
	if( GetTeamSize() == 2 ) then
		His_ID,Her_ID,His_world67,Her_world67 = check_team()
		His_Name = GetName()
		Her_Name = OtherPlayer(Her_ID,GetName)
		if (His_ID ~= 0) and (Her_ID ~= 0) and (GetBit(His_world67,24) == 1) and (GetBit(Her_world67,24) == 1) and (OtherPlayer(His_ID,GetMateName) == "") and (OtherPlayer(Her_ID,GetMateName) == "") then		-- 异性、两人队伍、均已婚，则视为允许修复
			Talk(1,"","Vợ chồng cãi nhau là chuyện bình thường, chén trong sóng còn khua, đừng vì chuyện này mà thù hận nhau. Nào, lại đây! Nắm tay nhau hòa giải!")
			DoMarry(GetTeam())
			Msg2Player("<#> Bạn và "..Her_Name.."<#> đã phục hồi quan hệ phối ngẫu")
			OtherPlayer(Her_ID,Msg2Player,"<#> Bạn và "..His_Name.."<#> đã phục hồi quan hệ phối ngẫu")
		elseif (GetBit(GetTask(67),24) == 1) and (GetMateName() == "") then			-- 可能修复，但对方条件不成立
			if (GetSex() == 0) then
				Talk(1,"","Vợ chồng cãi nhau là chuyện bình thường, chén trong sóng còn khua. Thế này nhé, ngươi dắt vợ tới đây để ta khuyên nhủ cô ta!")
			else
				Talk(1,"","Vợ chồng cãi nhau là chuyện bình thường, chén trong sóng còn khua. Thế này nhé, ngươi cùng chồng tới đây để ta khuyên nhủ hắn!")
			end
		else			-- 自己条件不成立
			if (GetSex() == 0) then
				Talk(1,"","Rõ ràng là không có chuyện gì, chàng trai trẻ định trêu cợt già này chăng?")
			else
				Talk(1,"","Rõ ràng là không có chuyện gì, cô nương đừng nói dối!")
			end
		end
	else
		if (GetSex() == 0) then
			Talk(1,"","Vợ chồng cãi nhau là chuyện bình thường, chén trong sóng còn khua. Thế này nhé, ngươi dắt vợ tới đây để ta khuyên nhủ cô ta!")
		else
			Talk(1,"","Vợ chồng cãi nhau là chuyện bình thường, chén trong sóng còn khua. Thế này nhé, ngươi cùng chồng tới đây để ta khuyên nhủ hắn!")
		end
	end
end

----------------------- 离婚相关 -----------------------
function divorce()
	if (GetTeamSize() == 2) and (IsCaptain() == 1) then		-- 组队、人数为2、自己是队长
		His_ID,Her_ID,His_world67,Her_world67 = check_team()
		His_Name = OtherPlayer(His_ID,GetName)
		Her_Name = OtherPlayer(Her_ID,GetName)
		if (GetBit(His_world67,24) == 1) and (OtherPlayer(His_ID,GetMateName) == Her_Name) and (GetBit(Her_world67,24) == 1) and (OtherPlayer(Her_ID,GetMateName) == His_Name) then		-- 双方结婚关系正确
			Say("Ly hôn không phải là trò đùa, người trong giang hồ sẽ vì chuyện ly hôn mà đánh giá thấp các ngươi. Có muốn suy nghĩ lại không?",2,"Chúng ta đã quyết định rồi, xin làm thủ tục ly dị đi!/divorce_yes","Để ta suy nghĩ kỹ lại xem/no")
		else
			Talk(1,"","Rốt cuộc ngươi muốn ly hôn với ai? Người này vốn không phải là người phối ngẫu của ngươi!")
		end
	else
		Talk(1,"","Nếu nhất định muốn ly hôn, phải cùng vợ ngươi đến làm thủ tục ly hôn!")
	end
end

function divorce_yes()
	His_ID,Her_ID,His_world67,Her_world67 = check_team()
	if (GetTeamSize() ~= 2) or (His_ID == 0) or (Her_ID == 0) or (OtherPlayer(His_ID,GetMateName) ~= Her_Name) or (OtherPlayer(Her_ID,GetMateName) ~= His_Name) then			-- 复查组队状态
		Talk(1,"","Ngươi do dư quá lâu, phối ngẫu của ngươi đã đi rồi!")
	elseif (GetCash() >= 50000) then
		Pay(50000)
		UnMarry(GetTeam())						-- 解除婚姻关系]
--Msg2Player("His_world67="..His_world67.."  Her_world67="..Her_world67)
		His_repute = OtherPlayer(His_ID,GetRepute)				-- 男方相关处理
		if (His_repute > 10) then His_repute = 10 end
		OtherPlayer(His_ID,AddRepute,-1 * His_repute)								-- 减男方声望10点(不足10点则降为0)
		His_DivorceTimes = GetByte(His_world67,2) + 1								-- 计算离婚次数
		if (His_DivorceTimes > 100) then His_DivorceTimes = 100 end			-- 超过100次不再记录
		His_world67 = SetByte(His_world67,2,His_DivorceTimes)						-- 离婚次数写入
		His_world67 = SetBit(His_world67,24,0)											-- 婚姻状态
--Msg2Player("His_world67="..His_world67)
		OtherPlayer_talk(His_ID,"Nếu vậy…Hiện tại hôn nhân của hai ngươi đã được hủy bỏ! Ngươi đã khôi phục tự do rồi.")		-- 为双方发离婚消息
		Her_repute = OtherPlayer(Her_ID,GetRepute)				-- 女方相关处理
		if (Her_repute > 10) then Her_repute = 10 end
		OtherPlayer(Her_ID,AddRepute,-1 * Her_repute)								-- 减女方声望10点(不足10点则降为0)
		Her_DivorceTimes = GetByte(Her_world67,2) + 1
		if (Her_DivorceTimes > 100) then Her_DivorceTimes = 100 end
		Her_world67 = SetByte(Her_world67,2,Her_DivorceTimes)
		Her_world67 = SetBit(Her_world67,24,0)
--Msg2Player("Her_world67="..Her_world67)

		OtherPlayer(His_ID,SetTask,67,His_world67)
		OtherPlayer(Her_ID,SetTask,67,Her_world67)
		OtherPlayer_talk(Her_ID,"Nếu vậy…Hiện tại hôn nhân của hai ngươi đã được hủy bỏ! Ngươi đã khôi phục tự do rồi.")
	else
		Talk(1,"","Ngươi chưa mang đủ phí thủ tục, cần phải có 5 vạn lượng làm thủ tục!")
	end
end

----------------------- 合欢包相关 ---------------------
function gather_bonus()
	Say("Không sai, 3 Bao hợp hoan, 3 khăn Uyên Ương và 3 Nơ tình ý thì có thể đổi 1 viên Thủy Tinh và 1 Tâm Tâm Tương ánh phù; \n 2 Bao hợp hoan, 2 khăn Uyên Ương và 2 Nơ tình ý có thể đổi 1 viên Ngân Nguyên Bảo và 1 Tâm Tâm Tương ánh phù; \n 1 Bao hợp hoan, 1 khăn Uyên Ương và 1 Nơ  tình ý có thể đổi 1 Tâm Tâm Tương ánh phù. \n ngươi muốn đổi loại nào?",4,"Ta đổi Thủy Tinh và Tâm Tâm Tương ánh phù /gather_bonus1","Ta đổi Ngân Nguyên Bảo và Tâm Tâm Tương ánh phù /gather_bonus2","Ta chỉ đổi Tâm Tâm Tương ánh phù /gather_bonus3","Oh, xin lỗi, ta nhớ nhầm!/no")
end

function gather_bonus1()
	if (GetItemCount(344) >= 3) then				-- 合欢包
		if (GetItemCount(345) >= 3) then			-- 鸳鸯帕
			if (GetItemCount(346) >= 3) then		-- 情意结
				for i=1,3 do
					DelItem(346)
					DelItem(345)
					DelItem(344)
				end
				AddItem(6,1,18,1,0,0,0)			-- 心心相印符
				i = 238 + random(0,2)		-- 随机给一颗宝石
				AddEventItem(i)
				Talk(1,"","Hay lắm! Ta tặng ngươi 1 viên thủy tinh và 1 tấm Tâm Tâm Tương ánh Phù. Đồng thời chúc tình yêu hai ngươi gắn bó keo sơn!")
			else
				Talk(1,"","Ngươi không có 3 cái Nơ Tình ý, tìm đủ rồi hãy đổi nhé!")
			end
		else
			Talk(1,"","Ngươi không có 3 cái Khăn Uyên Ương, tìm đủ rồi hãy đổi nhé!")
		end
	else
		Talk(1,"","Ngươi không có 3 cái Bao hợp hoan, tìm đủ rồi hãy đổi nhé!")
	end
end

function gather_bonus2()
	if (GetItemCount(344) >= 2) then				-- 合欢包
		if (GetItemCount(345) >= 2) then			-- 鸳鸯帕
			if (GetItemCount(346) >= 2) then		-- 情意结
				for i=1,2 do
					DelItem(346)
					DelItem(345)
					DelItem(344)
				end
				AddItem(6,1,18,1,0,0,0)			-- 心心相印符
				AddEventItem(342)
				Talk(1,"","Hay lắm! Ta tặng ngươi 1 Ngân Nguyên bảo và 1 tấm Tâm Tâm Tương ánh Phù. Đồng thời chúc tình yêu hai ngươi gắn bó keo sơn!")
			else
				Talk(1,"","Ngươi không có 2 cái Nơ Tình ý, tìm đủ rồi hãy đổi nhé!")
			end
		else
			Talk(1,"","Ngươi không có 2 cái Khăn Uyên Ương, tìm đủ rồi hãy đổi nhé!")
		end
	else
		Talk(1,"","Ngươi không có 2 cái Bao hợp hoan, tìm đủ rồi hãy đổi nhé!")
	end
end

function gather_bonus3()
	if (HaveItem(344) == 1) then				-- 合欢包
		if (HaveItem(345) == 1) then			-- 鸳鸯帕
			DelItem(344)
			DelItem(345)
			AddItem(6,1,18,1,0,0,0)			-- 心心相印符
			Talk(1,"","Hay lắm! Ta tặng ngươi 1 tấm Tâm Tâm Tương ánh Phù. Đồng thời chúc tình yêu hai ngươi gắn bó keo sơn!")
		else
			Talk(1,"","Ngươi không có Khăn Uyên Ương, tìm đủ rồi hãy đổi nhé!")
		end
	else
		Talk(1,"","Ngươi không có Bao hợp hoan, tìm đủ rồi hãy đổi nhé!")
	end
end

-------------- 2004-8-22 七夕送礼活动 ------------------
function present_QiXi( nPlayerIndex )
	local nPreservedPlayerIndex = PlayerIndex;
	
	PlayerIndex = nPlayerIndex;

	Talk( "Hôm nay đúng vào rằm tháng bảy, Nguyệt Lão sẽ tặng một món quà đặc biệt! Chúc phúc 2 người đầu bạc răng long!" );
	-- 送2个“心心相印符”
	for i = 1, 2 do
		AddItem( 6, 1, 18, 1, 0, 0 ,0);
	end
	Msg2Player( "Bạn nhận được 2 Tâm Tâm Tương ánh phù!" );
	-- 送9朵“玫瑰花”
	for i = 1, 9 do
		AddItem( 6, 0, 20, 1, 0, 0 ,0);
	end	
	Msg2Player( "Bạn nhận được  9 bông hoa hồng!" );
	-- 50级以上玩家加送1个“天山玉露”
	if( GetLevel() >= 50 ) then
		AddItem(6, 1, 72, 1, 0, 0, 0);
		Msg2Player( "Bạn nhận được một bình Thiên Sơn Bảo Lộ!" );
	end
	
	PlayerIndex = nPreservedPlayerIndex;
end

----------------------- end ----------------------------
function no()
end