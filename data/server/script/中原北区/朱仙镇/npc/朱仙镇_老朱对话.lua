--description: 新手村_老朱
--author: wangzg	
--date: 2003/7/22
--update 2003/7/25 yuanlan
-- Update: Dan_Deng(2003-08-07)

function main()
	UTask_world46=GetTask(74)
	if (UTask_world46==2) then
		Talk(3, "select", "Lão là Lão Chu?", "ợ~ chuyện gì?", "Phu nhân lão trượng gọi lão quay về.")
	elseif (UTask_world46==10) then
		Talk(1,"","Ta nghĩ đã thông, mấy năm nay cuộc sống không dễ dàng gì, không có gì thì đừng quấy rối ta.")
	else
		Talk(1,"","Tiểu huynh đài, đừng nghe lời người phụ nữ kia, bị bọn Man Di thống trị, làm sao có được cuộc sống thái bình?")
	end
end

function select()
	Say("ợ ~ đừng nhắc đến mụ dạ xoa ấy, ta làm việc gì mụ ấy cũng muốn quản, ta uống chút rượu cũng không được à?", 2, "Khuyên can /reason","Không quan tâm đến chuyện vợ chồng người khác /no")
end

function reason()
	Talk(2, "prise", "Tu mười năm mới được ngồi chung thuyền, tu trăm năm mới nằm chung gối, đã là vợ chồng đó là duyên phận, lão hãy về làm hòa với vợ đi.","…..ừm, thôi Được!cũng là vợ chồng già cả rồi, ta sẽ không cãi nhau với vợ nữa.")
end;

function prise()
	Talk(1,"","Ta đợi chút mới quay về, ở đây có ít thuốc trị thương, xem ra ngươi là người luyện võ, ta tặng ngươi đó.")
	SetTask(74,10)
	AddItem(1,0,0,1,0,0)
	AddItem(1,0,0,1,0,0)
	AddItem(1,0,0,1,0,0)
	AddRepute(5)
	AddNote("Thuyết phục thành công lão Chu về nhà, hoàn thành nhiệm vụ. ")
	Msg2Player("Thuyết phục thành công lão Chu về nhà, hoàn thành nhiệm vụ. ")
	Msg2Player("Được ba gói Kim Thương dược ")
	Msg2Player("Danh vọng của bạn tăng thêm 5 điểm ")
end

function no()
end
