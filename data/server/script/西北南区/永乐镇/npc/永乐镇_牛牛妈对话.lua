--description: 永乐镇_牛牛妈
--author: wangzg
--date: 2003/7/18
--modify 2003/7/21 wangzg
--update 2003/7/22 yuanlan
-- Update: Dan_Deng(2003-08-07)

function main(sel)
	UTask_world37=GetTask(65)
	if ((UTask_world37==0) and (GetLevel() >= 2)) then		-- 要求等级超过2级
		Say("Thằng Ngưu Ngưu nhà ta cứ thích làm đại hiệp, bây giờ lại không biết đã chạy đi đâu rồi… ",2,"Đừng lo lắng, ta giúp tẩu tìm /yes", "Tìm không ra /no")
	elseif (UTask_world37==2) then
		Talk(1,"","Đừng lo lắng, ta giúp tẩu tìm nó!")
	else
		Talk(1,"","Khắp nơi ngày càng không yên bình, con ta lại không nghe lời, thật là buồn lòng!")
	end
end;

function yes()
	Talk(1,"","Ngươi thật là người tốt, vậy thì làm phiền giúp ta nhé!")
	SetTask(65,2)
	AddNote("Nhận nhiệm vụ: giúp mẹ Ngưu Ngưu tìm con trai ")
	Msg2Player("Nhận nhiệm vụ: giúp mẹ Ngưu Ngưu tìm con trai ")
end

function no()
end
