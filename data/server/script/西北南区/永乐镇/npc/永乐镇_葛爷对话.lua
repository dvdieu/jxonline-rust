--description: 新手村_葛爷
--author: wangzg	
--date: 2003/7/21
--update 2003/7/24 yuanlan
-- Update: Dan_Deng(2003-08-07)

function main()
	UTask_world42=GetTask(70)
	if (UTask_world42==2) then
		Talk(2, "step1", "Ta có thể mượn xem quyển sách của ông chứ?","Chắc là Cát lão đầu ở thôn Bắc nhờ ngươi đến phải không? Tên ấy muốn mượn sách thì mang 'Di Kiên Chí' đến đây trao đổi với 'Kê Thần lục' của ta.")
	elseif ((UTask_world42==6) and (HaveItem(189) == 1)) then		-- 换书
		Talk(2, "step3", "Đây là quyển sách ông cần.", "Hay quá! Đây là quyển sách lão ấy cần.")
	elseif ((UTask_world == 8) and (HaveItem(188) == 0)) then		-- 书丢了
		Talk(1,"","Bạn trẻ! Dám liều như thế! Tại sao lại ném sách ở chỗ ta mà bỏ chạy")
		AddEventItem(188)
		Msg2Player("Được Kê Thần lục ")
	else
		Talk(1,"","Bạn trẻ! Làm người không nhất thiết xem trọng sĩ diện, có nhiều việc nói ra thì không cần sĩ diện!")
	end
end;

function step1()
	SetTask(70,4)
	AddNote("Tìm được Cát gia trấn nam, ông ấy muốn Lỗ gia dùng Di Kiên chí đổi Kê Thần lục. ")
end;

function step3()
DelItem(189)
AddEventItem(188)
SetTask(70,8)
AddNote("Từ chỗ Cát gia, dùng Di Kiên Chí đổi Kê Thần lục ")
Msg2Player("Dùng Di Kiên Chí đổi Kê Thần lục ")
end;
