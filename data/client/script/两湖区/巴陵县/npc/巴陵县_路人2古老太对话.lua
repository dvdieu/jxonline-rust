--两湖区 巴陵县 路人2古老太对话
--巴陵县新手任务：古老太的宝贝
--suyu
-- Update: Dan_Deng(2003-08-09)

function main(sel)
	UTask_world19 = GetTask(47);
	if ((UTask_world19 == 0) and (GetLevel() >= 6)) then		-- 任务启动
		Say("Con trai lão đi đánh cá 3 ngày không thấy về. Lão già rồi, không thể đi tìm được. Cháu có thể giúp lão ra hồ tìm nó được không?",2,"Giúp /yes","Không giúp /no")
	elseif(UTask_world19 == 1) then
		if(HaveItem(182) == 1) then
			Talk(2, "", "Đây chẳng phải là ngọc bội của con lão? Lẽ nào…lẽ nào… huhuhu..., con của lão chết thảm quá, thử hỏi một bà già như lão sẽ sống sao đây……", "Cảm ơn cháu đã giúp lão tìm được miếng ngọc bội này, nhìn nó ta có cảm giác con trai ta đang ở bên cạnh! Bức thư pháp này là của gia truyền, lão thì một chữ cũng không biết, thôi thì tặng cháu vậy. Huhuhu……")
			DelItem(182)
			AddEventItem(183)
			SetTask(47, 2)
			AddNote("Đem miếng Ngọc Bội đưa cho Cổ Lão Thái. ")
			Msg2Player("Đem miếng Ngọc Bội đưa cho Cổ Lão Thái. ")
			AddRepute(4)		-- 加声望6点
			Msg2Player("Thanh thế giang hồ của bạn tăng 4 điểm ")
		else
			Talk(1,"","Bến đò ở phía Đông thị trấn, các ngư dân thường cập thuyền ở đó, nếu chấu thấy nó thì nói với nó ta ở nhà rất mong nó về! Khụ….khụ…")
		end
	else				-- 非任务对话
		if (random(0,1) == 0) then
			Talk(1,"","Các ngư dân thật là khổ! Ta có hai đứa con đi đánh cá trên hồ đều bị sóng lớn dìm chết. ")
		else
			Talk(1,"","Đến người đánh cá cũng không có cá mà ăn, không đánh cá thì ngay cả đến cơm ăn cũng không có!")
		end
	end
end;

function yes()
	Talk(1,"","Cháu thấy đấy! Ta đã già cả rồi, quên nói cho chấu biết con ta hình dáng thế nào,khụ khụ……trên cổ nó có đeo một miếng ngọc bội, rất dễ nhận ra. ")
	SetTask(47, 1)
	AddNote("Tiếp nhận nhiệm vụ: Con trai của Cổ Lão Thái đi đánh cá 3 ngày không về, giúp bà lão ra bến tàu tìm cậu ta. ")
	Msg2Player("Tiếp nhận nhiệm vụ: Con trai của Cổ Lão Thái đi đánh cá 3 ngày không về, giúp bà lão ra bến tàu tìm cậu ta. ")
end;

function no()
	Talk(1,"","Thật là làm phiền cháu quá. ")
end;
