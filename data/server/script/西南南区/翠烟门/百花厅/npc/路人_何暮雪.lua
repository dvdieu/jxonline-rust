-- 翠烟门 何暮雪 30级任务
-- by：Dan_Deng(2003-07-26)
-- update: Dan_Deng(2003-08-07)
-- update by xiaoyang (2004\4\20)

Include("\\script\\global\\skills_table.lua")
function main()
	UTask_cy = GetTask(6)
   Uworld121 = GetTask(121)
	if (GetSeries() == 2) and (GetFaction() == "cuiyan") then
		if (UTask_cy == 30*256+40) and (HaveItem(2) == 1) and (HaveItem(3) == 1) and (HaveItem(4) == 1) then
			L30_prise()
		elseif ((UTask_cy == 30*256) and (GetLevel() >= 30)) then		--30级任务启动
			Talk(1,"L30_get","Trước đây không lâu ta có duyên may gặp một loại hoa trà gọi là ' Vũ Y Nghê Thường', loại hoa trà này vô cùng quí hiếm và khó trồng. Nếu như không nắm vững được bí quyết, thì rất khó thành công, ta bây giờ đang lo lắng đây! ")
		elseif (UTask_cy > 30*256) and (UTask_cy < 40*256) then
			Talk(1,"","Thế nào? Ông ta đã nói với ngươi cách trồng 'Vũ Y Nghê Thường' chưa?")
		elseif (UTask_cy >= 40*256) then
			Talk(1,"","Vũ Y Nghê Thường rất mau ra hoa, đến lúc đó cùng nhau xem hoa trà! ")
		else
			Talk(1,"","Ông ấy cũng thích xem hoa trà sao?")
		end
	elseif(Uworld121 == 10) and (HaveItem(373) == 1) then		--判断任务是否启动以及背包中时候有周小泉剪刀
		Talk(8,"Uworld121_lose","Hà Tiên Tử! ở đây có 1 cây kéo Trương Tiểu Tuyền.","Cám ơn!","Đừng khách sáo! Được thấy diện mạo của Tiên Tử là vinh hạnh của tại hạ."," (Bạn vẫn phải tiếp tục nói, thấy Mộ Tuyết vung kéo lên, giống như Vân Tú phát kéo nhiều lần) ","Hà cô nương! Cô ở đây làm gì?"," Ta và ngươi vốn không quen biết nhau, ngươi lại bằng lòng nhận lời đi xa ngàn dặm đem kéo tặng ta, còn ông ấy thì sao?","Ông ta là ai?",".....Có thể giúp Mộ Tuyết thêm một chuyện được không?")
	elseif(Uworld121 == 10 ) then										--如果接受了任务但没有任务道具剪刀
		Talk(1,"","Cây kéo này là ta nhờ Trương Tiểu Tuyền sư bá chịu khó rèn cho ta, ngươi xem có phải đã để ở chỗ ông ta hay không?.")
	elseif (Uworld121 == 20) and (HaveItem(10) == 0) then		-- 头发丢了
		AddEventItem(10)
		Msg2Player("Lại tìm được một chùm tóc ")
		Talk(1,"","Quên mang theo tóc rồi.")
	elseif (Uworld121 >= 20) and (Uworld121 < 30) then			--在与杨湖对话前
		Talk(1,"","Hy vọng ngươi chuyển lời giùm Mộ Tuyết. Xin đa tạ!")
	elseif(Uworld121 == 30) then
		Talk(8,"Uworld121_Step4","Hà cô nương!","Không cần nói nữa! Ta hiểu rồi.","Hà cô nương đã hiểu lầm rồi, Côn Lôn mưu đồ bá vương, Dương Hữu sứ đợi mọi việc kết thúc rồi sẽ lên Thuý Yên Môn gặp nàng.","Hắn thật sự có đáp ứng yêu cầu của ta không?",".....Việc này thì ông ta không nói.","Ha ha ha! Hà Mộ Tuyết ơi Hà Mộ Tuyết, tại sao ngươi lại mơ mộng hão huyền như vậy?","Hà cô nương.....","Người ta sinh ra thì chưa có ta, đến lúc có ta thì người đã già! Ôi!.....")
	elseif(Uworld121 == 40) and (HaveItem(376) == 0) then
		Talk(1,"","Chưa có lấy khăn thêu, Khâu Anh chắc là không để ý đến cô nương rồi.")
		AddEventItem(376)
		Msg2Player("Đoạt lại khăn thêu. ")
	else
		Talk(1,"","Tâm nguyện lớn nhất của ta là trồng được hoa trà đẹp nhất thiên hạ.")
	end
end;

function L30_get()
	Say(" Nghe nói ở thành Đại Lý có một người trồng hoa họ Đoàn, biết trồng hoa trà. Nhưng mà tính tình hắn kỳ lạ, có rất nhiều người đến thỉnh giáo, nhưng đều phải uổng công quay về.",2,"Để ta nghĩ cách giúp ngươi tìm cách /L30_get_yes","Mọi người đều đang gặp trở ngại, e rằng ta cũng không có cách nào khác. /L30_get_no")
end;

function L30_get_yes()
	Talk(1,"","Thật cám ơn ngươi!")
	SetTask(6,30*256+10)
	AddNote("Gặp Đoàn lão nông ở thành Đại Lý để thỉnh giáo phương pháp nuôi dưỡng Vũ Y Nghê Thường. ")
	Msg2Player("Gặp Đoàn lão nông ở thành Đại Lý để thỉnh giáo phương pháp nuôi dưỡng Vũ Y Nghê Thường. ")
end;

function L30_get_no()
end;

function L30_prise()
	Talk(1,"","Hoá ra vẫn còn bí quyết như vậy, đa tạ tiểu muội! Ta phong muội là Nhất Phẩm Hoa Sứ.")
	SetTask(6,40*256)
	SetRank(34)
	DelItem(2)
	DelItem(3)
	DelItem(4)
--	AddMagic(105)
--	AddMagic(113)
	add_cy(40)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Đã được phong thành Nhất Phẩm Hoa Sứ! Học xong võ công Vũ Đả Lê Hoa, Phù Vân Tán Tuyết. ")
	AddNote("Đoạt được bí quyết trồng hoa Vũ Y Nghê Thường, hoàn thành nhiệm vụ, được phong là: Nhất Phẩm Hoa Sứ. ")
end;

function Uworld121_lose()
	Talk(5,"","Cô nương cứ nói.","Xin ngươi hãy đưa mớ tóc này cho Hữu Sứ Dương Hồ của Thiên Vương Bang, nói với ông ấy rằng nếu trước tháng 7 ông ấy không đến Thuý Yên môn thì từ đây về sau ta và hắn xem như không còn cơ hội gặp lại.","Quả nhiên là Dương Hồ! Dương Hữu Sứ văn tài võ đức chỉ là sự lựa chọn nhất thời, là nhân trung long phụng. Hà cô nương xin nghĩ lại.","Ngươi cũng không muốn giúp ta? Hu hu...."," Được rồi! Ta đi.")
	DelItem(373)
	AddEventItem(10)
	Msg2Player("Nhận lời Hà Mộ Tuyết, giúp cô ấy chuyển lời đến Dương Hồ, nhận được một khúc lụa của Hà Mộ Tuyết. ")
	AddNote("Nhận lời Hà Mộ Tuyết, giúp cô ấy chuyển lời đến Dương Hồ. ")
	SetTask(121,20) --任务变量设置为20
end

function Uworld121_Step4()
	Talk(4,"Uworld121_sijin","......","Tuy hắn bất nhân nhưng ta cũng không thể bất nghĩa. ở đây có một cái khăn thêu, ngươi hãy dắt hắn đi tìm Khâu Anh Côn Lôn phái. Xem như ta giúp hắn lần cuối cùng.","Vậy ta đi.....mong Tiên cô nghĩ lại."," Đừng nhiều lời!")
end

function Uworld121_sijin()
	AddEventItem(376)
	Msg2Player("Nhận chiếc khăn thêu. ")
	AddNote("Nhận được chiếc khăn thêu của Hà Mộ Tuyết, đem đi tìm Khâu Anh của Côn Lôn phái. ")
	SetTask(121,40) --任务变量设置为40
end
