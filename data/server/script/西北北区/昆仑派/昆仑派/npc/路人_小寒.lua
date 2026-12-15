-- 昆仑 弟子 丫环 10级任务
-- by：Dan_Deng(2003-07-30)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_kl = GetTask(9);
	if (GetSeries() == 4) and (GetFaction() == "kunlun") then
		if (UTask_kl == 10*256+10) then		--10级任务进行中
			if (HaveItem(112)==1) and (HaveItem(113)==1) and (HaveItem(114)==1) and (HaveItem(115)==1) and (HaveItem(116)==1) then
				L10_prise()
			else
				Talk(1,"","Thuốc đã được hái đủ chưa?")
			end
		elseif ((UTask_kl == 10*256) and (GetLevel() >= 10)) then		--10级任务
			Say("Tiểu thư của chúng ta từ bé đã mang nhiều bệnh, mỗi ngày đều phải uống 1 chén linh chi bách thảo mỹ vi sinh. Loại dược thảo này ngày hôm qua đã hết, lại đúng vào lúc ngay tên dược đồng chuyên phụ trách hái thuốc ngã bệnh, bây giờ phải làm sao đây?",2,"Giúp đi hái thuốc /L10_get_yes","Lực bất tòng tâm /L10_get_no")
		else
			Talk(1,"","Thể chất của tiểu thư vẫn yếu đuối như vậy, phải làm sao đây?")
		end
	else
		Talk(1,"","Trong Côn Lôn phái, nơi sạch sẽ nhất chínhh là phòng của tiểu thư chúng ta!")
	end
end;

function L10_get_yes()
	Talk(3,"L10_get_talk","Xin cô nương đừng lo lắng,ta sẽ đi hái thuốc về đây!","Thật không? Nếu thế thì quá tốt rồi!","Không biết cần những loại dược liệu nào?")
end

function L10_get_talk()
	Talk(1,"","Cần có: Tử Mục Túc, Địa Cẩm Thảo, Thiến Thảo, Hổ Nhĩ thảo và Linh Chi. Linh Chi là khó tìm nhất! Đi về hướng Đông Bắc của Long Môn trấn là Dược Vương Cốc. Trong đó có thể tìm được!")
	SetTask(9,10*256+10)
	AddNote("Đến Dược Vương Cốc tại phía đông bắc của Long Môn trấn để hái 5 loại dược liệu Tử Mục Túc, Địa Cẩm Thảo, Thiến Thảo, Hổ Nhĩ Thảo và Linh Chi. ")
	Msg2Player("Đến Dược Vương Cốc tại phía đông bắc của Long Môn trấn để hái 5 loại dược liệu Tử Mục Túc, Địa Cẩm Thảo, Thiến Thảo, Hổ Nhĩ Thảo và Linh Chi. ")
end;

function L10_get_no()
end;

function L10_prise()
	Talk(1,"","Ngươi thật giỏi! Ta sẽ nói tiểu thư đề bạt ngươi")
	DelItem(112)
	DelItem(113)
	DelItem(114)
	DelItem(115)
	DelItem(116)
	SetTask(9,20*256)
	SetRank(20)
--	AddMagic(167)
--	AddMagic(168)
--	AddMagic(392)
--	AddMagic(171)
	add_kl(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng Bạn! Đã trở thành Côn Lôn phái Phụng Kiếm đệ tử! Học được Côn Lôn Đao pháp, Côn Lôn kiếm pháp, Thích Phược Chú, bùa thanh Phong. ")
	AddNote("Hái thuốc về, gặp Tiểu Hàn phục mệnh, hoàn thành nhiệm vụ hái thuốc, thăng cấp thành Phụng kiếm đệ tử. ")
end;
