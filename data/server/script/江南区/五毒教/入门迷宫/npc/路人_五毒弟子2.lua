-- 五毒 路人NPC 五毒弟子2 入门任务（完成）
-- by：Dan_Deng(2003-08-05)

Include("\\script\\global\\repute_head.lua")

function main()
	Uworld37 = GetByte(GetTask(37),2)
	if (Uworld37 == 10) then		-- 入门任务完成
		if (HaveItem(227) == 1) and (HaveItem(223) == 1) and (HaveItem(224) == 1) and (HaveItem(225) == 1) and (HaveItem(226) == 1) then
			enroll_prise()
		else
			Talk(1,"","Thời gian luyện công vẫn chưa đủ, tại sao ngươi lại ra đây?")
		end
	else							-- 常规对话
		Talk(1,"","Trong động Ngũ Độc rất nguy hiểm, ngươi chớ có đi lại lung tung ")
	end
end;

function enroll_prise()
	Talk(1,"","Năm Khổng tước vũ đã gom đủ. Hay lắm! Vậy là ngươi đã chính thức trở thành đệ tử ký danh của bổn môn rồi")
	DelItem(227)
	DelItem(223)
	DelItem(224)
	DelItem(225)
	DelItem(226)
	i = ReturnRepute(25,29,5)		-- 缺省声望，最大无损耗等级，每级递减
	AddRepute(i)
	Uworld37 = SetByte(GetTask(37),2,127)
	SetTask(37,Uworld37)
	AddNote("Hoàn thành nhiệm vụ luyện công ở Ngũ Độc động, Chính thức trở thành <color=red>Ký Danh đệ tử<color> của bổn môn. ")
	Msg2Player("Hoàn thành nhiệm vụ luyện công ở Ngũ Độc động, Chính thức trở thành Ký Danh đệ tử của bổn môn. ")
end;
