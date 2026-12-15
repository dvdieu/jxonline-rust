-- 昆仑 弟子 青莲子 40级任务
-- by：Dan_Deng(2003-07-30)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_kl = GetTask(9);
	if (GetSeries() == 4) and (GetFaction() == "kunlun") then
		if ((UTask_kl == 40*256+20) and (HaveItem(9) == 1)) then		--40级任务完成
			Talk(2,"L40_prise","Hộ pháp! Đây có phải là Huyết Hồn Thần Kiếm","Hảo kiếm! Thật là hảo kiếm! Ha! Ha! Ha! Bổn tọa đã không nhìn lầm người, ngươi đúng là có tài! Được! Bổn tọa sẽ thăng ngươi thành đại đệ tử cấp 40!")
		elseif (UTask_kl == 40*256) and (GetLevel() >= 40) then		--40级任务
			Say("Núi Côn Lôn về phía bắc có đỉnh Kiến Tính phong, truyền thuyết trên đỉnh cất giấu 1 thanh tuyệt thế hảo kiếm Huyết Hồn Thần Kiếm, rất nhiều người vì muốn đạt được thanh kiếm này mà đã bỏ mạng hoàng tuyền, ngươicó gan đi đoạt lấy thanh bảo kiếm này không?",2,"Đệ tử chấp nhận thử 1 phen. /L40_get_yes","Đệ tử võ công yếu kém, sợ không làm nổi chuyện này /L40_get_no")
		elseif (UTask_kl >= 50*256) then
			Talk(1,"","Bảo kiếm đến tay, trước hết là trừ khử lão sư huynh đáng ghét, sau đó là tiêu diệt tên sư đệ hay cản trở. chỉ cần đợi 1 cơ hội..Ha! Ha! Ha! ")
		else
			Talk(1,"","Chỉ cần Huyết Hồn Thần Kiếm đến tay, ta sẽ có thể....Ha! Ha! Ha! ")
		end
	else
		Talk(1,"","Côn Lôn phái chúng ta rất đoàn kết thương yêu nhau. Đặc biệt là ta và chưởng môn Tuyền Cơ Tử, Ngọc Hoành Tử")
	end
end;

function L40_get_yes()
	Talk(1,"","Chỉ cần lấy được Huyết Hồn Thần Kiếm, ta sẽ thăng cấp ngươi thành đệ tử cấp 40!")
	SetTask(9,40*256+10)
	AddNote("Nhận nhiệm vụ cấp 40 Côn Lôn phái: Tại đỉnh Kiến Tính đoạt lấy thanh Huyết Hồn bảo kiếm. ")
	Msg2Player("Nhận nhiệm vụ cấp 40 Côn Lôn phái: Tại đỉnh Kiến Tính đoạt lấy thanh Huyết Hồn bảo kiếm. ")
end;

function L40_get_no()
end;

function L40_prise()
	Talk(1,"","Đa tạ Hộ pháp! ")
	DelItem(9)
	SetTask(9,50*256)
	SetRank(23)
--	AddMagic(175)
--	AddMagic(181)
	add_kl(50)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng Bạn! Đã được thăng cấp thành Côn Lôn phái Thái Vi Hộ Pháp! Học được võ công Khi Hàn Ngạo Tuyết, Khí Tâm phù ")
	AddNote("Đoạt được Huyết Hồn Thần Kiếm, hoàn thành nhiệm vụ cấp 40 của Côn Lôn phái, thăng tiến thành Thái Vi Hộ Pháp. ")
end;
