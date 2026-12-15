-- 少林 路人NPC 罗汉堂首座玄难 少林出师任务
-- by：Dan_Deng(2003-08-04)
-- update by xiaoyang(2004\4\15) 少林90级任务

Include("\\script\\global\\repute_head.lua")

Include("\\script\\item\\skillbook.lua")

function main()
	UTask_sl = GetTask(7)
	Uworld122 = GetTask(122)
--	if (UTask_sl == 70*256) and (Uworld122 == 245) then		-- 白名做完90级任务后又入了门派的，直接给技能
--		Talk(1,"","玄难：阿陀陀佛，施主果然英雄出众，这里有少林绝艺一部，望你勤加练习，不仅要成为本寺，更要成为中原武林的栋梁。")
--		AddMagic("金龙探爪")
--		AddMagic("横扫千军")
--		AddMagic("无相斩")
--		Msg2Player("学会少林技能金龙探爪、横扫千军、无相斩")
--		SetTask(122,255)
	if(GetSeries() == 0) and (GetFaction() == "shaolin") then
		if((UTask_sl == 60*256+10) and (HaveItem(217) == 1) and (HaveItem(215) == 1) and (HaveItem(216) == 1) and (HaveItem(214) == 1)) then		-- 任务完成
			L60_prise()
		elseif((UTask_sl == 60*256) and (GetLevel() >= 50)) then		--出师任务启动
			Say("Theo quy tắc bổn môn, phàm đệ tử muốn xuất sư của bổn môn đều phải trải qua thử nghiệm 108 La Hán Trận, ngươi có muốn xông ải không?",2,"Đồng ý /L60_get_yes","Không muốn luyện /L60_get_no")
		else							-- 常规对话
			Talk(1,"","Thiếu Lâm thân tại Kim quốc, hồn hướng Nam triều. Phương trượng sư huynh u uất như vậy cũng đúng thôi!")
		end
	elseif (Uworld122 == 20) then
		Talk(4,"Uworld122_censure","Huyền Nhân đại sư! Đệ tử Thiếu Lâm đang đánh lôi đài tại Hoa Sơn, như vậy sẽ làm tổn hại danh tiếng của Thiếu Lâm đó.","Tiểu tử nào đến đây vậy? Chuyện của Thiếu Lâm không cần ngươi xen vào đâu. Đi đi!","Tại hạ ngang qua Hoa Sơn thấy bóng dáng của cao thủ Kim Quốc, e rằng quý phái bị mai phục đó.","Đệ tử tục gia của Thiếu Lâm trải dài khắp Kim Quốc, Quân Kim nếu có động thủ trước không lẽ ta không biết sao? Đừng nói những lời sàm bậy nữa nếu không đi ta không khách sáo đâu đó!")
   elseif (Uworld122 >= 30) and (Uworld122 < 60) then
   	Talk(1,"","Còn đứng đây nữa à! Muốn ta ra tay hả?") 
   elseif (Uworld122 == 70) then
   	Talk(7,"U122_prise","Đại sư","","Đại sư?","Thôi thôi! Là ta sai rồi! Huyền Nan xưa nay không cúi đầu với ai! Nay xin nhận lỗi với tiểu huynh đệ đây!","Ai da! Đại sư! Ta không dám nhận đâu!","Sao lại không? Các hạ đã có công cứu các đệ tử trong lúc dầu sôi lửa bỏng, thật có ơn tái tạo.","Đại sư dám làm dám nhận, tiểu tử đây bái phục.")
	else
		Talk(1,"","Ngươi biết thế nào là 'Thiền Quyền Quy Nhất' không? Đó là chỉ võ học Thiếu Lâm bát đại tinh thông, lấy võ tu thiền!")
	end
end;

function L60_get_yes()
	Talk(1,"","Lối vào La Hán Trận nằm phía sau tượng Phật, hãy vào đó lấy: tràng hạt, thiền trượng, Mộc ngư, bát nhà sư 4 tín vật này sau đó theo lối vào trở ra. Từ mình lo liệu nhé!")
	SetTask(7,60*256+10)
	AddNote("Nhận nhiệm vụ xuất sư Thiếu Lâm: Vào La Hán Trận tìm 4 món tín vật: Niệm Châu, Thiền trượng, Mộc Ngư, Bát Vu. ")
	Msg2Player("Nhận nhiệm vụ xuất sư Thiếu Lâm: Vào La Hán Trận tìm 4 món tín vật: Niệm Châu, Thiền trượng, Mộc Ngư, Bát Vu. ")
end;

function L60_get_no()
end;

function L60_prise()
	Talk(2,"","Chúc mừng ngươi đã xông qua được 108 La Hán Trận, ngươi có thể xuất sư, về sau hành tẩu giang hồ, cứu tế giúp người, hành hiệp trượng nghĩa, không được có võ sanh kiêu, nhớ lấy đó!","Đệ tử xin ghi nhớ!")
	DelItem(217)
	DelItem(215)
	DelItem(216)
	DelItem(214)
	SetRank(62)
	SetTask(7,70*256)
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
	AddNote("Trong La Hán Trận tìm được 4 món tín vật giao cho Huyền Nan, hoàn thành nhiệm vụ xuất sư. Thăng chức Vô Lượng Thích Tôn, thuận lợi xuất sư. ")
	Msg2Player("Chúc mừng Bạn xuất sư! Bạn đã được phong làm Vô Lượng Thích Tôn ")
end;

function Uworld122_censure()
	SetTask(122,30)  --设置任务变量为30
	Msg2Player("Huyền Nan không chú ý đến bạn, bạn chỉ có thể đi tìm Huyền Bi. ")
	AddNote("Huyền Nan không chú ý đến bạn, bạn chỉ có thể đi tìm Huyền Bi. ")
end

function U122_prise()
   if(GetTask(7) >= 70*256) and (GetTask(7) ~= 75*256) then			-- 是天王弟子或出师弟子
		Talk(2,"Huyền Nan: Kim quốc đang tiếp tục động binh, võ lâm Trung Nguyên sẽ lại có một phen kinh thiên động địa. ở đây lão tăng có một quyển 'Thiếu Lâm Tuyệt kỹ', tặng cho tiểu hữu, hy vọng ngươi chăm chỉ luyện công, không chỉ trở thành đệ tử của bổn tự mà cò có thể là ","Sự răn dạy của đại sư, tiểu tử sao không dám tuân theo!")
		if (HaveMagic(318) == -1) then		-- 必须没有技能的才给技能
			AddMagic(318,1)
		end
		if (HaveMagic(319) == -1) then		-- 必须没有技能的才给技能
			AddMagic(319,1)
		end
		if (HaveMagic(321) == -1) then		-- 必须没有技能的才给技能
			AddMagic(321,1)
		end
		CheckIsCanGet150SkillTask()
		Msg2Player("Học được kỹ năng Thiếu Lâm: Đạt Ma Độ Giang, Hoành Tảo Thiên Quân, Vô Tướng Trảm. ")
		SetTask(122,255)
	else
	   SetTask(122,245)  --获得声望的设置变量245
	end
   add_repute = ReturnRepute(30,100,4)			-- 声望奖励：最大30点，从100级起每级递减4%
   AddRepute(add_repute)
   Msg2Player("")
   Msg2Player("Cứu Thường, Lý hai người, hợp giải cùng thiền tăng, hoàn thành nhiệm vụ Thiếu Lâm. Danh vọng của bạn tăng thêm. "..add_repute.."điểm.")
   AddNote("Cứu xuất Thường, Lý hai người, hợp giải cùng thiền tăng, hoàn thành nhiệm vụ Thiếu Lâm. ")
end
