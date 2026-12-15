--西南北区 江津村 路人5虎子爹对话
--江津村新手任务：虎子拜师
--suyu
-- Update: Dan_Deng(2003-08-11)
-- Update: Dan_Deng(2003-09-09) 修改装备属性生成方式

Include("\\script\\global\\itemhead.lua")

function main(sel)
--	UTask_world20 = GetTask(48);
	UTask_world44 = GetTask(44)
	if (UTask_world44 == 0) then		-- 任务启动（1级即可接任务)
		Say("Võ sư bên ngoài thôn rất có danh tiếng. Hổ Tử nhà ta từ nhỏ đã rất mê võ học. Nếu có thể bái vị võ sư đó làm thầy thì thật tốt quá! Nhà ta là gia đình rất bình thường, không biết học võ có phải tốn mất bao nhiêu tiền, ngươi có thể đi hỏi vị võ sư đó dùm ta!?", 2, "Giúp /yes", "Không giúp /no")
	elseif(UTask_world44 == 10) then
		Talk(1,"","Vị Võ sư đang ở ngôi nhà tranh ở mé Đông của thôn.")
	elseif(UTask_world44 == 20) then
		Talk(1,"","Sao? Ông ấy đã đồng ý rồi à? ái da! Thật tốt quá! Cái mũ này là nhà ta làm ra! Tuy không đáng giá bao nhiêu nhưng bày tỏ lòng biết ơn!")
		SetTask(44, 100)
		AddRepute(5)
		AddNote("Thông báo tin vị sư phụ đó đồng ý nhận Hổ tử làm học trò cho cha Hổ tử nghe, nhiệm vụ hoàn thành ")
		Msg2Player("Thông báo tin vị sư phụ đó đồng ý nhận Hổ tử làm học trò cho cha Hổ tử nghe, nhiệm vụ hoàn thành ")
		p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
		if(GetSex() == 0) then
			AddItem(0,7,6,1,random(0,4),GetLucky(), p1,p2,p3,p4,p5,p6)
			Msg2Player("Nhận được một tấm khăn vải ")
		else
			AddItem(0,7,8,1,random(0,4),GetLucky(), p1,p2,p3,p4,p5,p6)
			Msg2Player("Nhận được một cái ngân thoa ")
		end
		Msg2Player("Danh vọng của bạn tăng thêm 5 điểm")
	else			-- 非任务对话
		Talk(1,"","Về ăn nói nhà ta ai ai cũng giỏi, rất thích làm mai mối cho người ta!")
	end
end;

function yes()
	Talk(1,"","Vị Võ sư đang ở ngôi nhà tranh ở mé Đông của thôn.")
	SetTask(44, 10)
	AddNote("Tiếp nhận nhiệm vụ: Đi xin cho Hổ Tử học võ ")
	Msg2Player("Tiếp nhận nhiệm vụ: Đi xin cho Hổ Tử học võ ")
end;

function no()
end;
