--description: 新手村_朱嫂
--author: wangzg	
--date: 2003/7/22
--update 2003/7/25 yuanlan
-- Update: Dan_Deng(2003-08-07)

function main()
	UTask_world46=GetTask(74)
	if (UTask_world46==0)  then
		Say("Ngươi có thấy ông chồng quỷ nhà ta chạy đi đâu không? Ôi! Hôm nay cũng không chịu ở nhà, vừa nói hai câu ông ta đã chạy mất, chắc lại đi uống rượu đâu đó rồi. Ngươi có thể giúp ta tìm ông ta về không?", 2, "Được, ta sẽ giúp /yes", "Không quan tâm đến chuyện vợ chồng người khác /no")
	elseif (UTask_world46==2)  then
		Talk(1,"","Lão ấy chắc lại đi uống rượu đâu đó rồi!")
	else
		Talk(1,"","Lão bá tánh chúng tôi, không cần thăng quan cũng không cần phát tài, chỉ cần một cuộc sống bình an là đủ. ")
	end
end

function yes()
	Talk(1,"","Lão ấy chắc lại đi uống rượu đâu đó rồi!")
	SetTask(74,2)
	AddNote("Nhận nhiệm vụ: Giúp Chu Tẩu tìm chồng. ")
	Msg2Player("Nhận nhiệm vụ: Giúp Chu Tẩu tìm chồng. ")
end

function no()
end
