--description: 唐门唐闲 50级任务 
--author: yuanlan	
--date: 2003/3/12
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-13)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_tm = GetTask(2)
	if (GetFaction() == "tangmen") and (GetSeries() == 1) then
		if (UTask_tm == 50*256) and (GetLevel() >= 50) then		--50级任务启动
			Talk(3, "L50_step0", "Vậy thế nào mới là tốt!", "Đường Nhàn sư thúc có chuyện gì vậy?", "Ngươi không biết à! Bổn Đường nổi tiếng có <color=Red>1 bộ<color>'ám Khí Phổ', chia thành 2 quyển, bên trên có ghi rõ cách chế tạo và cách dùng tất cả ám khí của bổn môn. Đây là bí kiếp bổn môn không bao giờ truyền ra ngoài. Bí kiếp do ta giữ, để an toàn, ta đặt trong 2 hộp sắt, nhưng đến hôm nay ta mới phát hiện hộp sắt đã bị kẻ gian đánh tráo thành 1 quyển Vô Tự Thiên Thư. Bí kiếp bị thất lạc, thật là chuyện lớn rồi!")
		elseif (UTask_tm == 50*256+80) then
			if ( HaveItem(48) == 1) then					--有暗器谱
				Talk(2, "L50_prise", "Đường Nhàn sư thúc, hóa ra người trộm 'ám khí phổ' là Tam sư huynh Đường Hòa. Taị hạ đã đoạt bí kiếp trở về, huynh xem có phải không?", "Đúng rồi! Đây chính là quyển 'ám khí phổ' bị mất, ngươi đã hóa giải được một trận đại họa cho bổn Đường. Công lao của ngươi thật lớn!")
			else									--丢失处理
				Talk(1,"","Tuy đã tìm ra phản đồ Đường Hòa, nhưng chưa tìm ám khí phổ về là chưa được đâu!")
			end
		elseif (UTask_tm > 50*256) and (UTask_tm < 60*256) then					--尚未完成50级任务
			Talk(1,"","Đường Nhàn:Bí kiếp bị cướp thật không phải chuyện đùa. Không những lão phu mang trách nhiệm nặng nề mà còn gây hại cho người vô tội!")
		elseif (UTask_tm >= 60*256) then					--已经完成50级任务，尚未出师
			Talk(1,"","May mà có ngươi hóa giải được đại họa, nếu không thì hậu quả khôn lường!")
		else
			Talk(1,"","Công phu ám khí, ngươi có chỗ nào không hiểu cứ đến hỏi lão phu!")
		end
	elseif (UTask_tm >= 70*256) then							--已经出师
		Talk(1,"","Trên giang hồ, đao thương dễ tránh né nhưng ám tiễn khó phòng.")
	else											-- 缺省对话
		Talk(1,"","Công phu ám khí trong thiên hạ, nếu ta không đứng đầu thiên hạ thì còn ai nữa! Ngươi phục không?")
	end
end;

function L50_step0()
	Talk(2,"L50_get","Bổn môn canh phòng nghiêm ngặt, người ngoài không cách nào biết được bí kiếp giấu ở đâu, có muốn trộm cũng không trộm được. Vì thế người trộm bí kiếp xuất quỷ nhập thần cách mấy, nhất định cũng có thể tiếp cận được kẻ trộm. Ta nghi rằng có nội gian, nhưng chuyện này liên lụy quá lớn, nếu báo lên chưởng môn sẽ gây nên chuyện tày đình! Ta chỉ hy vọng mau sớm tìm ra kẻ trộm, sẽ dần dần che lấp đi chuyện này!", "Bí kiếp bị mất khi nào?")
end;

function L50_get()
	Say("Dựa theo suy đoán, bí kiếp bị mất trộm hôm qua!", 2, "Giúp tìm bí kiếp /L50_get_yes", "Không đủ khả năng /L50_get_no")
end;

function L50_get_yes()
	Talk(1,"","Tại hạ đi hỏi thăm <color=Red>người khác<color>, nói không chừng sẽ tìm ra đầu mối!")
	SetTask(2, 50*256+20)
	AddNote("Gặp Đường Nhàn tại ám khí phòng (504, 317) , nhận <color=red>nhiệm vụ tìm ám Khí Phổ<color> ")
	Msg2Player("Nhận nhiệm vụ ám Khí Phổ. Đi tìm ám Khí Phổ bị đánh cắp. ")
end;

function L50_get_no()
end;

function L50_prise()
	DelItem(48)
	SetRank(30)
	SetTask(2, 60*256)
--	AddMagic(349)
	add_tm(60)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Giao ám Khí Phổ cho Đường Nhàn, thăng làm Đường Môn Tứ Lão Môn Nhân! Học được Lôi Kích Thuật. ")
	AddNote("Giao ám Khí Phổ cho Đường Nhàn, nhiệm vụ hoàn thành, thăng là: Tứ Lão Môn Nhân. ")
end;
