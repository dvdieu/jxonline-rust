--description: 峨嵋派猛虎洞穴敌人
--author: yuanlan	
--date: 2003/3/4
-- Update: Dan_Deng(2003-08-12)

function OnDeath()
	UTask_em = GetTask(1)
	if (UTask_em >= 20*256+50) and (UTask_em < 20*256+53) then	
		UTask_em = UTask_em + 1
		SetTask(1,UTask_em)
		if (UTask_em == 20*256+53) then
			Talk(1,"","Tuy Bạch Hổ Tinh hung hãn, nhưng sau khi bị bạn 3 lần thu phục, cuối cùng đã ngoan ngoãn khuất phục. Nạn Hổ dữ đã diệt xong, bạn có thể trở về phục mệnh!")
			SetTask(1,20*256+80)
			Msg2Player("Chúc mừng bạn thu phục được mãnh hổ! ")
			AddNote("ở Mãnh Hổ động sau núi, liên tục ba lần đánh bại hổ vương bạch hổ tinh, thu phục thành công mãnh hổ. ")
		else
			Msg2Player("Ngươi đã đánh bại bạch hổ tinh, nhưng tính hổ cứng đầu chưa chắc đã thu phục được. ")
		end
	end
end;
