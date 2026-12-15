-- 少林 路人NPC 达摩院玄悲 20级任务
-- by：Dan_Deng(2003-08-01)
-- update by: xiaoyang(2004\4\15) 少林派90级任务 

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_sl = GetTask(7)
	Uworld122 = GetTask(122)
	if(GetSeries() == 0) and (GetFaction() == "shaolin") then
		if(UTask_sl == 20*256+128) then		--20级任务进行中
			L20_prise()
		elseif((UTask_sl == 20*256) and (GetLevel() >= 20)) then		--20级任务
			Talk(2,"L20_get","Gần đây có 5 tên đệ tử đến từ đất Bồ, Phúc Kiến, do Phương Trượng Nam Thiếu Lâm đề cử, nhưng do 5 tên này đã gây náo loạn Thiếu lâm, Phương Trượng bó tay, hy vọng bổn tự có thể giáo hóa bọn chúng, nhưng bọn chúng quá ngỗ ngược cứng đầu, không thèm nghe lời khuyên răn. Thật đau đầu quá!","5 tên ngỗ ngược đó bây giờ ở đâu?")
		else
			Talk(1,"","Người xuất gia chú trọng minh tâm kiết tính!")
		end
	elseif(Uworld122 == 10) then
		Talk(5,"Uworld122_find","Huyền Bi đại sư! Trên đường lên Hoa Sơn ta thấy có rất nhiều đệ tử Thiếu Lâm đánh nhau chí tử, không biết là vì chuyện gì?","Thiếu Lâm muốn chọn người thích hợp trong các đệ tử người thích hợp để tu luyện 72 tuyệt nghệ tại Tàng Kinh Các. Những kẻ giỏi giang đều từ Đạt Ma Viện của ta và La Hán Đường của Huyền Nan. Đệ tử của La Hán Đường không giống của Đạt Ma Viện,luôn tranh giành địa vị, đại khái câu chuyện là như vậy.","Đạt Ma La Hán đều từ Thiếu Lâm, hà cớ gì phải tranh giành, ai học mà chẳng được!","Đệ tử của ta siêu phàm xuất chúng, chọn ai nhường ai?","Chẳng phải La Hán Đường cũng thuộc Thiếu Lâm sao?")
   elseif(Uworld122 >=20) and (Uworld122 < 30)then
   	Talk(1,"","Đi tìm Huyền Nan đi... ")
   elseif(Uworld122 == 30)then
   	Talk(5,"Uworld122_alow","Đại sư! Huyền Nan đaị sư không nghe ta khuyên giải. Ta đi qua Hoa Sơn thấy rất nhiều cao thủ của Kim quốc mai phục, e rằng có âm mưu gì đó.","Ngươi thấy thật chứ?","Tuyệt không nói dối! ","ÔiNgươi hãy đi nói các đệ tử Đạt ma Viện đừng đánh nhau nữa. Đây là lệnh bài của ta. Nếu thật sự là quân Kim, hy vọng có thể giúp tiểu tự diệt chúng.","Tại hạ xin tuân lệnh.")
	elseif (Uworld122 == 50) and (HaveItem(392) == 0) then
   	Talk(1,"","Thí chủ đã để quên mất lệnh bài nơi lão nạp đây, không có nó e đệ tử Thiếu Lâm không tin")
   	AddEventItem(392)
   	Msg2Player("Nhận lại lệnh Thiếu Lâm tăng chúng ")
   elseif(Uworld122 >= 50) and (Uworld122 <= 60) then
   	Talk(1,"","Có thể thật sự chúng ta đã sai... ")
   elseif (Uworld122 == 65) and (HaveItem(392) == 1) then
   	Talk(4,"U122_finish","Mối nguy hiểm Hoa Sơn đã được hóa giải, may là đến kịp không xảy ra thương vong gì hết.","Bần tăng đã nhận được tin của đệ tử, thật xấu hổ làm sao." ,"Đại sư đừng nên như vậy, trong hiểm nguy mà ngài quả quyết được sự việc đúng là bản sắc anh hùng.","Anh bạn trẻ đừng trêu lão nạp nữa, ngươi hãy đến tìm Huyền Nan đi ông ta có chuyện muốn nói với ngươi đó, ha ha.!")
   else							-- 常规对话
		Talk(1,"","Chưởng môn sư huynh mấy năm nay nghĩ cách chống Kim đến độ lông mi cũng bạc trắng luôn.")
	end
end;

function L20_get()
	Say("Họ đã đi Phục Ngưu sơn Tây. Mấy người này ỷ có vài chiêu đã không xem người Trung Nguyên trong mắt họ.",2,"Để ta đi giáo huấn bọn chúng. /L20_get_yes","E rằng ta không làm được /L20_get_no")
end;

function L20_get_yes()
	Talk(1, "", "Họ từ xa đến cũng xem như là khách, ngươi ra tay phải dè chừng đó.")
	SetTask(7,20*256+64)
--	SetTaskTemp(42,0)			-- 创建临时变量（TaskTemp的ID号为42）（取消临时变量）
	AddNote("Thay Đạt Ma Viện thủ tọa Huyền Bi đại sư giáo huấn năm gã ngỗ ngược. ")
	Msg2Player("Thay Đạt Ma Viện thủ tọa Huyền Bi đại sư giáo huấn năm gã ngỗ ngược. ")
end;

function L20_get_no()
end;

function L20_prise()
	Talk(2,"","Sư thúc! Ta đã thu phục 5 tên man rợ kia, từ nay về sau họ không dám gây sự nữa đâu!","Ngã Phật từ bi! Thiện tai thiện tai!")
	SetTask(7,30*256)
	SetRank(3)
--	AddMagic(15)
	add_sl(30)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	AddNote("Thu phục được năm gã ngỗ ngược, thăng cấp Hộ Tự Kim Cang. ")
	Msg2Player("Chúc mừng bạn! Bạn đã thăng cấp Hộ Tự Kim Cang của Thiếu Lâm tự! Học được võ công Bất Động Minh Vương. ")
end;

function Uworld122_find()
	Talk(1,"","Huyền Bi:... Ngươi hãy đi tìm Huyền Nan đi. ")
	SetTask(122,20)  --设置任务变量20
	Msg2Player("Huyền Bi úp úp mở mở không đáp, bảo bạn đi tìm Huyền Nan hỏi cho rõ. ")
	AddNote("Huyền Bi úp úp mở mở không đáp, bảo bạn đi tìm Huyền Nan hỏi cho rõ. ")
end

function Uworld122_alow()
	AddEventItem(392)
	Msg2Player("Lấy được Thiếu Lâm tăng chúng lệnh. ")
	SetTask(122,50)  --设置任务变量50
	Msg2Player("Đáp ứng Huyền Bi, đến Hoa sơn cứu các đệ tử Thiếu Lâm, giết tướng lĩnh Kim quốc. ")
	AddNote("Đáp ứng Huyền Bi, đến Hoa sơn cứu các đệ tử Thiếu Lâm, giết tướng lĩnh Kim quốc. ")
end

function U122_finish()
	DelItem(392)
	Msg2Player("Giao lại Thiếu Lâm tăng chúng lệnh. ")
	SetTask(122,70)
	Msg2Player("Hòa giải với Huyền Bi, đi tìm Huyền Nan. ")
	AddNote("Hòa giải với Huyền Bi, đi tìm Huyền Nan. ")
end
