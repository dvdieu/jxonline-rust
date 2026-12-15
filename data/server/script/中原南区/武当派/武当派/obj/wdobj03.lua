--description: 武当派出师任务 武当山宝箱3
--author: yuanlan	
--date: 2003/5/17
-- Update: Dan_Deng(2003-08-17)

function main()
	UTask_wd = GetTask(5)
	UTask_wd60sub = GetByte(GetTask(17),3)
	if (UTask_wd == 60*256+20) then
		if (UTask_wd60sub == 0) then
			Talk(1,"","Bảo rương: <color=Red>Thủ tướng<color> trong <color=Red>Nha môn Tương Dương<color> cả ngày chỉ biết uống rượu, ức hiếp bá tánh, lão bá tánh oán giận, <color=Red>bạo chính<color> lần này, làm sao diệt được?")
			Msg2Player("Lá bùa trên bảo rương ở Thái Tử nham viết: Đi cảnh cáo chủ tướng Tương Dương, giúp dân trừ ác. ")
			SetTask(17, SetByte(GetTask(17),3,2))
			AddNote("Lá bùa trên bảo rương ở Thái Tử nham viết: Đi cảnh cáo chủ tướng Tương Dương, giúp dân trừ ác. ")
		elseif (UTask_wd60sub > 0) and (UTask_wd60sub < 5) then
			Talk(1,"","Bá tánh Tương Dương vẫn sống được dưới <color=Red>chính sách tàn bạo<color> của <color=Red>Thủ tướng<color>.....")
			Msg2Player("Nhân dân ở thành Tương Dương vẫn trong cảnh dầu sôi lửa bỏng... ")
		elseif (UTask_wd60sub == 5) then
			AddEventItem(71)
			Talk(1,"","Xóa bỏ <color=Red>chính sách tàn bạo<color> của Tương Dương, mở Bảo rương, lấy được 1 quyển <color=Red>'Thái Thanh Chân Kinh'<color>.")
			Msg2Player("Diệt xong bạo quyền ở thành Tương Dương, có được 1 bộ Thái Thanh Chân Kinh. ")
			SetTask(17, SetByte(GetTask(17),3,10))
			AddNote("Mở Bảo rương có được bộ Thái Thanh Chân Kinh ")
		elseif (UTask_wd60sub == 10) then
			if (HaveItem(71) == 0) then
				AddEventItem(71)
			else
				Talk(1,"","Bảo rương đã rỗng")
			end
		end
	else
		Talk(1,"","Chưa nhận nhiệm vụ! Bạn không thể mở Bảo rương này!")
	end
end;
