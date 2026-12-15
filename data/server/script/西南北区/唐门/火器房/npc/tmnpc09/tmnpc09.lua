--description: 唐门唐云 30级任务 
--author: yuanlan	
--date: 2003/3/11
-- Update: Dan_Deng(2003-08-13)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_tm = GetTask(2);
	if (GetFaction() == "tangmen") and (GetSeries() == 1) then
		if ((UTask_tm >= 30*256+50) and (UTask_tm <= 30*256+60) and (HaveItem(42) == 1)) then		--30级任务
			L30_prise()
		elseif (UTask_tm >= 40*256) and (GetFaction() == "tangmen") then					--已经完成30级任务，尚未出师
			Talk(1,"","Ngươi đã giúp ta báo mối thù này, ngươi cần gì? Ta nhất định giúp ngươi!")
		else								--没有完成30级任务（缺省对话）
			Talk(1,"","Tiểu Xuyên, đứa con tội nghiệp của ta.Thù hận nàyngày nào chưa trả, ta chết không nhắm mắt!")
		end
	elseif (UTask_tm >= 70*256) then							--已经出师
		Talk(1,"","Giang hồ hiểm ác, một mình hành hiệp giang hồ phải hết sức cẩn thận! ")
	else
		Talk(1,"","Bình sinh ta vốn thù hận bọn thổ phỉ giết người cướp bóc!")
	end
end;

function L30_prise()
	Talk(2, "", "Đường Vân sư thúc, tại hạ đã tìm được những tên Thổ Phỉ báo thù cho ông và đoạt về 'Hỏa Khí Phổ'. Chỉ cần ông giao cho Chưởng môn sẽ không phải chịu hình phạt nữa!", "Ta luôn đợi đến ngày này. Ngươi nói xem ngươi cần gì? Ta sẽ đáp ứng!")
	DelItem(42)
	SetRank(28)
	SetTask(2, 40*256)
--	AddMagic(50)
--	AddMagic(54)
--	AddMagic(47)
--	AddMagic(343)
	add_tm(40)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Bạn đã được thăng làm Đường Môn Giới Tiền Hộ Vệ, học được: Truy Tâm Tiễn, Mạn Thiên Hoa Vũ, Xuyên Tâm Thích. ")
	AddNote("Về đến Hỏa Khí phòng, giao Hoả Khí Phổ cho Đường Vân, hoàn thành nhiệm vụ Hoả Khí Phổ, thăng là: Giới Tiền Hộ Vệ. ")
end;
