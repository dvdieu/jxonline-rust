--description: 武当派出师任务 武当山宝箱1
--author: yuanlan	
--date: 2003/5/17
-- Update: Dan_Deng(2003-08-17)

function main()
	UTask_wd = GetTask(5)
	UTask_wd60sub = GetByte(GetTask(17),1)
	if (UTask_wd == 60*256+20) then
		if (UTask_wd60sub == 0) then
			Talk(1,"","Bảo rương: Hiện nay tiền tuyến phe Tống <color=Red>bệnh dịch hạch<color> kéo dài, hãy đến <color=Red>Tương Dương<color> tìm <color=Red>Chủ dược điếm <color> tìm cách guíp đỡ")
			Msg2Player("Gần đây bệnh dịch hạch lan tràn trong doanh trại quân Tống, cần phải đến thành Tương Dương tìm ông chủ tiệm thuốc nhờ giúp đỡ giải quyết. ")
			SetTask(17, SetByte(GetTask(17),1,2))
			AddNote("Lá bùa trên bảo rương ở Thái Tử nham viết:: Đến thành Tương Dương tìm chủ tiệm thuốc tìm cách ngăn chặn bệnh dịch hạch lan tràn trong doanh trại quân Tống. ")
		elseif (UTask_wd60sub > 0) and (UTask_wd60sub < 8) then
			Talk(1,"","Bảo rương: <color=Red>Bệnh dịch hạch<color> vẫn đang kéo dài.....")
			Msg2Player("Bệnh dịch hạch vẫn đang lan tràn... ")
		elseif (UTask_wd60sub == 8) then
			AddEventItem(69)
			Say("<color=Red>Bệnh dịch hạch<color> đã trừ, mở bảo rương, phát hiện 1 quyển <color=Red>'Ngọc Thanh Chân Kinh'<color>.", 0)
			Msg2Player("Bệnh dịch hạch được tiêu diệt, có bộ Ngọc Thanh Chân Kinh. ")
			SetTask(17, SetByte(GetTask(17),1,10))
			AddNote("Mở Bảo rương có Ngọc Thanh Chân Kinh. ")
		elseif (UTask_wd60sub == 10) then
			if (HaveItem(69) == 0) then
				AddEventItem(69)
			else
				Talk(1,"","Bảo rương đã rỗng")
			end
		end
	else
		Talk(1,"","Chưa nhận nhiệm vụ! Bạn không thể mở Bảo rương này!")
	end
end;
