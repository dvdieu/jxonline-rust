-- 路人_徐中原.lua
-- By: Dan_Deng(2004-04-13)

Include("\\script\\global\\repute_head.lua")

function main(sel)
	Uworld50 = GetTask(50)
	if (Uworld50 == 10) then
		Talk(8,"Uworld50_10","Ngươi và ta đều là thanh niên, sao lại giống như người già đến đây dạy đời ta hả?","Không! Tất cả chỉ là ấn tượng của cá nhân, bởi vì mỗi người có lập trường riêng khác với cách nghĩ của người khá. Nên ta chỉ muốn nghe suy nghĩ của ngươi về Bạch Doanh Doanh như thế nào thôi.","Doanh Doanh bản chất lương thiện, có lần chúng tôi vào núi sâu săn bắn kiếm thức ăn, cô ấy vì con vật nhỏ bị ta bắn trúng mà đau lòng rơi lệ.","Ngũ Độc giáo dựa vào quân Kim xem chúng ta là kẻ thù, trông cô ta như vậy ngươi không cảm thấy rất khó phân biệt thật giả sao?","Trước đây có thể là như vậy, nhưng sau này cô ấy thấy nhân dân lầm than, thậm chí còn bị quân Kim tàn sát, thì đã tự mình hối cải những việc sai trái trước đây. Cô ấy không có cách nào thuyết phục được anh mình!","Như thế thì  ta hiểu rồi!","Ngươi là người đầu tiên đủ bình tĩnh nghe ta nói về Bạch Doanh Doanh, xin nhờ ngươi giải thích với cha ta và những người khác để họ hiểu.","Cũng không nhất định như vậy! Trước tiên ta chuẩn bị đi Ngũ độc giáo một chuyến để nghe Bạch Doanh Doanh nói chuyện.")
	elseif (Uworld50 == 30) then
		Talk(2,"","Ta đã nói Bạch Doanh Doanh là người thật lòng, mà các ngươi còn chưa tin sao?","Có lẽ như thế! Nhưng ta khuyên ngươi nhất định Cẩn thận! Không nên quá tin tưởng cô ta. Ta sẽ tiếp tục lưu ý hành tung cuả cô ta xem có phải như vậy không.")
	elseif (Uworld50 == 40) and (HaveItem(383) == 1) then		-- 交任务了
		Talk(5,"Uworld50_prise","Vậy.....lẽ nào Bạch Doanh Doanh luôn lừa gạt ta?","Rất tiếc! Nhưng việc cô ấy bí mật cấu kết với quân Kim là có thực!","Vậy là từ trước tới giờ ta luôn bị cô ta lợi dụng, ta thật ngu ngốc!","Từ thiếu hiệp chỉ là nhất thời không xem xét kỹ, bị yêu nữ lợi dụng, tỉnh ngộ là tốt rồi, cũng không nên quá bận tâm làm gì.","Lần này may mắn được khuyên giải, thật không biết cảm ơn thế nào mới phải.")
	elseif (Uworld50 >= 50) then			-- 任务已经完成
		Talk(1,"","Rất cảm ơn ngươi! Nếu không có ngươi giúp đỡ, bây giờ ta đã bị Bạch Doanh Doanh bỏ bùa mê, không chừng đã gây ra sai lầm nghiêm trọng rồi.")
	else
		Talk(1,"","Cô nương tốt như Bạch Doanh Doanh, tại sao ai cũng phản đối?")
	end
end

function Uworld50_10()
	SetTask(50,20)
	Msg2Player("Bạn quyết định đến Ngũ Độc Giáo 1 chuyến, nghe Bạch Doanh Doanh tự mình giải thích. ")
end

function Uworld50_prise()
	Talk(1,"","Như thế này vậy, ta nói cho ngươi những kinh nghiệm khi ta luyện võ, hy vọng ngươi xem nó có tác dụng tham khảo.")
	DelItem(383)
	SetTask(50,50)
	AddProp(1)
	AddVit(1)
	Task88_3 = GetByte(GetTask(88),3) + 1
	if (Task88_3 > 255) then Task88_3 = 255 end
	Task88 = SetByte(GetTask(88),3,Task88_3)
	SetTask(88,Task88)			-- 记录任务得外功点总数
	Msg2Player("Cùng tìm tòi khám phá với Từ Trung Nguyên, ngoại công của bạn đã tăng lên 1 điểm. ")
	i = ReturnRepute(25,60,4)		-- 缺省声望，最大无损耗等级，每级递减
	AddRepute(i)		-- 加声望
end
