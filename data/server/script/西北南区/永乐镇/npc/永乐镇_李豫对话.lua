--description: 新手村_李豫
--author: wangzg	
--date: 2003/7/21
--update 2003/7/25 yuanlan
-- Update: Dan_Deng(2003-08-09)
-- Update: Dan_Deng(2003-09-09) 修改装备属性生成方式
-- Update: Dan_Deng(2003-09-20) 为何VSS上未更新？重写修改任务流程

Include("\\script\\global\\itemhead.lua")

function main()
	UTask_world69=GetTask(69)
	if ((UTask_world69 == 0) and (GetLevel() >= 5)) then
		Talk(3, "select", "Y đới thiện khoan dung bất hối, vi y tiêu đắc nhân tiều tuỵ ","Vị huynh đài này, có gì đau lòng vậy?","Chỉ tiếc là trước giờ cô ta không có biểu hiện gì với ta. Tại sao trên thế gian này có người đau khổ như ta chứ?")
	elseif (UTask_world69 == 4) then
		Talk(4,"W69_step2","Xuân Hương ra cho huynh một đề thi: 'Y đới thiện khoan chung bất hối', tác giả Liễu Vĩnh của câu thơ trên còn được gọi là gì?","Thật đáng chết! Ta thật nghĩ không ra!","Không biết… Câu hỏi đơn giản như thế mà không biết?","Thật ngại quá! Huynh có thể giúp ta không?")
	elseif (UTask_world69 == 8) then
		Talk(2, "prise", "Xuân Hương cô nương đã chấp nhận tín vật của huynh, còn mời huynh đến nhà làm khách! Chúc mừng chúc mừng!", "Chiếc nhẫn này là thành ý của ta tặng ngươi! Xin nhận cho!")
	elseif (UTask_world69 == 2) then
		Talk(1,"","Cô ta tên là Xuân Hương, ở phía đông trấn, phiền ngươi mang quạt lá sen này tặng cho cô ta.")
	elseif (UTask_world41==10) then
		Talk(1,"","Xuân Hương vừa đảm đang vừa hiền lành, lấy được người vợ như thế thì còn gì bằng!")
	else
		Talk(1,"","Đa tình…Thế gian này ai mà chẳng vậy!")
	end
end

function select()
	Say("Ngươi có thể giúp ta truyền đạt tâm ý đến cô ta không?", 2, "Ta có thể giúp ngươi nói với nàng. /yes", "Chuyện này ta không giúp nổi đâu. /no")
end;

function yes()
	Talk(1,"","Cô ta tên là Xuân Hương, ở phía đông trấn, phiền ngươi mang quạt lá sen này tặng cho cô ta.")
	AddEventItem(190)
	Msg2Player("Nhận nhiệm vụ: Giúp Lý Dự truyền đạt tình ý đến Xuân Huơng, đưa hoa sen như là tín vật của Lý Dự cho Xuân Hương. ")
	SetTask(69,2)
	AddNote("Nhận nhiệm vụ: Giúp Lý Dự truyền đạt tình ý đến Xuân Huơng, đưa hoa sen như là tín vật của Lý Dự cho Xuân Hương. ")
end

function no()
end

function W69_step2()
	Talk(1,"","Tuân lệnh!")
	SetTask(69,6)
	AddNote("Lý Dự không trả lời được câu hỏi, nhờ ngươi giúp Lý Dự trả lời câu hỏi này. ")
	Msg2Player("Lý Dự không trả lời được câu hỏi, nhờ ngươi giúp Lý Dự trả lời câu hỏi này. ")
end

function prise()
	SetTask(69,10)
	AddRepute(7)		-- 声望加7点
	AddNote("Mang câu trả lời của Xuân Hương nói với Lý Dự, nhiệm vụ hoàn thành. ")
	Msg2Player("Mang câu trả lời của Xuân Hương nói với Lý Dự, nhiệm vụ hoàn thành. ")
	p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
	if (random(0,3) == 0) then
		AddItem(0, 3, 0, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Nhận được chiếc nhẫn Hoàng ngọc ")
	else
		AddItem(0, 3, 0, 2, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Nhận được chiếc nhẫn đá oliu ")
	end
	Msg2Player("Danh tiếng giang hồ của bạn tăng thêm 7 điểm ")
end
