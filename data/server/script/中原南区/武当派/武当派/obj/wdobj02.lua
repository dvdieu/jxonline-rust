--description: 武当派出师任务 武当山宝箱2
--author: yuanlan	
--date: 2003/5/17
-- Update: Dan_Deng(2003-08-17)

function main()
	UTask_wd = GetTask(5)
	UTask_wd60sub = GetByte(GetTask(17),2)
	if (UTask_wd == 60*256+20) then
		if (UTask_wd60sub == 0) then
			Talk(1,"","Bảo rương: Gần đây <color=Red>binh khí<color> của Tống quân không đủ, <color=Red>thương vong<color> trầm trọng, hãy đến <color=Red>Tương Dương<color> tìm <color=Red>thợ rèn <color> giúp đỡ.")
			Msg2Player("Gần đây khí giới chống Kim không đủ, <color=Red>binh sĩ thương vong trầm trọng<color>, cần đến thành Tương Dương nhờ Thợ rèn giúp đỡ giải quyết. ")
			SetTask(17, SetByte(GetTask(17),2,2))
			AddNote("Lá bùa trên bảo rương ở Thái Tử nham viết: Đến thành Tương Dương tìm Thợ rèn tìm cách giải quyết vấn đề sức mạnh chống quân Kim không đủ. ")
		elseif (UTask_wd60sub > 0) and (UTask_wd60sub < 8) then
			Talk(1,"","Bảo rương: Do thiếu <color=Red>khí giới<color>, Tống quân thương tổn trầm trọng ")
			Msg2Player("Do sức mạnh không đủ, tạo nên thương vong không tránh khỏi khi chống quân Kim... ")
		elseif (UTask_wd60sub == 8) then
			AddEventItem(70)
			Say("Có binh khí kịp thời, sức chiến đấu của quan binh tiền tuyến tăng mạnh! Mở Bảo rương, lấy được 1 quyển <color=Red>'Thượng Thanh Chân Kinh'<color>.", 0)
			Msg2Player("Cần phải bổ sung binh khí gấp, sức mạnh chiến đấu của quan binh nhà Kim rất mạnh. Mở Bảo rương, có được bộ Thượng Thanh Chân Kinh. ")
			SetTask(17, SetByte(GetTask(17),2,10))
			AddNote("Mở Bảo rương, có được bộ Thượng Thanh Chân Kinh. ")
		elseif (UTask_wd60sub == 10) then
			if (HaveItem(70) == 0) then
				AddEventItem(70)
			else
				Talk(1,"","Bảo rương đã rỗng")
			end
		end
	else
		Talk(1,"","Chưa nhận nhiệm vụ! Bạn không thể mở Bảo rương này!")
	end
end;
