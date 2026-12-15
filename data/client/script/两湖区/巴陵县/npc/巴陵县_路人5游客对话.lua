--两湖区 巴陵县 路人5游客对话
--巴陵县新手任务：古老太的宝贝
--suyu
-- Update: Dan_Deng(2003-08-10)

function main(sel)
	UTask_world19 = GetTask(47);
	if (UTask_world19 == 2) then
		if HaveItem(183) == 1 then
			Say("Ô ô ô! Cái gì kia! Bạn trẻ có bức thư pháp kia, có thể nhượng lại cho ta được không, giá cả có thể thương lượng, bức thư pháp này là của Phạm Văn Chính Công nổi tiếng đấy!",2,"Bán /yes","Không bán /no")
		else
			Talk(1,"","Ôi!...Bao giờ thì ta mới có thể tìm được một bức thư pháp quý như thế này?")
		end
	else
		i = random(0,3)
		if (i == 0) then
			Talk(1,"","Động Đình hồ này còn được gọi là 'Vân Mộng Trạch', phía Bắc giáp Trường Giang, Nam giáp bốn con sông Tương, Tư, Nguyên, Phong, danh hiệu là 'Bát Bách Lý Động Đình Hồ'. ")
		elseif (i == 1) then
			Talk(1,"","Động Đình hồ rộng mênh mông, núi non chót vót, đặc điểm lớn nhất là ngoài hồ có hồ, trong hồ có núi,cá nhiều vô số, lau sậy um tùm, nước trời một sắc, hải âu bay lượn. Xuân thu tứ quý luôn thay đổi. ")
		elseif (i == 2) then
			Talk(1,"","Du khách?Phạm Văn Chính Công trong bài 'Nhạc dương lầu ký' có viết?'Dữ quan phu Ba Lăng thắng trạng,tại Động Đình nhất hồ. Hàm viễn sơn, Thôn Trường Giang, hạo hạo thang thang, hoành vô tế nhai?triều huy tịch âm, khí tượng vạn thiên',Động Đình hồ này xứng đáng được tôn là 'Thiên hạ đệ nhất Động'!")
		else
			Talk(1,"","Ôi!...Bao giờ thì ta mới có thể tìm được một bức thư pháp quý như thế này?")
		end
	end
end;

function yes()
	i = 100 * (random(0,5)+10)
	Talk(2,"","Nếu ngươi đã đồng ý bán cho ta, thì không được đổi ý đấy! Để xem ta còn bao nhiêu tiền, 5, 10, 15, 20... ","Tốt rồi, đưa ngươi "..i.."ngân lượng.")
	DelItem(183)
	Earn(i)
	SetTask(47, 3)
	Msg2Player("Đưa bức thư pháp cho người du khách, lấy được "..i.."ngân lượng.")
	AddNote("Đưa bức thư pháp cho nguời du khách, hoàn thành nhiệm vụ. ")
end;

function no()
	Talk(1,"","Có thể nghĩ lại không? Ta thật lòng rất muốn có bức thư pháp này. ")
end;
