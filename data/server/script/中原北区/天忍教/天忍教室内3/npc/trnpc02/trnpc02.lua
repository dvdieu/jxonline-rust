--description: 天忍教火堂堂主
--author: yuanlan	
--date: 2003/5/18
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-14)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_tr = GetTask(4);
	if (GetSeries() == 3) and (GetFaction() == "tianren") then
		if (UTask_tr == 10*256) and (GetLevel() >= 10) then
			Say("Tại tầng hai của bổn giáo, ở <color=Red>Thất Sát Động<color> có giam <color=Red>bảy tên tử tù<color>, bọn chúng đều là những kẻ phản bội bổn giáo, nếu ngươi có thể đánh bại ba tên trong số bọn chúng, lấy được <color=Red>mảnh Thất Sát lệnh bài<color>, là có thể thăng lên cấp Vô ảnh Sát Thủ của bổn giáo, ngươi có muốn vào trong Thất Sát Động không?", 2, "Xông vào Thất Sát động /L10_get_yes", "Tạm thời chưa vào /L10_get_no")
--		elseif (UTask_tr == 10*256+50) and (HaveItem(51) == 1) and  HaveItem(52) == 1 and HaveItem(53) == 1 and HaveItem(54) == 1 and HaveItem(55) == 1 and HaveItem(56) == 1 and (HaveItem(57) == 1) then
		elseif (UTask_tr == 10*256+50) then		-- 修改任务完成条件（2003-09-27）
			i = check_token()
			if (i >= 3) then
				Talk(1,"L10_prise","Rất tốt! vào Thất Sát Động hạ đủ số người mới có thể trở ra, ngược lại ngươi có chuyện gì thì tự mình xử lý!")
			else
				Talk(1,"","Thế nào? Một cuộc khảo nghiệm nhỏ như thế mà ngươi cũng làm không xong ư?")
			end
		elseif (UTask_tr < 20*256) then								--尚未接10级任务
			Talk(1,"","Đừng nghĩ gia nhập bổn giáo sẽ ăn không ngồi rồi, bổn giáo không chứa chấp những người thừa thãi đâu!")
		else
			Talk(1,"","Ngươi mới gia nhập bổn giáo, người mạnh còn có người mạnh hơn, ngươi phải cẩn thận đấy!")
		end
	else
		Talk(1,"","Chỉ có kẻ mạnh mới có thể sinh tồn trên thế gian, kẻ mạnh thắng kẻ yếu, những người tu luyện chưa tới thì sẽ bị kẻ khác tiêu diệt, âu cũng là do tự chuốc lấy, đừng nên oán trách người khác.")
	end
end;

function L10_get_yes()
	Talk(1,"","<color=Red>Thất Sát lệnh bài<color> có tất cả bảy mảnh, phân ra trên người <color=Red>bảy tên tử tù<color>, ngươi chỉ cần lấy 3 mảnh là được.")
	SetTask(4, 10*256+50)
	AddNote("Nhận nhiệm vụ Thất Sát động của Vào Thất Sát động lấy ba mảnh Thất Sát lệnh bài. ")
	Msg2Player("Nhận nhiệm vụ Thất Sát động của Vào Thất Sát động lấy ba mảnh Thất Sát lệnh bài. ")
end;

function L10_get_no()
	Talk(1,"","Khi đã làm xong rồi hãy quay lại tìm ta!")
end;

function L10_prise()
	SetTask(4, 20*256)
	SetRank(56)
--	AddMagic(132)
--	AddMagic(131)
--	AddMagic(136)
	add_tr(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Bạn được phong là Vô ảnh Sát Thủ! Học được Thiên Nhẫn Mâu Pháp, Thiên Nhẫn Đao pháp, Hỏa Phần Liên Hoa. ")
	AddNote("Đưa các mảnh Thất Sát lệnh bài cho Đường chủ Ngột Ngạo, hoàn thành nhiệm vụ Thất Sát động, thăng cấp Vô ảnh Sát Thủ. ")
end;

function check_token()
	i = 0
	if (HaveItem(51) == 1) then
		i = i + 1
		DelItem(51)
	end
	if (HaveItem(52) == 1) then
		i = i + 1
		DelItem(52)
	end
	if (HaveItem(53) == 1) then
		i = i + 1
		DelItem(53)
	end
	if (HaveItem(54) == 1) then
		i = i + 1
		DelItem(54)
	end
	if (HaveItem(55) == 1) then
		i = i + 1
		DelItem(55)
	end
	if (HaveItem(56) == 1) then
		i = i + 1
		DelItem(56)
	end
	if (HaveItem(57) == 1) then
		i = i + 1
		DelItem(57)
	end
	return i
end;
