--description: 天王帮寝宫 杨瑛　天王出师任务、重返门派任务
--author: yuanlan	
--date: 2003/4/28
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
--Dan_Deng(2003-07-24), 加入重返门派任务
-- Update: Dan_Deng(2003-08-16)
-- Update: Dan_Deng(2003-09-21)重新设计重返门派与镇派绝学相关
-- Update：Dan_Deng(2003-10-27)为重返师门任务加入取消任务功能，以及与新门派对应

function main()
--	if (check_skill() == 0) then
--		return
--	end
	UTask_tw = GetTask(3);
	if (GetTask(39) == 10) and (GetBit(GetTask(40),3) == 0) then				-- 世界任务：武林向背
		Talk(1,"", 11524)
		Uworld40 = SetBit(GetTask(40),3,1)
		SetTask(40,Uworld40)
	elseif (GetSeries() == 0) and (GetFaction() == "tianwang") then
		if (UTask_tw == 60*256+40) and (HaveItem(96) == 1) then					--拿到天王遗书
			Talk(3, "L60_prise", 11525, 11526, 11527)
		elseif (UTask_tw == 60*256) and (GetLevel() >= 50) then
			Talk(3, "L60_get", 11528, 11529, 11530)
		elseif (UTask_tw == 80*256) or (UTask_tw == 80) then						-- 重返后的自由出入
			Say(11531 ,2,"Vâng, xin Bang chủ ân chuẩn. /goff_yes","Không, ta tự thấy công phutập luyện vẫn chưa đủ. /no")
		elseif (UTask_tw > 60*256) and (UTask_tw < 70*256) then		--已经接到出师任务，尚未完成
			Talk(1,"", 11532)
		else
			Talk(1,"", 11533)
		end
--	elseif (GetTask(7) == 5*256+10) then		-- 转派至少林派
--		Say(11534 ,2,"不错，我意已决/defection_yes","不，我还是不改投少林了/defection_no")
	elseif (GetSeries() == 0) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_tw == 70*256) and (GetTask(7) < 5*256) then		-- 重返师门任务
		Talk(1,"return_select", 11535)
	elseif (GetCamp() == 4) and ((UTask_tw == 70*256+10) or (UTask_tw == 70*256+20)) then
		Say(11536 ,2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/no")
	elseif (UTask_tw >= 70*256) and (GetFaction() ~= "tianwang") then		--已经出师
		Talk(1,"", 11537)
	else
		Talk(1,"", 11538)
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
		Say(11539 ,1,"Đa tạ sư phụ /KickOutSelf")
		return 0
	else
		return 1
	end
end

---------------------- 重返任务 ----------------------
function goff_yes()
	Talk(1,"", 11540)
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
	Talk(1,"KickOutSelf", 11541)
end

function defection_no()
	SetTask(7,1*256)				-- 为企图叛师作个标记，以备将来不时之需
	AddNote("Bạn từ bỏ ý định gia nhập Thiếu Lâm phái. ")
	Msg2Player("Bạn từ bỏ ý định gia nhập Thiếu Lâm phái. ")
end

function return_select()
	Say(11542 ,2,"Vâng, ta muốn trở lại Thiên Vương bang /return_yes","Không, ta chỉ buột miệng nói vậy thôi. /return_no")
end;

function return_yes()
	Talk(2,"", 11543, 11544)
	SetTask(3,70*256+20)
	AddNote("Hổ trợ 50000 lượng quân phí cho Thiên Vương bang có thể quay lại môn phái. ")
	Msg2Player("Hổ trợ 50000 lượng quân phí cho Thiên Vương bang có thể quay lại môn phái. ")
end;

function return_no()
	Talk(1,"", 11545)
end;

function return_complete()
	if(GetCash() >= 50000) then								-- 有50000两
		Talk(1,"", 11546)
		Pay(50000)
		SetTask(3, 80*256)
		SetFaction("tianwang")
		SetCamp(3)
		SetCurCamp(3)
		SetRank(69)
		if (HaveMagic(36) == -1) then
			AddMagic(32)
			AddMagic(41)
			AddMagic(324)
			AddMagic(36)
			Msg2Player("Bạn học được tuyệt kỹ trấn phái của Thiên Vương bang: Thiên Vương Chiến ý, Võ Công Vô Tâm Trảm, Huyết Chiến Bát phương, Thừa Long Quyết. ")
		end
		AddNote("Đã quay trở lại Thiên Vương bang. ")
		Msg2Faction(GetName().." đã trở lại Thiên Vương bang, được phong là Kình Thiên Nguyên Soái")
	else
		Talk(2,"", 11547, 11548)
	end
end;

---------------------- 出师任务 ----------------------
function L60_get()
	Say(11549 , 2, "Thuộc hạ tận lực thi hành /L60_get_yes", "E rằng khó có thể nhận nhiệm vụ /no")
end;

function L60_get_yes()
	Talk(1,"", 11550)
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
