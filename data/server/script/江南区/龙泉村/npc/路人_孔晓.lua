--龙泉村 路人 孔晓
--龙泉村新手任务：后爹好不好
-- By: Dan_Deng(2003-09-03)

function main(sel)
	UTask_world18 = GetTask(18)
	if (UTask_world18 == 3) then		-- 任务中
		Talk(5,"W18_step","Khổng Hiểu! Có phải ngươi rất ghét người cha sau không?","Tại sao người lại nói như vậy?","Không phải sao?","Đương nhiên là không! Ông ấy là một người tốt. Đối đãi với mẹ con ta rất tốt!","Thật vậy ư? Vậy thì tốt rồi Nếu biết được như vậy thì ông ấy sẽ rất vui")
	else				-- 非任务对话
		Talk(1,"","Mẹ con ta trước đây đều bị mọi người khinh rẻ,từ khi được ông ấy bảo bọc thì mọi thứ đều đã thật sự thay đổi")
	end
end;

function W18_step()
	SetTask(18,6)
	Talk(1,""," ")
	AddNote("Đã hiểu được tâm tư của Khổng Hiểu, lập tức đi nói lại với ông chủ tạp hóa cho ông ấy yên tâm ")
	Msg2Player("Đã hiểu được tâm tư của Khổng Hiểu, lập tức đi nói lại với ông chủ tạp hóa cho ông ấy yên tâm ")
end
