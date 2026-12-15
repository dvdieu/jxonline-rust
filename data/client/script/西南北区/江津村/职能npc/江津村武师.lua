--西南北区 江津村 武师对话 新手村练轻功任务(不可重复的任务)
-- Update: Dan_Deng(2003-08-09)
-- 任务要求: 等级(>=2), 金钱(>=100两)
-- Update: Dan_Deng(2003-11-04)改为模板方式，全服统一调用一个函数以利于维护、扩展

Include("\\script\\global\\各派接引弟子\\轻功_武师模板.lua")

function main(sel)
	UTask_world20 = GetTask(44)		-- 虎子拜师任务
	if (UTask_world20 == 10) then			-- 虎子拜师任务进行中
		Talk(1,"","ủa? Hổ Tử muốn học võ à? Đứa trẻ này ngày thường rất hiếu động, xem ra tư chất không tồi. Được, về nói với cha nó, ta thu Hổ Tử làm đồ đệ. Đều là người trong làng cả, đừng tính tới chuyện tiền nong! Mỗi dịp lễ tết mang lên xâu thịt sấy là được rồi!")
		SetTask(44, 20)
		AddNote("Võ sư đồng ý dạy võ miễn phí cho Hổ tử, mau về báo tin này cho cha của Hổ tử biết ")
		Msg2Player("Võ sư đồng ý dạy võ miễn phí cho Hổ tử, mau về báo tin này cho cha của Hổ tử biết ")
	else
		learn()
	end
end;
