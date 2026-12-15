--description: 峨嵋派妙隐 
--author: yuanlan	
--date: 2003/3/4
--update: Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-12)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_em = GetTask(1)
--	player_Faction = GetFaction()
	if (GetSeries() == 2) and (GetFaction() == "emei") then
		if (UTask_em == 10*256) and (GetLevel() >= 10) then		--10级任务启动
			Talk(5,"L10_talk2", "Phật Tổ! Đệ tử có tội, xin hãy trừng phạt đệ tử, đừng giáng tội cho huynh ấy....", "Sư tỷ, xem tỷ đuộm nét u sầu, có chuyện gì không?", "Nói ra dài lắm -- Trước khi ta xuất gia đầu Phật, đã từng có một gia đình hạnh phúc ngập tràn. Nào ngờ cuộc chiến Tống Kim nổ ra, tướng công ta bị lôi ra chiến trường làm Tráng Đinh. Chàng ra đi nhiều năm nhưng không có tin tức gì!", "Về sau có tin chàng đã tử trận nơi chiến trường. Ta vô cùng đau khổ, xuống tóc làm ni cô, định sống cuộc sống đạm bạc trong quãng đời tàn. Nào ngờ, tướng công ta vẫn còn sống!", "Sau khi chàng trở về, đau khổ khẩn thiết mong ta hoàn tục. Nhưng, ta đã phát nguyện nương nhờ cửa Phật, sao có thể vì chuyện luyến ái hồng trần mà quay lưng lại với Phật Tổ? Ta thật có tội! ")
		elseif (UTask_em == 10*256+20) and (HaveItem(18) == 0) then			-- 铜镜丢了
			AddEventItem(18)
			Talk(1,"","ái da! Cái tên tiểu quỷ này, nửa mặt gương đồng ta chưa lấy đã chạy mất!")
			Msg2Player("Nhận được nửa mảnh gương đồng. ")
		elseif ((UTask_em == 10*256+60) and (HaveItem(20) == 1)) then					--得到修复好的完整铜镜
			Talk(2, "", "Sư tỷ, nhìn xem! Gương đồng đã sửa xong! Gương vỡ lại lành, nếu Phật Tổ biết tấm chân tình của phu phụ tỷ, nhất định sẽ không trách tỷ đâu!", "Đa tạ sư muội! Hãy giúp ta mang tấm gương đồng trao cho tướng công. Nhắn với chàng nếu bằng lòng đợi ta 3 năm. 3 năm sau ta nhất định trở về bên chàng. Trong 3 năm ta phải chuyên tâm tu hành để cầu xin Phật Tổ tha thứ.")
			SetTask(1,10*256+70)
			AddNote("Quay về Nga Mi nhận nhiệm vụ của Diệu ẩn phó thác, đem gương đồng trao cho tướng công bà ta. ")
			Msg2Player("Quay về Nga Mi nhận nhiệm vụ của Diệu ẩn phó thác, đem gương đồng trao cho tướng công bà ta. ")
		elseif ((UTask_em == 10*256+70) and (HaveItem(20) == 0)) then		-- 任务中，铜镜“又”丢了
			AddEventItem(20)
			Talk(1,"","Diệu ẩn:Tiểu quỷ à! Quên cầm gương đồng rồi!")
		elseif (UTask_em == 10*256+80) then
			Talk(2,"L10_prise","Gương đồng đã giao cho tướng công tỷ, đại ca nói sẽ mãi mãi đợi tỷ trở về!", "Sư muội! Ta thật không biết phải cảm ơn muội thế nào!")
		else   					--已经完成10级任务（缺省对话）
			Talk(1,"","Sư muội! Ta thật không biết phải cảm ơn muội thế nào!")
		end
	elseif (UTask_em >= 70*256) then								--已经出师
		Talk(1,"","Muội phải hạ sơn sao? Hãy chú ý bảo trọng.")
	else
		Talk(1,"","Phật Tổ! Đệ tử có tội, xin hãy trừng phạt đệ tử, đừng giáng tội cho huynh ấy....")
	end
end;

function L10_talk2()
	Talk(3,"L10_get","Sư tỷ! Đừng tự trách mình! Có trách hãy trách chuyện đời ngang trái, tạo hóa trêu người.", "Nếu ta không hoàn tục, chàng sẽ không chịu rời khỏi Nga Mi. Chàng nói ngày ngày sẽ đứng dưới núi đợi ta, mong ta hồi tâm chuyển ý. Ta phải làm sao đây? Lòng ta rối như tơ vò!", "Sư tỷ, tâm ý sư tỷ rốt cuộc là thế nào? Tỷ còn yêu tướng công không?")
end;

function L10_get()
	Say("Nếu tình duyên kiếp này đã định sẵn như thế, ta làm sao dám cưỡng lại? Năm xưa khi chàng tòng quân, đã từng chia mảnh gương làm 2 mảnh để làm tín vật cho ngày sau gặp lại, lẽ nào gương vỡ lại lành sao?", 2, "Để ta thử xem. /L10_get_yes", "Không có cách/L10_get_no")
end;

function L10_get_yes()
	Talk(1, "select1", "Gương vỡ chưa nối không thể nào lành được! Tỷ hãy đưa <color=Red>nửa mảnh gương đồng <color> cho muội. Muội đến <color=Red>Thành Đô<color> tìm <color=Red> Thợ rèn<color> thử xem có cách nào không!")
end;

function select1()
	Talk(1,"","Có thật được không? Tốt lắm!<color=Red>nửa mảnh gương kia<color> ở chỗ <color=Red>tướng công<color> ta. Chàng đang ở <color=Red>trong rừng cây<color> dưới chân núi.")
	AddEventItem(18)
	Msg2Player("Nhận nhiệm vụ của Diệu ẩn Nga Mi phái, nhận được nửa mảnh gương đồng. ")
	SetTask(1,10*256+20)
	AddNote("Gặp ni cô Diệu ẩn ở chánh điện (273, 311) , tiếp nhận <color=Red>nhiệm vụ gương đồng<color>. Nhận nửa mảnh gương đồng. ")
end;

function L10_get_no()
end;

function L10_prise()
	SetRank(14)
	SetTask(1,20*256)
--	AddMagic(77)
--	AddMagic(79)
	add_em(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Bạn được thăng làm Vũ Y Ni, học được Nga Mi kiếm pháp, Nga Mi chưởng pháp. ")
	AddNote("Quay về Nga Mi phái, phục mệnh Diệu ẩn, hoàn thành nhiệm vụ gương đồng. ")
end;
