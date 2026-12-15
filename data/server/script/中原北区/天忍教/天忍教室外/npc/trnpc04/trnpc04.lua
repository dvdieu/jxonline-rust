--description: 天忍教小男孩
--author: yuanlan	
--date: 2003/5/18
-- Update: Dan_Deng(2003-08-14)

function main()
	UTask_tr = GetTask(4);
	if (UTask_tr == 20*256+30) then
		AddNote("Tìm được đứa bé ở khu rừng phía đông quảng trường, trả lời câu đố của nó. ")
		Msg2Player("Tìm được đứa bé ở khu rừng phía đông quảng trường, trả lời câu đố của nó. ")
		Talk(3, "L20_Q1", "Anh bạn nhỏ, trả lại Nhật Nguyệt Song Luân cho ta, được không?", "Muốn ta trả lại Nhật Nguyệt Song Luân cũng Được!nhưng để xem huynh có thông minh hơn người vừa rồi không đã?","Câu đố lần này của ta sẽ khác, nghe kỹ nhé:")
	elseif (UTask_tr == 20*256+40) then 
		L20_Q1()
	elseif (UTask_tr == 20*256+50) then
		if (HaveItem(125) == 1) and  (HaveItem(126) == 1) then
			Talk(1,"","A! Tiểu Hoàng! Tiểu Khôi! Bọn ngươi chẳng khôn lanh gì cả, lần sau không được chạy lung tung nữa! Hai cái bánh xe này không ăn được cũng không mặc được,chỉ được cái đẹp một chút chứ thật vô dụng, chỉ có mấy người ngu ngốc này mới cho là của quý, thôi cầm lấy đi.")
			DelItem(125)
			DelItem(126)
			AddEventItem(58)
			Msg2Player("Đem con Tiểu Hoàng cẩu và con Tiểu Khôi la trả lại cho cậu bé, đổi lại cặp Nhật Nguyệt Song Luân. ")
			SetTask(4, 20*256+80)
			AddNote("Đem con Tiểu Hoàng cẩu và con Tiểu Khôi la trả lại cho cậu bé, đổi lại cặp Nhật Nguyệt Song Luân. ")
		else							--已经回答问题，尚未找到小黄狗和小灰驴
			Talk(1,"","Huynh giúp ta tìm lại <color=Red>Tiểu Hoàng cẩu<color> và <color=Red>Tiểu Khôi lư<color>, ta sẽ trả Nhật Nguyệt Song Luân lại cho.")
		end
	elseif (UTask_tr == 20*256+80) and (HaveItem(58) == 0) then
		AddEventItem(58)
		Talk(1,"","Thôi cầm lại Nhật Nguyệt Song Luân này đi.")
	else				-- 缺省对话
		if (random(0,1) == 0) then
			Talk(1,"","Tiểu Hoàng và Tiểu Khôi rất được việc và trung thành, có thể nói không thể con thú nào hơn được chúng!")
		else
			Talk(1,"","Ta có con chó Tiểu Hoàng và con lừa Tiểu Khôi, chúng nó rất thông minh, là bạn đường tốt nhất của ta.")
		end
	end
end;

function L20_Q1()
	Say("Một nhà có 3 anh em, trong đó chỉ một người thích nói thật, anh Cả nói anh Hai nói dối, anh Hai nói em út nói dối. Người em út nghe được thì nói cả anh Cả và anh Hai đều nói dối, vậy trong ba người ai là người nói thật?", 3, "Anh cả /no", "Anh hai /L20_Q1_true", "Em út /no")
end;

function L20_Q1_true()
	Talk(1,"","ồ.....Tuy huynh có thông minh hơn một chút, nhưng ngoài ra cũng phải nhờ huynh tìm giúp <color=Red>Tiểu Hoàng <color> và <color=Red>Tiểu Khôi<color> đi lạc, ta mới trả Nhật Nguyệt Song Luân.")
	SetTask(4, 20*256+50)
	AddNote("Trả lời chính xác, cậu bé yêu cầu bạn giúp tìm Tiểu Hoàng cẩu và Tiểu Khôi la đi lạc. ")
	Msg2Player("Sau khi đáp đúng câu đố của cậu bé, nó yêu cầu bạn giúp tìm Tiểu Hoàng cẩu và Tiểu Khôi la đi lạc. ")
end;

function no()
	Talk(1,"","Huynh cũng như ông kia, toàn người ngu ngốc cả!")
	SetTask(4, 20*256+40)
end;
