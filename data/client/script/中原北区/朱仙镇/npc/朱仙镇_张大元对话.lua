--description: 新手村_张大元
--author: wangzg	
--date: 2003/7/22
--update 2003/7/28 yuanlan

function main()
	UTask_world44=GetTask(72)
	if (UTask_world44==2) then
		Talk(8,"","Huynh có phải là Trương Đại Nguyên không?"," Là ta đây, có chuyện gì không?","Doanh Doanh cô nương nhờ ta đưa cho huynh chiếc khăn tay này, nhờ ta nói lại, canh ba đêm nay, chỗ cũ, không gặp không về.","Cái gì? Trương Đại Nguyên! Anh vẫn còn giao du với ả thợ may ấy à?"," Làm gì có? Ta đâu có chuyện gì với cô ấy, nương tử hãy tin ta.","Nhưng....."," Này, ngươi đừng tùy tiện vu cáo người tốt chứ!",".....….")
		SetTask(72,4)
		Msg2Player("Không ngờ chỉ vì một chiếc khăn tay gấm mà bị mắng chửi, quay lại nói với Doanh Doanh. ")
		AddNote("Tìm thấy Trương Đại Nguyên, chuyển lại lời của Doanh Doanh, không ngờ anh ta là người đã có vợ, không đưa được chiếc khăn tay uyên ương, mà còn bị chửi. ")		
	elseif (UTask_world44==4)  then
		Talk(1,"","Đừng tùy tiện vu cáo người tốt chứ!")
	else
		Talk(1,"","Làm người thật không dễ, làm đàn ông càng không dễ, làm người đàn ông đào hoa lại càng khó hơn.")
	end
end
