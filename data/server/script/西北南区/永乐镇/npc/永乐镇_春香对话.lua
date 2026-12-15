--description: 新手村_春香
--author: wangzg	
--date: 2003/7/21
--update 2003/7/25 yuanlan
-- Update: Dan_Deng(2003-08-07)
-- Update: Dan_Deng(2003-09-20)

function main()
	UTask_world69=GetTask(69)
	if (UTask_world69 == 2) and (HaveItem(190) == 1) then
		Talk(4,"W69_step1","Xuân Hương cô nương! Có người nhờ ta mang giao cho cô món này","Cái này...là ai đưa cho ngươi vậy?","Cô nương nghĩ nhớ lại xem! Nhất định là sẽ biết ai là người đưa món đồ này.","Nếu vậy thì...người ấy thường đọc câu thơ 'Y đới thiện khoan chung bất hối' nhưng anh ta không biết tác giả Liễu Vĩnh có tên gọi là gì, đúng không?")
	elseif (UTask_world69 == 6) then
		Say("Anh ta sẽ trả lời thế nào? Tác giả Liễu Vĩnh của câu thơ 'Y đới thiện khoan chung bất hối' còn gọi là gì?",4,"Liễu Thất Biến /W69_false","Liễu Biến /W69_false","Liễu Thất /W69_true","Liễu Tam Biến /W69_false")
	else
		Talk(1,"","Ta từ nhỏ đã ở đây, lớn lên ở đây. Trước giờ chưa biết thế giới bên ngoài ra sao.")
	end
end;

function W69_step1()
	DelItem(190)
	SetTask(69,4)
	AddNote("Mang hoa sen giao cho Xuân Hương truyền đạt tâm ý của Lý Dự đối với nàng ta. Xuân Hương một đề thi: Y đới thiện khoan chung bất hối, tác giả Liễu Vĩnh của câu thơ trên còn được gọi là gì?  ")
	Msg2Player("Mang hoa sen giao cho Xuân Hương truyền đạt tâm ý của Lý Dự đối với nàng ta. Xuân Hương một đề thi: Y đới thiện khoan chung bất hối, tác giả Liễu Vĩnh của câu thơ trên còn được gọi là gì?  ")
end

function W69_true()
	Talk(1,"","Được rồi! Hãy nói với huynh ấy: ngày mai đến nhà ta làm khách!")
	SetTask(69,8)
	AddNote("Trả lời chính xác, Xuân Hương nhờ chuyển lời mời Lý Dự mai đến nhà cô ấy chơi. ")
	Msg2Player("Trả lời chính xác, Xuân Hương nhờ chuyển lời mời Lý Dự mai đến nhà cô ấy chơi. ")
end

function W69_false()
	Talk(1,"","Sai rồi! Cho huynh ấy thời gian để suy nghĩ!")
	Msg2Player("Ngươi trả lời sai rồi, cố lên, đừng để mối thâm tình của Lý Dự bị bỏ lỡ. ")
end
