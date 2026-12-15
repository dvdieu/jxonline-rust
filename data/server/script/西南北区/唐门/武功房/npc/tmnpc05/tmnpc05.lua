--description: 唐门唐鹤 10级任务 
--author: yuanlan	
--date: 2003/3/10
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
--Dan_Deng(2003-07-24), 加入重返门派任务
-- Update: Dan_Deng(2003-08-13)
-- Update: Dan_Deng(2003-09-21)重新设计重返门派与镇派绝学相关（取消与此脚本相关部份）

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_tm = GetTask(2);
	Uworld51 = GetTask(51)
	if (Uworld51 == 40) then		-- 洗清冤屈任务进行中
		Talk(6,"Uworld51_50","Chuyện ngươi muốn giúp Nhất Trần ta đã biết rồi.","Tại sao Đường Cừu môn chủ lại có thành kiến với Nhất Trần công tử vậy? Tốt xấu gì cũng là con ruột của mình?","Nhất Trần nhiều lần muốn thay đổi gia quy, làm cho Môn chủ không vui, lại thêm Bất Nhiễm muốn tranh quyền, hay nói xấu Nhất Trần trước mặt Môn chủ.","Thật ra chuyện Cao tăng Thiếu Lâm gặp nạn lần này theo ta nghĩ có liên quan với Kim quốc. Kim quốc luôn xem phái Thiếu Lâm là cái gai trong mắt. Mấy ngày trước ta nhận được thông báo nói Thiên Nhẫn giáo bí mật thâu tóm các bí cấp tuyệt học môn phái ở Trung Nguyên.","Có chuyện này à? Vậy Thiên Nhẫn giáo là đối tượng bị nghi ngờ nhiều nhất?","Đúng vậy! Ta phải ở đây, việc dò la tin tức giao cho ngươi.")
	elseif (GetFaction() == "tangmen") and (GetSeries() == 1) then
		if (UTask_tm == 10*256+80) and (HaveItem(36) == 1) then		--10级任务完成
			L10_prise()
		elseif (UTask_tm == 10*256) and (GetLevel() >= 10) then				--10级任务启动
--			DelItem(36)							--防止重接任务后，玩家捡起任务道具
			Say("Tối qua khi Đệ tử Bổn tọa đến <color=Red>Thành Đô Phủ<color> hành sự, đã kẻ trộm lấy mất ám khí độc môn <color=Red>Ma Vũ châm<color>, chuyện này khiến Chưởng môn nổi trận lôi đình, ai giúp Bổn toa lấy lại Ma Vũ châm sẽ được trọng thưởng! ", 2, "Tìm giúp /L10_get_yes", "Ta không quan tâm!/L10_get_no")
		elseif (UTask_tm > 10*256) and (UTask_tm < 20*256) then					--已经接到10级任务，尚未完成
			Talk(1,"","<color=Red>Ma Vũ châm<color> bị mất ở <color=Red>Thành Đô Phủ<color>, ngươi có thể vào thành âm thầm điều tra. Đúng rồi! Ngươi vẫn chưa thấy qua <color=Red>Ma Vũ châm<color> phải không? Toàn thân nó có màu đen, giống như cây kim của con muỗi.")
		elseif (UTask_tm >= 20*256) then					--已经完成10级任务，尚未出师
			Talk(1,"","Ngươi quả là có bản lĩnh, có thể giúp Đường Môn tìm lại Ma Vũ châm, chỉ cần ngươi cố gắng tương lai nhất định sẽ rộng mở.")
		else
			Talk(1,"","Hai vị cộng tử Bổn môn bất hòa, mặc dù không nói ra nhưng việc này không xử lý tốt nhất định sẽ có hậu hoạn. Không biết Môn chủ có dự tính gì?")
		end
	else								--普通对话
		Talk(1,"","ám khí Bổn môn vang danh giang hồ, luận về võ công cũng không thua kém phái khác.")
	end
end;

function L10_get_yes()
	Talk(1,"","<color=Red>Ma Vũ châm<color> bị mất ở <color=Red>Thành Đô Phủ<color>, ngươi có thể vào thành âm thầm điều tra. Đúng rồi! Ngươi vẫn chưa thấy qua <color=Red>Ma Vũ châm<color> phải không? Toàn thân nó có màu đen, giống như cây kim của con muỗi.")
	SetTask(2, 10*256+20)
	AddNote("Gặp Đường Hạc ở Võ Công phòng, nhận nhiệm vụ <color=Red>đi Thành Đô tìm Ma Vũ Châm.<color> ")
	Msg2Player("Nhận nhiệm vụ Ma Vũ Châm, đi Thành Đô tìm Ma Vũ Châm. ")
end;

function refuse()
	Talk(1,"","ám khí Bổn môn bị mất, làm sao nói không liên quan đến ngươi?")
end;

function L10_prise()
	Talk(1,"","Ngươi quả nhiên có bản lĩnh, có thể giúp Bổn môn tìm lại Ma Vũ châm. Được! Bổn tọa sẽ dạy ngươi vài chiêu, nhìn kỹ đây! ")
	DelItem(36)
	SetRank(26)
	SetTask(2, 20*256)
--	AddMagic(43)
--	AddMagic(347)
	add_tm(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	AddNote("Trở về Võ Công phòng, giao Ma Vũ Châm cho Đường Hạc, hoàn thành nhiệm vụ, thăng làm Tráng đinh. ")
	Msg2Player("Giao Ma Vũ Châm tìm được cho Đường Hạc, hoàn thành nhiệm vụ Ma Vũ Châm, thăng là Đường Môn Tráng đinh. Học được Đường Môn ám khí, Địa Diệm Hỏa. ")
end;

----------------------- 世界任务 --------------------------
function Uworld51_50()
	SetTask(51,50)
	Msg2Player("Đường Hạc suy đoán là việc này có liên quan với Thiên Nhẫn Giáo, nhờ bạn đi dò la tin tức. ")
end
