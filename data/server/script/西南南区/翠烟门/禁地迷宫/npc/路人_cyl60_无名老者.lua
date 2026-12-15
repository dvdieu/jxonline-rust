-- 翠烟门禁地迷宫 路人NPC 无名老者（翠烟门出师任务）
-- by：Dan_Deng(2003-07-27)

function main()
	UTask_cy = GetTask(6)
	if ((UTask_cy == 60*256+10) and (HaveItem(237) == 1)) then				--出师任务进行中
		Talk(6,"L60_talk1","Ngươi là ai? Dám xông vô Đoạn Trường Cốc, muốn chết à?","Khoan đã! Lão bá! ở đây có một khăn tơ, xin ông xem qua! ","Khăn tơ?! Đưa đây!...............Ngươi.....ngươi là ai? Khăn tơ này từ đâu mà có? ","Vãn bối là đệ tử Thúy Yên, khăn tơ này là Vãn bối lấy trong sơn động. Xuân Hương bà bà bảo Vãn bối đến tìm ông!","Xuân Hương bà bà? Xuân Hương con tiểu nha đầu đó đã trở thành 1 bà lão? Ôi! Ta không muốn nhắc lại chuyện năm xưa nữa!")
	elseif (UTask_cy >= 60*256+20) and (UTask_cy < 70*256) and (HaveItem(235) == 0) then		--出师任务中，书信丢了
		AddEventItem(235)
		Msg2Player("Nhận được bức thư nói rõ tình hình của ông lão vô danh. ")
		AddNote("Nhận được bức thư nói rõ tình hình của ông lão vô danh. ")
		Talk(1,"","Thư cũng không có, ngươi lấy gì để giải vây Tiểu Chân?")
	elseif (UTask_cy >= 60*256+20) then				-- 老者已经认识她的其它情况
		Talk(1,"","Ngươi không cần phải khuyên nữa, suốt đời này ta sẽ không rời cốc.")
	else
		Talk(1,"","Ngươi là ai? Dám xông vô Đoạn Trường Cốc, muốn chết à?")
		Msg2Player("Như cảm thấy sức của một ngọn núi đè lên, trước mắt của bạn mọi thứ dường như đều tan biến. ")
		Msg2Player("Bạn bị ông lão vô danh trong cấm địa giết chết rồi! ")
		KillPlayer()
	end
end;

function L60_talk1()
	Talk(2,"L60_talk2","Nằm đó Tiểu Tần-- cũng là Sư tổ của ngươi, là Tổ sư sáng lập Thúy Yên môn, bị người mình yêu bỏ rơi nên đau khổ mà tự vẫn. Còn cái kẻ phụ tình phụ nghĩa chính là đại ca của ta. Tiểu Chân không cam tâm bị bỏ rơi, nghe được tung tích của gia môn ta nên muốn đối diện chất vấn sự bội ước của đại ca ta, vô tình phát hiện được sự thật.","Hoá ra  đại ca ta vốn có một thê tử bị bệnh nằm liệt giường, do có hôn ước trước. Còn Tiểu Chân sau này mới quen biết, ban đầu huynh ấy muốn từ hôn nhưng vì một lần ngoài ý muốn mà toàn thân bị bại liệt. Đại ca không dám mở miệng từ hôn, đành phải phụ lòng Tiểu Chân. Tiểu Chân sau khi biết sự thật tuy không biết hận đại ca ta nữa nhưng từ đó con tim trở thành băng giá.")
end;

function L60_talk2()
	Talk(2,"L60_talk3","Còn ta, vừa mới gặp Tiểu Chân không thể kềm được lòng mình. Tuy yêu nàng ấy, nhưng ta biết mình không xứng đáng. Nàng ấy và anh trai ta mới là một đôi trời định. Ta chỉ mong nàng ấy hạnh phúc và không muốn nhìn nàng đau khổ. Để kết nối anh trai của ta và Tiểu Chân, ta đã lén bỏ thuốc độc vào cơm của đại tẩu, nhưng không ngờ rằng vì ta nhất thời hồ đồ mà đã gây nên tội lớn tày đình.","Sau khi đại tẩu chết thì mẹ cô ấy đòi khám tử thi, kết quả mọi chuyện bại lộ, người nhà cô ấy đi kiện ở quan phủ. Trong lúc hoảng sợ đã bị đại ca phát hiện. Đại ca vì muốn cứu ta nên lên quan phủ đầu thú nhận hết tội của ta, ta vốn giúp anh của mình nhưng ngược lại đã hại chết anh. Ta đúng là không bằng một con chó. Sau đó ta đem mọi sự thật nói với Tiểu Chân.")
end;

function L60_talk3()
	Talk(2,"L60_talk4","Thế Tiểu Chân... à không! Sư tổ có hận ông không?","Dù cho nàng ấy có hận ta như thế nào đi nữa, ta cũng không trách nàng ấy nhưng điều làm cho ta đau lòng là một câu trách cứ ta cũng không có, nàng chỉ lặng lẽ thở dài, không nói với ta tiếng nào. Ta rất đau khổ và đã nói với nàng những lời mà bấy lâu nay ta giữ trong lòng rằng ta yêu nàng ấy, ta muốn được chăm sóc cho nàng suốt đời, bởi vì ta thật sự yêu nàng!")
end;

function L60_talk4()
	Talk(6,"L60_talk5","Không ngờ sau khi nghe ta nói nàng không có một biểu hiện gì, chỉ nói duy nhất một câu: 'Ngươi đi đi! Ta muốn quên hết các người'!","Thế ông lão có đi không?","Ta còn có thể đi đâu được? Con tim ta đã trót trao cho nàng, ta còn có thể đi đâu? Tìm được nơi này, ta ở lại đây luôn, hy vọng một ngày nàng sẽ tha thứ cho ta! ","Có lẽ bà ấy không hề giận ông đâu, con tim của bà ấy đã chết theo đại ca của người rồi! ","Đêm đêm ta đều đến bên cửa sổ của nàng van xin nàng tha lỗi, cho đến một ngày nàng gửi cho ta một bức thư, trong thư nói: '50 năm! Nếu ngươi có thể đợi 50 năm có lẽ ta sẽ chấp nhận ngươi!'","Vì lời hứa này mà ông mãi đợi ở trong cốc này cho đến ngày hôm nay à?")
end;

function L60_talk5()
	Talk(3,"L60_talk6","Không sai! Ta ở trong này ngày chờ đêm đợi chỉ hy vọng một ngày nàng chấp nhận ta, đến nay, đến nay ta vẫn còn mong đợi nàng! Tuy là Xuân Hương kêu ta đến, nàng là a hoàn thân thích của Tiểu Chân, như vậy có thể nói Tiểu Chân đã tha thứ cho ta! Ngươi.... ngươi hãy lập tức dắt ta đi gặp nàng! ","Lão bá! Ông đã nhiều năm rồi không ra khỏi cốc nên không biềt bên ngoài thật sự đã thay đổi, Tiểu Chân mà ông nói chính là sư tổ của sư môn, người đã không còn nữa! ","Ngươi nói cái gì? Làm sao có thể chứ? Tại sao nàng lại Ta khổ sở đợi nàng bao nhiêu năm, mà nàng không gặp ta một lần mà đã ra đi, ta không bao giờ được gặp nàng nữa rồi, hu hu.....")
end;

function L60_talk6()
	Talk(2,"L60_talk7","Lão bá! Chuyện đã qua rồi xin đừng quá đau buồn, cả đời sư tổ đã lụy vì tình. Ra đi không phải là một cách giải thoát hay sao? Sinh ly tử biệt không phải là chuyện mà chúng ta có thể định được. Chỉ cần tình cảm mà ông dành cho sư tổ không hề thay đổi, thì người mãi mãi vẫn ở trong lòng ông, mãi mãi không rời nhau.","Đã nhiều năm trôi qua giống như là một giấc mơ, ta vẫn luôn mong gặp mặt nàng, đến hôm nay biết được nàng đã chết, trái lại ta như trút được gánh nặng trong lòng! ")
end;

function L60_talk7()
	Talk(4,"L60_talk8","Chỉ đáng tiếc! Người khác không biết sự thật, còn cho rằng Sư tổ là một người lạnh lùng vô tình! ","Mọi người đã hiểu lầm Tiểu Chân rồi, nếu như nàng ta là một người tuyệt tình thì ta cũng sẽ không ở nơi đây. Người đời chỉ biết một mà không biết hai, đã đồn đại không đúng làm hại cho người tốt. Ta ở đây vẫn còn lưu giữ những bức thư mà khi đó Tiểu Chân đã viết cho ta, ngươi đem những bức thư này giao cho Chưởng môn, mọi người xem xong thì sẽ rõ chân tướng sự việc! ","Thế thì tốt quá! Sau này lão có dự định gì không?","Tiểu Chân đã chết rồi, cả đời này ta sẽ không rời khỏi cốc!")
end;

function L60_talk8()
	SetTask(6,60*256+20)
	DelItem(237)
	AddEventItem(235)
	Talk(1,"","Nếu đã như thế lão bá xin bảo trọng, vãn bối xin cáo từ! ")
end;
