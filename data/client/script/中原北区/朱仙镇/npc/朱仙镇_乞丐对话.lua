--中原北区 朱仙镇 路人乞丐的对话
--朱仙镇新手任务: 找手环
--by Dan_Deng(2003-07-21)

--使用变量: UTask_world40,GetTask(68)

function main()
	UTask_world40 = GetTask(68)
	if (UTask_world40 == 2) then
		Talk(6,"","Nghe nói ngươi nhặt được chiếc nhẫn. Đó là của Song Song cô nương trong thôn đánh rơi, ngươi có thể trả lại không?"," Ta chẳng có gì ăn cả, phải cho ta cái gì mới được.","….. (Ngươi chẳng phải ăn cơm sao?) ......Ngươi muốn gì?","Ta muốn ăn một phần đậu hũ Ngũ Hương.","Ngươi đòi hỏi nhiều quá đấy.","Muốn hay không muốn, ngươi tự quyết định đi.")
		Msg2Player("Người ăn mày muốn đổi nhẫn của Song Song cô nương lấy đậu phụ Ngũ Hương. ")
		AddNote("Người ăn mày muốn đổi nhẫn của Song Song cô nương lấy đậu phụ Ngũ Hương. ")
		SetTask(68,3)
	elseif ((UTask_world40 == 3) and (HaveItem(187) == 1)) then
		Talk(3,"","Đậu hũ Ngũ Hương của ngươi đây.","A! Đúng là đậu hũ chính tông Chu Tiên rồi, thơm quá!","Được! Vậy đưa nhẫn cho ta.")
		DelItem(187)
		AddEventItem(191)
		Msg2Player("Lấy được nhẫn của Song Song cô nương. ")
		AddNote("Đưa đậu phụ Ngũ Hương cho người ăn mày, lấy được nhẫn cho Song Song cô nương. ")
--		SetTask(68,5)
	else
		i = random(0,1)
		if (i == 0) then
			Talk(1,"","Hãy bố thí cho kẻ nghèo này bát cơm nguội!")
		else
			Talk(1,"","Nằm phơi nắng, bắt con rận. Những lúc thế này, thần tiên cũng không đổi!")
		end
	end
end;
