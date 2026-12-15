--龙泉村任务 修刀 计时器
-- By: Dan_Deng(2003-09-03)

function OnTimer()
	StopTimer()
	Msg2Player("Bảo đao đã sửa xong rồi! ")
	AddNote("Bảo đao đã sửa xong rồi! Thợ rèn đang đợi bạn đến nhận! ")
	SetTask(19, 6)
end;
