-- 见性峰山洞 宝箱 昆仑40级任务
-- by：Dan_Deng(2003-07-30)

function main()
	UTask_kl = GetTask(9)
	if ((UTask_kl == 40*256+20) and (HaveItem(212) == 1)) then		-- 钥匙应使用ID号
		Msg2Player("Bạn thử dùngchìa khóamở chiếc rương ")
		DelItem(212)
		AddEventItem(9)
		AddNote("Bạn nhận được Huyết Hồn Thần Kiếm ")
		Msg2Player("Bạn nhận được Huyết Hồn Thần Kiếm ")
	else
		Talk(1,"","Bảo rương này đã khóa rồi")
	end
end;
