--中原北区 朱仙镇 路人酒店掌柜的对话
--朱仙镇新手任务: 找手环
--by Dan_Deng(2003-07-21)

--使用变量: UTask_world40,GetTask(68)

function main()
	UTask_world40 = GetTask(68)
	if ((UTask_world40 == 3) or (UTask_world40 == 4)) then
		Talk(1,"sele_buy","Có đậu hũ Ngũ Hương không?")
	else
		i = random(0,1)
		if (i==0) then
			Talk(1,"","Đệ nhất đặc sản ở Chu Tiên trấn này chính là đậu hũ Ngũ Hương của tiểu quán.")
		else
			Talk(1,"","Mời khách quan vào trong.")
		end
	end
end;

function sele_buy()
	Say("Đây là đặc sản ở Chu Tiên trấn, đương nhiên là có nhưng giá hơi mắc,100 lượng bạc.",2,"Mua/yes","Đắt quá. /no")
end;

function yes()
	if(GetCash() >= 100)then
		Talk(1,"","Được! Một phần đậu hũ Ngũ Hương!")
		Pay(100);
		AddEventItem(187);
		Msg2Player("Bạn nhận được một phần đậu phụ Ngũ Hương ");
		AddNote("Mua được một phần đậu phụ Ngũ Hương ")
--		SetTask(68,4);
	else
		Talk(1,"","Bổn quán không mua bán lỗ vốn đâu, khi nào đủ tiền hãy quay lại.")
	end
end;

function no()
end;
