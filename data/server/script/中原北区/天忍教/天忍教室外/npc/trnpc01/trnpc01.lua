--description: 天忍教弟子　禹王剑任务（天忍记名弟子任务）
--author: yuanlan	
--date: 2003/5/17
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-14)

Include("\\script\\global\\repute_head.lua")

function main()
	UTask_tr = GetTask(4)
	UTask_gb = GetTask(8)
	UTask_world30 = GetByte(GetTask(30),1)
	if (UTask_world30 == 0) and (GetLevel() >= 10) and (GetFaction() ~= "tianren") then		-- 任务启动（要求10级以上）
--		DelItem(50)						--防止重接任务后，玩家捡起任务道具
		Say("Trên <color=Red>Hoa Sơn<color> có giấu một thanh <color=Red>Vũ Vương Kiếm<color>, ai lấy được thanh kiếm ấy cho bổn giáo sẽ được trọng thưởng!", 2, "Đi lấy Thanh kiếm /get_yes", "Không thích lắm!/get_no")
	elseif ((UTask_world30 == 5) and (HaveItem(50) == 1)) then					--有禹王剑
		world30_prise()
	elseif ((UTask_world30 > 0) and (UTask_world30 < 10)) then
		Talk(1,"","<color=Red>Vũ Vương Kiếm<color> được giấu trên <color=Red>Hoa Sơn<color>, từ đây đến Hoa Sơn xa xôi hiểm trở, ngươi phải cẩn thận!")
	elseif (UTask_world30 == 10) then		-- 以前完成任务的人转换变量值
		Utask_world30 = SetByte(GetTask(30),1,127)
		SetTask(30,Uworld30)
		if (GetFaction() == "tianren") then
			Talk(1,"","Công lao ngươi tìm được Vũ Vương Kiếm, bổn giáo sẽ ghi nhớ, sẽ không bạc đãi ngươi!")
		else
			Talk(1,"","Vì công lao ngươi lập cho bổn giáo, bổn giáo nhận ngươi làm đệ tử!")
		end
	elseif (UTask_tr == 70*256) and (GetFaction() ~= "tianren") then							--已经出师
		Talk(1,"","Ngươi muốn đi về phương Nam à? Cao thủ võ lâm Trung Nguyên nhiều vô số, hãy suy nghĩ kỹ trước khi đi.")
	else
		Talk(1,"","Ngươi biết không? Phong Đường Đường Chủ chính là Thất công chúa của đương kim Hoàng đế Đại Kim, chẳng những xinh đẹp mà võ nghệ cũng cao cường.")
	end
end;

function get_yes()
	Talk(1,"","Từ đây đến Hoa Sơn xa xôi hiểm trở, ngươi có thể đến <color=Red>Biện Kinh<color>, đi xa phu đến <color=Red>Phượng Tường<color>gần Hoa Sơn, cũng có thể nhờ <color=Red>Nhật Nguyệt Đàn Chủ Chủ Ô Hợp Tát<color> của bổn giáo đưa ngươi đi.")
	SetTask(30, SetByte(GetTask(30),1,5))
	AddNote("Nhận nhiệm vụ: Đi Hoa sơn tìm Vũ Vương Kiếm. ")
	Msg2Player("Nhận nhiệm vụ: Đi Hoa sơn tìm Vũ Vương Kiếm. ")
end;

function get_no()
	Talk(1,"","Lúc nào cũng có người muốn lấy Vũ Vương Kiếm để được trọng thưởng.")
end;

function world30_prise()
	DelItem(50)
	i = ReturnRepute(15,19,6)		-- 缺省声望15，最大无损耗等级19级，每级递减6%
	Uworld30 = SetByte(GetTask(30),1,127)
	AddRepute(i)
	SetTask(30,Uworld30)
	Earn(500)
	Talk(1,"","Vì công lao ngươi lập cho bổn giáo, bổn giáo nhận ngươi làm đệ tử!")
	AddNote("Quay lại Thiên Nhẫn Giáo, đưa Vũ Vương Kiếm cho Thiên Nhẫn Tử Sĩ, trở thành đệ tử, được thưởng 500 lượng. ")
	Msg2Player("Quay lại Thiên Nhẫn Giáo, đưa Vũ Vương Kiếm cho Thiên Nhẫn Tử Sĩ, hoàn thành nhiệm vụ. Tở thành đệ tử của Thiên Nhẫn Giáo, được thưởng 500 lượng, danh vọng đươc nâng cao. "..i.."điểm.")
end;

function enroll_prise()
	SetFaction("tianren")    				--玩家加入天忍教
	SetCamp(2)
	SetCurCamp(2)
	AddMagic(135)
	SetRank(55)						--设置称号
	SetRevPos(49, 28)  					--设置重生点
	SetTask(4, 10*256)
	Msg2Player("Hoan nghênh gia nhập Thiên Nhẫn Giáo, trở thành Sát Thủ, học được võ công Tàn Dương Như Huyết. ")
	AddNote("Gia nhập Thiên Nhẫn Giáo, trở thành Sát Thủ, học được võ công Tàn Dương Như Huyết. ")
end;

function enroll_no()
end;
