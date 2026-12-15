-- 昆仑 弟子 玉衡子 50级任务
-- by：Dan_Deng(2003-07-31)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_kl = GetTask(9);
	if (GetSeries() == 4) and (GetFaction() == "kunlun") then
		if ((UTask_kl >= 50*256+64) and (UTask_kl < 60*256) and (HaveItem(10) == 1)) then		--50级任务完成
			L50_prise()
		elseif ((UTask_kl == 50*256) and (GetLevel() >= 50)) then		--50级任务
			Say("Phía sau núi Côn Lôn có một huyệt động, bên trong có giam một quái nhân. Tên quái nhân này luôn miệng nói rằng hắn sẽ san bằng Côn Lôn phái này, kết quả là bị Chưởng Môn đánh bại, nhốt vào trong động. Bổn phái có một quy luật đệ tử nào được thăng cấp 50 ắt sẽ đánh bại được hắn, nhưng phải lấy được tóc của hắn để chứng minh ",2,"Xin cho đệ tử đi thử xem /L50_get_yes","Đệ tử võ nghệ chưa cao, e rằng không thắng nổi /L50_get_no")
		else
			Talk(1,"","Ngươi hãy phát huy những sở trường của mình, tùy cơ ứng biến!")
		end
	else
		Talk(1,"","Ta đây xem trọng nhất là tình bạn, người nhân từ thì vô địch mà. Ha! Ha! Ha!")
	end
end;

function L50_get_yes()
	Talk(1,"","Có chí khí, thế thì ta sẽ cho ngươi cơ hội này!")
	SetTask(9,50*256+64)
	AddNote("Nhận được nhiệm vụ cấp 50 của Côn Lôn phái: Đánh bại Băng Huyện Quái Nhân, đồng thời bứt lấy 1 túm tóc làm bằng chứng. ")
	Msg2Player("Nhận được nhiệm vụ cấp 50 của Côn Lôn phái: Đánh bại Băng Huyện Quái Nhân, đồng thời bứt lấy 1 túm tóc làm bằng chứng. ")
end;

function L50_get_no()
end;

function L50_prise()
	Talk(2,"","Hộ pháp! Đệ tử may mắn không bỏ mạng!","Được lắm! Ngươi được thăng tiến trở thành Thụ Phù Thiên tướng. Hãy nhớ kỹ! Chỉ cần trung thành với ta, có bất cứ ích lợi gì ta đều không quên ngươi!")
	DelItem(10)
	SetTask(9,60*256)
	SetRank(24)
--	AddMagic(176)
--	AddMagic(90)
	add_kl(60)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng Bạn! Đã trở thành Thụ Phù Thiên tướng! Học được Cuồng Phong Sậu Điện, Mê Tung ảo ảnh ")
	AddNote("Lấy được tóc của Băng Huyệt quái nhân, hoàn thành nhiệm vụ cấp 50 của Côn Lôn phái. Được phong Thụ Phù Thiên Tướng. ")
end;
