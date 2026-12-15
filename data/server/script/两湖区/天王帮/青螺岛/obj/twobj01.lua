--description: 天王帮出师任务 青螺岛宝箱
--author: yuanlan	
--date: 2003/4/28
-- Update: Dan_Deng(2003-08-16)

function main()
	UTask_tw = GetTask(3)
	if (UTask_tw == 60*256+20) and (HaveItem(101) == 1) then
		DelItem(101)
		Talk(2,"","Rương báu trống không, 'Thiên Vương Di Thư' đã bị người Kim lấy đi ","Trên đất có một số dấu chân hướng về Sơn Động Thanh La Đảo, xem ra bọn sát thủ rời khỏi chưa bao lâu. ")
		SetTask(3, 60*256+40)
		AddNote("Mở rương báu phía Bắc hồ, mới biết Thiên Vương Di Thư đã bị bọn sát thủ người nước Kim lấy đi. ")
	elseif (UTask_tw == 60*256+40) then
		Talk(1,"","Rương báu trống không. ")
	else
		Talk(1,"","Không có chìa khóa, không mở được rương.")
	end
end;
