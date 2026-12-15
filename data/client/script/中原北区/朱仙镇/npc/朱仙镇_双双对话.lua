--中原北区 朱仙镇 路人双双的对话
--朱仙镇新手任务: 找手环
--by Dan_Deng(2003-07-21)
-- Update: Dan_Deng(2003-08-11)
-- Update: Dan_Deng(2003-09-09) 修改装备属性生成方式

Include("\\script\\global\\itemhead.lua")

function main(sel)
	UTask_world40 = GetTask(68)
	if ((UTask_world40 == 0) and (GetLevel() >= 6)) then		--任务启动
		Say("Tiểu nữ làm mất chiếc nhẫn mẹ để lại rồi, tìm hoài không thấy, đó là chiếc nhẫn tiểu nữ thích nhất.", 2, "Ta sẽ giúp cô tìm nó. /yes", "Thật là phiền phức. /no")
	elseif ((UTask_world40 == 3) and (HaveItem(191) == 1)) then		-- 完成任务
		DelItem(191)
		Talk(2,"finish_select","Đây có phải là nhẫn của cô nương không?","Đúng rồi, thật cám ơn, xin hãy nhận chút thành ý của tiểu nữ.")
	elseif (UTask_world40 <= 3) then		-- 任务中的普通对话
		Talk(1,"","Hy vọng có thể tìm lại được chiếc nhẫn của ta. ")
	else
		i = random(0,2)
		if (i==0) then
			Talk(1,"","Đây là chiếc nhẫn do mẹ tiểu nữ để lại, tiểu nữ rất thích nó.")
		elseif (i==1) then
			Talk(1,"","Năm ngoái mẹ tiểu nữ lâm bệnh qua đời, chỉ để lại chiếc nhẫn này thôi.")
		else
			Talk(1,"","Hu hu hu! Tiểu nữ nhớ mẹ quá.")
		end
	end
end;

function yes()
	SetTask(68,1)
	Msg2Player("Nhận nhiệm vụ: Giúp Song Song tìm lại chiếc nhẫn. ")
	AddNote("Nhận nhiệm vụ: Giúp Song Song tìm lại chiếc nhẫn. ")
end;

function no()
	Talk(1,"","Ôi, không biết chiếc nhẫn đã rơi ở đâu?")
end;

function finish_select()
	Say("Đây là 200 lượng, xin hãy nhận lấy.", 2, "Nhận. /finish_a","Từchối /finish_b")
end;

function finish_a()
	Talk(1,"","Xin đa tạ.")
	Earn(200)
	SetTask(68,4)
	AddRepute(7)
	Msg2Player("Hoàn thành nhiệm vụ: Giúp Song Song tìm lại chiếc nhẫn, lấy được 200 lượng bạc. ")
	AddNote("Hoàn thành nhiệm vụ: Giúp Song Song tìm lại chiếc nhẫn, lấy được 200 lượng bạc. ")
	Msg2Player("Danh tiếng giang hồ của bạn tăng thêm 7 điểm ")
end;

function finish_b()
	Talk(2,"","Người trên giang hồ giúp đỡ nhau là chuyện thường tình, Cô nương không cần phải khách khí.","Các hạ thật là một người hiệp nghĩa, tiểu nữ có một chiếc thắt lưng da sói, xin tặng các hạ để phòng thân.")
	SetTask(68,5)
	AddRepute(9)
	p1,p2,p3,p4,p5,p6 = RndItemProp(6,15)
	AddItem(0,6,0,2,random(0,4),GetLucky(), p1,p2,p3,p4,p5,p6)
	Msg2Player("Hoàn thành nhiệm vụ: Giúp Song Song tìm lại chiếc nhẫn. Lấy được một chiếc thắt lưng da sói. ")
	AddNote("Hoàn thành nhiệm vụ: Giúp Song Song tìm lại chiếc nhẫn. Lấy được một chiếc thắt lưng da sói. ")
	Msg2Player("Danh vọng của bạn tăng thêm 9 điểm ")
end;
