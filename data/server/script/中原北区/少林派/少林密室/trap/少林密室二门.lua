--少林后山密室 二门 trap
-- by：Dan_Deng(2003-08-04)

function main(sel)
	UTask_sl = GetTask(7)
	UTask_sl40tmp = GetTaskTemp(43)
	if (UTask_sl >= 40*256+20) and (UTask_sl < 50*256) then		-- 必须在任务中才能进入，并且每次进入都要回答问题
		Say("Khẩu quyết mở thạch môn là: ",4,"án Ma Ni Bát Mê Hồng /L40_S2_wrong","Hồng Bối Mê Ma Ni án /L40_S2_wrong","Bát Mê Ni Hồng án Ma /L40_S2_wrong","án Bát Ni Ma Mê Hồng. /L40_S2_correct")
	else
		Talk(1,"","Bạn lên đẩy mấy lần thạch môn, nhưng thạch môn trơn trượt không có một điểm tựa nào.")
--		SetPos()		--把玩家移出trap点
	end
--	AddTermini(47)		--这是什么东西？
end;

function L40_S2_correct()
	Talk(1,"","Khẩu quyết vừa niệm xong, thạch môn từ từ mở ra.")
--	NewWorld(74, 2040 ,3259)		-- 等待提供地图坐标
end;

function L40_S2_wrong()
	Talk(1,"","Sau khi đọc khẩu quyết xong, thạch môn vẫn không có phản ứng gì hết, không biết có nhớ nhầm khẩu quyết không?")
--	SetPos()		--把玩家移出trap点
end;
