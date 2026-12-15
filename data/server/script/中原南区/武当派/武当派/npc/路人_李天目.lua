-- 中原南区\武当派\武当派\npc\路人_李天目.lua
-- by xiaoyang(2004\4\15) 武当90级任务

Include("\\script\\global\\repute_head.lua")

Include("\\script\\item\\skillbook.lua")

function main()
Uworld129 = GetTask(129)
Uworld31 = GetByte(GetTask(31),1)
	if (Uworld129 < 10) and (GetReputeLevel(GetRepute()) >= 5) and (GetLevel() >= 90) and (GetFaction() ~="wudang") and (Uworld31 ==127) then
		Talk(2,"Uworld129_interchange","Lý đạo trưởng tuổi trẻ tài cao! Tại hạ ngưỡng mộ đã lâu! Xin được thỉnh giáo!","Nếu nói đến si mê võ học, cả Võ Đang này không ai hơn sư đệ Chu Vân Tuyền. Ngươi hãy đi tìmhuynh ấy đi!")
   elseif (Uworld129 == 20)then
   	Talk(9,"Uworld129_interchange2"," Lý đại hiệp! Tại hạ muốn lên núi học võ. Sư huynh Chu Vân Tuyền bảo tôi đến tìm ông.","Đại hiệp ta không dám nhận!","Vậy à? Sao Tại hạ không cảm thấy vậy?","Hôm nay gặp nhau, xem như là có duyên phận vậy!","Tại hạ muốn thỉnh giáo Lý huynh quan điểm về nội ngoại gia?","Nội tức ngoại lực phải tương hợp, lực do khí sinh, khí nhân lực dũng, phối hợp lẫn nhau. Xét từ mục đích của người học võ mà nói, vẫn là lấy khí làm chủ. Luyện khí chỉ luyện tâm, tâm tịnh tắc sinh, vô dục tắc cương","Được nghe những lời đó, ắt hẳn phải mất 10 năm đèn sách!","Các hạ tuổi trẻ tài cao, hà tất phải khiêm tốn như vậy!","Thật sự Chu huynh quá xem trọng tại hạ! Tại hạ sẽ cố gắng!")
	elseif (Uworld129 == 40)then
		Talk(10,"Uworld129_interchange3","Chu huynh bất ngờ nhận được thư nhà, đã xuống núi rồi! Ta đến để báo lại cho ngươi.","Thư nhà? Ngươi đã từng xem qua nội dung chưa?","Đại khái sư huynh nói cha mẹ ở nhà rất nhớ, nên lập tức xuống núi 1 chuyến.","Hỏng rồi! ","Sao?","Trước đây Chu sư huynh từ nhỏ lên núi, đã rất lâu không liên hệ người nhà. Lúc Tống Kim giao binh, thiên hạ đại lọan, nhân dân lầm than. Sư phụ đã phái người điều tra, nhưng không có tin tức của cha mẹ sư huynh. Lá thư đó có thể là giả.","Vậy thế nào mới là tốt!","May nhờ Các hạ thông báo kịp thời, bây giờ vẫn còn kịp. Ngươi hãy đến Phục Ngưu sơn, âm thầm bảo vệ Chu sư huynh.","Tại hạ đã nghe danh Võ Đang từ lâu,có thể có cơ hội giúp đỡ thật là vinh hạnh!","Theo lời trong thư nói nhà Chu huynh ở cạnh Thiên Tâm động.")
	elseif (Uworld129 == 60) and (GetFaction() ~= "wudang") then
		Talk(6,"Uworld129_finish","Huynh quả thật không hổ danh! Đúng là âm mưu của Thiên Nhẫn giáo.","Xem ra quân Kim đã bắt đầu động thủ. Chu sư huynh ta không biết thế nào rồi?","Bị thương không nhẹ, nhưng tính mạng đã được bảo toàn. E rằng phải nghỉ ngơi một thời gian!","Thiên Mục không biết cám ơn đại ân của huynh đối với Võ Đang? Ta tặng huynh một cuốn Võ Đang mật tịch.","Vạn lần không nên! Hành hiệp trượng nghĩa là bổn phận của tôi.")
	else
		Talk(1,"","Không cầu gì hơn! Chỉ hy vọng Võ Đang tai qua nạn khỏi!")
	end
end

function Uworld129_interchange()
	if (GetCamp() == 0) and (GetTask(75) < 255) then		-- 白名未学野球拳的，不允许接任务
		Talk(1,"","Nhưng ngươi vốn không biết võ công, chắc gì Chu sư đệ chịu nói chuyện với ngươi?")
	else
		SetTask(129,10)  --任务启动
		Msg2Player("Lý Thiên Mục để ngươi tìm Chu Vân Tuyền học hỏi võ nghệ. ")
		AddNote("Lý Thiên Mục để ngươi tìm Chu Vân Tuyền học hỏi võ nghệ. ")
	end
end

function Uworld129_interchange2()
	SetTask(129,30)  --设置任务变量30
	Msg2Player("Lý Thiên Mục để ngươi khuyên Chu Vân Tuyền không quá say mê võ đạo. ")
	AddNote("Lý Thiên Mục để ngươi khuyên Chu Vân Tuyền không quá say mê võ đạo. ")
end

function Uworld129_interchange3()
	SetTask(129,50)  --设置任务变量50
	Msg2Player("Nhận lời Lý Thiên Mục đi Tây ám Trung Phục Ngưu sơn bảo vệ Chu Vân Tuyền. ")
	AddNote("Nhận lời Lý Thiên Mục đi Tây ám Trung Phục Ngưu sơn bảo vệ Chu Vân Tuyền. ")
end

function Uworld129_finish()
	if (GetTask(5) >= 70*256) and (GetTask(5) ~= 75*256) then
		Talk(2,"","Ta đưa nó cho ngươi vì hy vọng ngươi có thể phát dương quang đại, như thế võ lâm Trung nguyên lại có thêm 1 phần lực lượng chống Kim.",".....Vậy được! Tại hạ xin nhận!")
		if (HaveMagic(365) == -1) then		-- 必须没有技能的才给技能
			AddMagic(365,1)
		end
		if (HaveMagic(368) == -1) then		-- 必须没有技能的才给技能
			AddMagic(368,1)
		end
		CheckIsCanGet150SkillTask()
		Msg2Player("Học được kỹ năng Thiên Địa Vô Cực, Nhân Kiếm Hợp Nhất ")
		SetTask(129,255)
	else
	   SetTask(129,245)  --获得声望的设置变量245
	end
   add_repute = ReturnRepute(30,100,4)			-- 声望奖励：最大30点，从100级起每级递减4%
   AddRepute(add_repute)
   Msg2Player("Cứu Chu Vân Tuyền, nhiệm vụ hoàn thành. Danh vọng của bạn tăng thêm "..add_repute.."điểm.")
   AddNote("Cứu Chu Vân Tuyền, nhiệm vụ hoàn thành. Nhiệm vụ hoàn thành ")
end
