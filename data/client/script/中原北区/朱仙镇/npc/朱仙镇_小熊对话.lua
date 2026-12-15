--中原北区 朱仙镇 路人小熊的对话
--朱仙镇新手任务: 找手环
--by Dan_Deng(2003-07-21)

--使用变量: UTask_world40,GetTask(68)

function main()
	UTask_world40 = GetTask(68)
	if (UTask_world40 == 1) then
		Talk(2,"","Tiểu huynh đệ, có thấy chiếc nhẫn của Song Song tỷ tỷ không?","Ta thấy người ăn mày phía Tây trấn nhặt được một chiếc nhẫn, không biết có phải của Song Song tỷ tỷ không?")
		AddNote("Chiếc nhẫn của Song Song cô nương có thể đã bị người ăn mày lấy đi. ")
		SetTask(68,2)
		Msg2Player("Chiếc nhẫn của Song Song cô nương có thể đã bị người ăn mày lấy đi. ")
	else
		i = random(0,1)
		if (i == 0) then
			Talk(1,"","Song Song tỷ tỷ rất tốt với ta.")
		else
			Talk(1,"","a cảm thấy người ăn mày ở phía Tây trấn có cái gì đó hơi kỳ quái.")
		end
	end
end;
