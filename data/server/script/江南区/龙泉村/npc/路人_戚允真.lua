-- 龙泉村　路人　戚允真
-- by：Dan_Deng(2003-09-16)
-- 五毒教90级任务
-- update by xiaoyang(2004\4\13)

Include("\\script\\global\\repute_head.lua")

Include("\\script\\item\\skillbook.lua")

function main()
	Uworld124 = GetTask(124)
	Uworld37 = GetByte(GetTask(37),2)
	if(Uworld124 < 10) and (GetLevel() >= 90) and (GetReputeLevel(GetRepute()) >= 5) and (Uworld37 == 127) and (GetFaction() ~= "wudu") then
		Talk(6,"Uworld_wuget","Tại Long Tuyền thôn, bạn gặp được Uy Duẫn Chânphát hiện ra điện mạo của hắn rất kỳ quái. Da trên mặt của hắn xanh xám, nhăn nhúm lại trong thật gớm ghiếc. Nhưng hình như vẫn lộ vẻ bi thương, cùng khổ ","Vị đại ca này! Phải chăng đang có chuyện không vui?","Khà! Khà! Bằng hữu hãy mau đi đi! Khà! Khà!","Ta nhìn thấy da mặt của ngươi tái xanh, toàn thân co rúm, phải chăng đã bị trúng độc?","Đã bị ngươi nhận ra như vậy rồi thì ta cũng không còn gì phải giấu. Tại hạ bị trúng độc Âm dương Tiếu của Âm Lang độc dược. Bây giờ cứ 3 giờ thì lại phát tán một lần, cười đến toàn thân biến dạng, nam nữ bất phân, hình dạng quái thú, súc vật cũng không dám đến gần. Cười đến khi thân khô khốc lại, sống không bằng chết ","Rốt cuộc là ai đã dùng thứ kịch độc này để hại ngươi?")
	elseif(Uworld124 == 40) and (HaveItem(387) == 1) then
		Talk(5,"Uworld_wufinish","Uy Huynh thuốc giải ở đây, hãy mau uống đi!","Oa! Đã thoải mái nhiều! Đa tạ đại hiệp cứu mạng. Uy mỗ này làm trâu làm ngựa cũng khó mà báo đáp! ","Diệt trừ bọn ác,là bổn phận của những người hành tẩu giang hồ. Không cần phải lưu tâm! ","Ngày nay nhân tâm thác loạn. Những người hiệp nghĩa như huynh lại càng hiếm thấy. Không giấu gì huynh, ta chính là đệ tử của Ngũ Độc giáo, tiếp tay cho bọn ác. Cuối cùng lại bị tên Vân Lão tặc biến ta thành một công cụ để cho hắn thử độc. Nhân sinh bách khổ ta đều đã nếm qua hết ","Người tốt hồi tâm vẫn chưa muộn, mong ngươi sao này sẽ dùng lòng từ bi mà đối nhân sử thế ","Đại hiệp yên tâm! Trãi qua chuyện này, ta nhất định sẽ không ác tâm hại người nữa ")
	elseif(Uworld124 > 10) and (Uworld124 < 40) then
		Talk(1,"","Khà khà khà khà. ")
	else
		Talk(1,"","Ngươi có nghe nói đến chuyện bức 'địa đồ sơn hà xã tắc' gì đó không? Có thật là có bức địa đồ đó không? Nếu như có được nó trong tay rồi thì vinh hoa phú quý hưởng cả mấy đời cũng không hết ")
	end
end

function Uworld_wuget()
	if (GetCamp() == 0) and (GetTask(75) < 255) then		-- 白名未学野球拳的，不允许接任务
		Talk(1,"","Khà khà!. xem cái tướng đi không cản được gió của ngươi, nói ra chuyện này có hữu ích gì đâu, hay là thôi vậy. Khà khà... ")
	else
		Say("Ngũ Độc giáo, Vân Bất Tà...",2,"Ngươi đợi đấy, ta sẽ dạy cho ngươi biết thế nào là chính đạo /Uworld_wduok","Vân Bất Tà cả đời dùng độc, ta không muốn gây tới hắn để chết, ngươi tự giữ mình đó /Uworld_wduno")
	end
end

function Uworld_wduok()
	SetTask(124,10)
	Msg2Player("Đáp ứng Uy Duẫn Chân, đi tìm Vân Bất Tà để lấy thuốc giải độc Âm Dương Tiếu ")
	AddNote("Đáp ứng Uy Duẫn Chân, đi tìm Vân Bất Tà để lấy thuốc giải độc Âm Dương Tiếu ")
end

function Uworld_wduno()
end

function Uworld_wufinish()
	DelItem(387)
	if (GetTask(10) >= 70*256) and (GetTask(10) ~= 75*256) then				-- 是五毒出师的，可以学到技能
		Talk(2,"","ở đây có một quyển 'Mật dược Kinh 'của Ngũ Độc giáo, xin tặng cho đại hiệp, xin chớ chối từ ","Vậy thì ta cũng không khách sáo! Ta sẽ nghiên cứu quyển mật kinh này, để có thể giải cứu cho thiên hạ ")
		if (HaveMagic(353) == -1) then		-- 必须没有技能的才给技能
			AddMagic(353,1)
		end
		if (HaveMagic(355) == -1) then		-- 必须没有技能的才给技能
			AddMagic(355,1)
		end
		if (HaveMagic(390) == -1) then		-- 必须没有技能的才给技能
			AddMagic(390)
		end
		CheckIsCanGet150SkillTask()
		Msg2Player("Luyện được kỹ năng: Âm Dương Thực Cốt, Huyền Âm Trảm, Đoạn Cân Hủ Cốt ")
		SetTask(124,255)
	else
		SetTask(124,245)								--获得声望的设置变量245
	end
   add_repute = ReturnRepute(30,100,4)			-- 声望奖励：最大30点，从100级起每级递减4%
   AddRepute(add_repute)
   Msg2Player("Đem được thuốc giải về cho Uy Duẫn Chân, hoàn thành nhiệm vụ, danh vọng của bạn tăng thêm "..add_repute.."điểm.")
   AddNote("Đem được thuốc giải về cho Uy Duẫn Chân, hoàn thành nhiệm vụ ")
end
