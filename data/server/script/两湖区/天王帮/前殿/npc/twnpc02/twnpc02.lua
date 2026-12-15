--description: 天王帮前殿 王佐　天王10级任务
--author: yuanlan	
--date: 2003/4/24
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-16)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_tw = GetTask(3);
	if (GetSeries() == 0) and (GetFaction() == "tianwang") then
		if (UTask_tw == 10*256) and (GetLevel() >= 10) then
			Say("Ngươi mới gia nhập bổn bang? Muốn trở thành Thị Vệ trưởng, cần phải đến <color=Red>Thiên Vương đảo Sơn động<color> lấy về <color=Red>3 viên Kê Huyết Thạch<color>. Ngươi có gan làm không?", 2, "Đương nhiên dám. /L10_get_yes", "Tại hạ muốn tập luyện thêm một thời gian nữa /L10_get_no")
		elseif (UTask_tw == 10*256+20) and (GetItemCount(91) >= 3 ) then				--鸡血石数目至少为3
			L10_prise()
		elseif (UTask_tw > 10*256) and (UTask_tw < 10*256+50) then					--已经接到10级任务，尚未完成
			Talk(1,"","Đến <color=Red>Thiên Vương đảo Sơn động<color> lấy về <color=Red>3 viên Kê Huyết Thạch<color> rồi hẵng tính!")
		else					--已经完成10级任务，尚未出师（缺省对话）
			Talk(1,"","Huynh đệ bổn môn đều là những huynh đệ có hoài bão lớn, lão phu ghét nhất là những loại trộm gà sờ chó ")
		end
	elseif (UTask_tw >= 70*256) then							--已经出师
		Talk(1,"","Nam tử hán đại trượng phu, đã ra hành tẩu giang hồ cần phải đỉnh thiên lập địa, nếu như ngươi làm chuyện gì trái với đạo nghĩa giang hồ lão phu nhất định sẽ không tha cho ngươi đâu")
	else
		Talk(1,"","Lão phu xem bang chủ giống như con gái ruột của mình, bất luận xảy ra chuyện gì lão phu cũng đều dốc hết lực để bảo vệ cô ta")
	end
end;

function L10_get_yes()
	Talk(1,"","Rất tốt! Vậy mới là nam tử hán! Đến <color=Red>Thiên Vương đảo Sơn động<color> lấy về <color=Red>3 viên Kê Huyết Thạch<color> rồi hẵng tính!")
	SetTask(3, 10*256+20)
	AddNote("Tại tiền điện Thiên Vương bang (201, 198) gặp Vương Hựu, tiếp nhận <color=red>nhiệm vụ Kê Huyết Thạch<color>, đi đến Đảo sơn Động tìm 3 viên Kê Huyết Thạch ")
	Msg2Player("Tại tiền điện Thiên Vương bang gặp Vương Hựu, tiếp nhận nhiệm vụ Kê Huyết Thạch đi đến Đảo sơn động tìm 3 viên Kê Huyết Thạch. ")
end;

function L10_get_no()
end;

function L10_prise()
	Talk(1,"","Làm rất tốt! Lão phu sẽ phong cho ngươi làm Thị Vệ trưởng! Sau này có rất nhiều thử thách đang chờ, ngươi cần phải tiếp tục cố gắng")
	for i = 1, (GetItemCount(91)) do DelItem(91) end
	SetTask(3, 20*256)
	SetRank(44)
	add_tw(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
--	AddMagic(26)
--	AddMagic(23)
--	AddMagic(24)
	Msg2Player("Chúc mừng Bạn! Đã được phong làm trưởng thị. Học được: Thiên Vương Chùy Pháp, Thiên Vương Thương Pháp, Thiên Vương Đao Pháp. ")
	AddNote("Quay lại tiền điện, mang 3 viên Kê Huyết Thạch giao cho Vương Hựu, hoàn thành nhiệm vụ Kê Huyết Thạch, được phong làm Trưởng thị vệ. ")
end;
