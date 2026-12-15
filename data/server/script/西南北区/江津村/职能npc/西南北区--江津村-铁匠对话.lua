--西南北区江津村铁匠
--江津村新手任务：虎子的弹弓
--suyu
-- Update: Dan_Deng(2003-08-11)

Include("\\script\\global\\global_tiejiang.lua")

TIEJIANG_DIALOG = "<dec><npc>Gian hàng của ta binh khí tinh xảo mà giá cả lại vừa phải, đại hiệp hành tẩu giang hồ mà không có một món binh khí cho vừa tay sao? Mua một món đi nào?"

function main(sel)
--	UTask_world18 = GetTask(46);
	UTask_world45 = GetTask(45)
	Uworld1000 = nt_getTask(1000)	
	if(UTask_world45 == 10) then
		Talk(1,"","Ngươi đến hỏi chiếc ná cho tiểu Hổ Tử à? Ta chưa động tay tới! Đồ cần thiết ta còn chưa đi tìm.Ta lại không thể rời tiệm. Thế này nhé! Ngươi giúp ta đi tìm chạc cây và da trâu.Có đủ rồi ta sẽ lập tức làm ngay!")
		SetTask(45, 20)
		AddNote("Thợ rèn cần nguyên liệu mới có thể bắt đầu làm giàn ná! Bạn giúp anh ta tìm một chạc vây và một miếng da trâu.")
		Msg2Player("Thợ rèn cần nguyên liệu mới có thể bắt đầu làm giàn ná! Bạn giúp anh ta tìm một chạc vây và một miếng da trâu.")
	elseif(UTask_world45 == 20) then
		if((HaveItem(177) ==1 ) and (HaveItem(178) == 1)) then	--判断是否有道具
			Talk(2,"","Sao nhanh thế? Đưa chạc cây và da trâu đưa cho ta! Ta làm ngay!","Đã làm xong. Thay ta đưa cây ná cho Tiểu Hổ Tử!")
			DelItem(177)		--删掉树杈
			DelItem(178)		--删掉牛皮
			AddEventItem(176)		--给玩家弹弓
			Msg2Player("Được một giàn ná.")
			AddNote("Thợ rèn đã làm xong giàn ná nhờ bạn đem đi cho Hổ Tử.")
			Msg2Player("Thợ rèn đã làm xong giàn ná nhờ bạn đem đi cho Hổ Tử.")
--			SetTask(46, 3)
		else
			tiejiang_village("<dec><npc>Chỉ cần mang chạc và da trâu đến cho ta thì sẽ có ngay cây ná cho Tiểu Hổ, chỉ cần đợi một lúc là xong. Ngươi muốn loại vũ khí nào khác không?")
		end
	else
		tiejiang_village();
	end
end;

function yes()
	Sale(22);  				--弹出交易框
end;
