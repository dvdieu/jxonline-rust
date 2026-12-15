--description: 新手村_鲁爷
--author: wangzg	
--date: 2003/7/21
---70	UTask_world42
--update 2003/7/24 yuanlan
-- Update: Dan_Deng(2003-08-07)
-- Update: Dan_Deng(2003-09-09) 修改装备属性生成方式

Include("\\script\\global\\itemhead.lua")

function main()
	UTask_world42=GetTask(70)
	if (UTask_world42==0) then
		Say("Sống trên đời, không có sách hay để xem thì thật là buồn chán! Lão Cát Gia ở phía nam trấn có một quyển sách hay, nhưng ta không thể mặt dày mày dặn đến mượn hắn được", 2, "Ta giúp ông đi mượn /yes", "Muốn xem sách cũng phải đi mượn. /no")
	elseif (UTask_world42==2) then
		Talk(1,"","Vậy thì cảm tạ ngươi trước! Cát lão đầu đang ở phía nam trấn này.")
	elseif (UTask_world42==4) then
		Talk(2, "step2", "Cát Gia nói muốn dùng 'Di Kiên Chí'đổi 'Kê Thần lục'","Lão hồ ly đó, muốn làm khó ta đây! Được rồi! Phiền ngươi mang đưa cho hắn.")
	elseif ((UTask_world42 == 6) and (HaveItem(189) == 0)) then		-- 书丢了
		Talk(1,"","Bạn trẻ! Dám liều như thế! Tại sao lại ném sách ở chỗ ta mà bỏ chạy")
		AddEventItem(189)
		Msg2Player("Được Di Kiên Chí ")
	elseif ((UTask_world42==8) and  (HaveItem(188) == 1)) then
		Talk(3, "WTask70_prise", "Lỗ đại gia! Đây là quyển sách ngài cần.", "Thế thì tốt quá.","Đây có sợi Ngưu bì yêu đái, ta không dùng, tặng cho ngươi")
	else
		Talk(1,"","Bạn trẻ! Sống trên đời cần phải đọc nhiều sách, không nên suốt ngày múa đao múa kiếm")
	end
end;

function yes()
	Talk(1,"","Vậy thì cảm tạ ngươi trước! Cát lão đầu đang ở phía nam trấn này.")
	SetTask(70,2)
	AddNote("Nhận nhiệm vụ giúp Lỗ gia đến trấn nam gặp Cát gia mượn sách. ")
	Msg2Player("Nhận nhiệm vụ giúp Lỗ gia đến trấn nam gặp Cát gia mượn sách. ")
end

function no()
end

function step2()
	AddEventItem(189)
	Msg2Player("Được Di Kiên Chí ")
	SetTask(70,6)
	AddNote("Từ chỗ Lỗ gia lấy được Di Kiên Chí. ")
end

function WTask70_prise()
	DelItem(188)
	p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
	AddItem(0,6,0,1,random(0,4),GetLucky(), p1,p2,p3,p4,p5,p6)
	SetTask(70,10)
	AddRepute(5)		-- 加声望5点
	AddNote("Mang Kê Thần Lục đưa cho Lỗ gia, hoàn thành nhiệm vụ, được một miếng thắt lưng da trâu. ")
	Msg2Player("Nhận được miếng thắt lưng da trâu. ")
	Msg2Player("Danh vọng của bạn tăng thêm 5 điểm ")
end
