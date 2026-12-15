--description: 新手村_盈盈
--author: wangzg	
--date: 2003/7/22
--72	UTask_world44
--update 2003/7/28 yuanlan
-- Update: Dan_Deng(2003-08-07)
-- Update: Dan_Deng(2003-09-09) 修改装备属性生成方式

Include("\\script\\global\\itemhead.lua")

function main()
	UTask_world44=GetTask(72)
	if ((UTask_world44==0) and (GetLevel() >= 2)) then		-- 任务启动，需要2级以上
		Talk(3, "select", "Sao đầu óc lại trống rỗng, nhức bưng bưng thế này? 'Phượng lâu chỉ xích, giai kỳ yểu vô định. Triển chuyển vô miên, xán chẩm băng lãnh'. Là ai khiến ta bị như vậy?", "…...Cô nương xảy ra chuyện gì vậy, vì sao lại tổn thương như thế?", "Có ai hiểu được nỗi đau trong lòng ta. Vị đại hiệp có thể giúp ta được không?")
	elseif (UTask_world44==2)  then
		Talk(1,"","Phiền huynh nói với tình lang Trương Đại Nguyên, canh ba đêm nay, tại chỗ cũ, không gặp không về.")
	elseif (UTask_world44==4) then		-- 任务完成
		Talk(7,"prise","Trương Đại Nguyên kia nói không quen cô nương.","Cái gì?.....Đoạn huyền vô tục, nước đổ khó thu, vẫn liên hệ với người trước đây. Nỗi hối tiếc luôn day dứt. Bây giờ biết làm sao đây?","......Cô nương thật là người lãng mạn!","Ôi, thôi đi, hồi ức này ta chỉ giữ trong lòng thôi.", "Đừng nản lòng, đàn ông trên thế gian này còn rất nhiều.", "Đa tạ các hạ đã quan tâm, đôi giày này xin tặng lại các hạ. Ôi…...phòng không chiếc bóng, thật sầu nẫu ruột.", "......")
	else
		Talk(1,"","Vợ chồng người ta có đôi có cặp, ta sao khổ thế này, chỉ một mình thui thủi?")
	end
end;

function select()
	Say("Hãy giúp tiểu nữ đem chiếc khăn tay này đến tình lang Trương Đại Nguyên, và nói với huynh ấy canh ba đêm nay, chỗ cũ, không gặp không về.", 2, "Được, ta sẽ giúp /yes", "Ta còn việc khác phải làm /no")
end

function yes()
	AddEventItem(192)
	SetTask(72,2)
	AddNote("Nhận nhiệm vụ: Giúp Doanh Doanh đưa chiếc khăn tay cho tình lang Trương Đại Nguyên, chuyển lại lời nhắn. ")
	Msg2Player("Nhận nhiệm vụ: Giúp Doanh Doanh đưa chiếc khăn tay cho tình lang Trương Đại Nguyên, chuyển lại lời nhắn. ")
	Msg2Player("Lấy được môt chiếc khăn tay. ")
end

function no()
end

function prise()
	DelItem(192)
	SetTask(72,10)
	AddRepute(5)
	AddNote("Nói lại thái độ của Trương Đại Nguyên cho Doanh Doanh biết, khuyên nàng ta đừng qúa đau buồn, hoàn thành nhiệm vụ. ")
	Msg2Player("Nói lại thái độ của Trương Đại Nguyên cho Doanh Doanh biết, khuyên nàng ta đừng qúa đau buồn, hoàn thành nhiệm vụ. ")
	p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
	if (GetSex()== 0) then
		AddItem(0,5,0,1,random(0,4),GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Lấy được đôi giày cỏ ")
	else
		AddItem(0,5,2,1,random(0,4),GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Lấy đươc đôi hài thêu ")
	end
	Msg2Player("Danh vọng của bạn tăng thêm 5 điểm")
end;
