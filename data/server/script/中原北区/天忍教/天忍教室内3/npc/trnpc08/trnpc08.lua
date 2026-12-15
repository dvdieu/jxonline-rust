--description: 天忍教左护法端木睿
--author: yuanlan	
--date: 2003/5/19
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-14)

-- 与新任务系统相关修改过后的端木睿脚本
-- Edited by peres
-- 2005/01/20

Include("\\script\\task\\newtask\\newtask_head.lua");
Include("\\script\\task\\newtask\\lib_setmembertask.lua");
Include("\\script\\task\\newtask\\master\\xiepai\\maintask.lua");

Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\item\\skillbook.lua")

Include("\\script\\global\\skills_table.lua")

function main()

-- 新任务系统与邪教主线相关的脚本 --

local myTaskValue = GetTask(1003)
local myCamp = nt_getCamp()

	if (myTaskValue==360) then
		task_level60_01();
		return
	end


-- 新任务系统与邪教主线相关的脚本 --

	UTask_tr = GetTask(4)
	Uworld123 = GetTask(123)
	if (GetSeries() == 3) and (GetFaction() == "tianren") then
		if (UTask_tr == 50*256) and (GetLevel() >= 50) then
			Say("<color=Red>Tinh Đàn Đàn Chủ Phụng Hấp Như<color> bị quân Tống bắt giam tại <color=Red>tòa tháp sắt<color> ở <color=Red>Biện Kinh<color>, nếu quân Tống moi được bí mật gì từ miệng ông ta, sẽ làm nguy đến đại nghiệp của bổn giáo, vì vậy bằng mọi giá, ngươi phải cứu được Phụng Hấp Như về.",2, "Thuộc hạ tuân mệnh/yes", "Thuộc hạ e rằng không đảm nhiệm nổi/no")
		elseif (UTask_tr == 50*256+50) then 
			L50_prise()
		elseif (UTask_tr > 50*256) and (UTask_tr < 50*256+50) then					--已经接到50级任务，尚未完成
			Talk(1,"","<color=Red>Thiết Tháp ở Biện Kinh<color> giam <color=Red>Phụng Hấp Như<color> có <color=Red>ba cơ quan<color>, mở được tất cả mới có thể cứu được Phụng Hấp Như, hãy nhớ bằng bất cứ giá nào, cũng không thể để Phụng Hấp Như rơi vào tay quân Tống!")
		else							--已经完成50级任务，尚未出师（缺省对话）
			Skill150Dialog("Những người mới trong giáo luôn luôn có, tình hình thắng bại là bất khả thi")
		end
	elseif (Uworld123 == 60) and (HaveItem(377) == 1) then			-- 唐不染“嫁祸一尘”任务
		if (GetTask(2) >= 70*256) and (GetTask(2) ~= 75*256) then			-- 唐门弟子或唐门出师的才能学到技能
			Talk(11,"Uworld123_step4a","Đợi lâu như vậy, cuốn sách mật của Đường Môn này quả không phụ ta!","A! Quả nhiên là không khó, đáng tiếc thiên hạ lại không ai nghĩ ra.","Đoan Mộc tiên sinh, người xem có thể hiểu võ công trong cuốn sách mật Đường Môn này không?","Sách mật này viết quá rõ ràng rồi, có gì mà không hiểu?","Quả thực không dám giấu, ta trước giờ xem rất ít sách, vậy nên không hiểu.","Nếu đã như vậy, có gì không hiểu thì ngươi cứ hỏi lão phu.","............","............... ","............","............... ")
		else
			Talk(1,"Uworld123_step4b","Đợi lâu như vậy, cuốn sách mật của Đường Môn này quả không phụ ta!")
		end
	elseif (UTask_tr >= 70*256) then							--已经出师
		Skill150Dialog("Thành tựu đại sự giả, nhu bất câu tiểu tiệt, nếu như làm việc gì mà không quyết đoán, nhút nhát, thiếu đầu thiếu đuôi, như vậy thì không làm được trò trống gì hết!")
	else
		Skill150Dialog("Võ công vốn không không có chính tà, chỉ có mạnh yếu, chuyện giang hồ, năng già=3 vị chi, thiên hạ chi thế, cường giả chưởng chi.")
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
	G_TASK:OnMessage("Thiên Nhẫn", tbDailog, "DialogWithNpc")
	tbDailog:Show()
end

function yes()
	Talk(1,"","<color=Red>Thiết Tháp ở Biện Kinh<color> giam <color=Red>Phụng Hấp Như<color> có <color=Red>ba cơ quan<color>, mở được tất cả mới có thể cứu được Phụng Hấp Như, hãy nhớ bằng bất cứ giá nào, cũng không thể để Phụng Hấp Như rơi vào tay quân Tống!")
	SetTask(4, 50*256+20)
	Msg2Player("Gặp được Tả Hộ pháp Đoan Mộc Duệ, nhận nhiệm vụ cứu người, đến Biện Kinh Thiết Tháp cứu tinh đàn chủ Phụng Hấp Như đang bị Tống quân giam giữ.")
	AddNote("Gặp được Tả Hộ pháp Đoan Mộc Duệ, nhận nhiệm vụ cứu người, đến Biện Kinh Thiết Tháp cứu tinh đàn chủ Phụng Hấp Như đang bị Tống quân giam giữ.")
end;

function no()
	Talk(1,"","Ngươi vốn là Chưởng Kỳ Sứ của bổn giáo, một việc nhỏ thế này làm cũng không xong, còn làm được gì nữa?")
end;

function L50_prise()
	Talk(1,"","Ngươi tuy là đệ tử mới nhưng có thể đảm đương việc hệ trọng, bổn giáo rất cần những người đắc lực như ngươi, ta sẽ nói với Giáo chủ để sắc phong cho ngươi.")
	SetRank(60)
	SetTask(4, 60*256)
	SetTask(21,0)		--用完后就将辅助变量清零，便于今后重复利用
--	AddMagic(143)
	add_tr(60)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn đã được sắc phong làm Hộ Giáo Sứ của Thiên Nhẫn Giáo! Học được võ công Lịch Ma Đoạt Hồn.")
	AddNote("Về Thiên Nhẫn Giáo đến gặp Tả Hộ pháp Đoan Mộc Duệ phục mệnh, hoàn thành nhiệm vụ cứu người. Thăng chức làm Hộ Giáo Sứ.")
end;

function Uworld123_step4a()
	DelItem(377)
	if (HaveMagic(339) == -1) then		-- 必须没有技能的才给技能
		AddMagic(339,1)
	end
	if (HaveMagic(302) == -1) then		-- 必须没有技能的才给技能
		AddMagic(302,1)
	end
	if (HaveMagic(342) == -1) then		-- 必须没有技能的才给技能
		AddMagic(342,1)
	end
	if (HaveMagic(351) == -1) then		-- 必须没有技能的才给技能
		AddMagic(351)
	end
	CheckIsCanGet150SkillTask()
	Msg2Player("Bạn học được Nhiếp Hồn Nguyệt ảnh, Bạo Vũ Lê Hoa, Cửu Cung Phi Tinh, Loạn Hoàn Kích!")
	Msg2Player("Đoan Mộc Duệ tiếp tục mời bạn về báo tin cho Đường Bất Nhiễm.")
	SetTask(123,75)
	Talk(2,"","Nhờ ngươi thay ta chuyển lời cho Bất Nhiễm Công Tử, nói Đoan Mộc Duệ ta quyết không làm ngài thất vọng. ","Được! Tại hạ cũng xin đa tạ tiền bối vừa rồi đã chỉ dạy. ")
end

function Uworld123_step4b()
	DelItem(377)
	SetTask(123,70)
	Talk(1,"","Rất tốt! nhờ ngươi thay ta chuyển lời cho Bất Nhiễm Công Tử, nói Đoan Mộc Duệ ta quyết không làm ngài thất vọng. ")
	Msg2Player("Đoan Mộc Duệ tiếp tục mời bạn về báo tin cho Đường Bất Nhiễm.")
end
