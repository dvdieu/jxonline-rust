--description: 天忍教日月坛主
--author: yuanlan	
--date: 2003/5/18
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
-- Update: Dan_Deng(2003-08-14)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_tr = GetTask(4)
	Uworld51 = GetTask(51)
	if (Uworld51 == 50) then		-- 洗清冤屈任务进行中
		Talk(5,"Uworld51_55","Bọn phương Nam gian trá, lần này mưu kế ly gián của bọn ta cũng không kém. Ha ha, huynh đệ bọn chúng tương tàn để lộ tuyệt học cho chúng ta biết, Nam triều đã hết nhân tài, còn gì đáng sợ nữa?","Nghe nói lần trước giết vài tên Thiếu Lâm làm bọn chúng và Đường Môn lâm vào khủng hoảng, lần này lại giết thêm.....ừm, Cái Bang trước giờ vẫn chống đối bọn ta, lần này sẽ xử đệ tử Cái Bang. Đúng rồi, sẽ phục kích chúng ở Tiến Cúc động.","Ngươi là ai? Đến đây làm gì?","Tại hạ mới đến, đột nhiên gặp được Thiên hạ đệ tứ cao thủ oai phong lẫm liệt Nhật Nguyệt Đàn Chủ, nhất thời kích động. Lâu rồi không gặp Đàn Chủ, ngày càng thấy oai phong.","Ha ha, ha ha, được lắm.")
	elseif (GetSeries() == 3) and (GetFaction() == "tianren") then
		if (UTask_tr == 20*256) and (GetLevel() >= 20) then
			AddNote("Tại quảng trường Thiên Nhẫn giáo gặp Nhật Nguyệt Đàn chủ Ô Hợp Tát, trả lời câu hỏi của ông ta. ")
			Msg2Player("Tại quảng trường Thiên Nhẫn giáo gặp Nhật Nguyệt Đàn chủ Ô Hợp Tát, trả lời câu hỏi của ông ta. ")
			Talk(8,"L20_get_test","ấy da..Mất hết rồi! Không còn mặt mũi nào nữa.....","Có chuyện gì vậy?","Ta, ta bị ức hiếp rồi!","Ô Đàn Chủ võ công cái thế, ai dám ức hiếp ngài?","Lại một đứa trẻ nữa!","Một đứa trẻ?","Ta vừa gặp một đứa trẻ ở khu rừng phía Đông, tên tiểu quỷ đó hỏi ta một câu, nhưng ta không cách nào trả lời được nên đã thua nó Nhật Nguyệt Song Luân! Chuyện này nếu bị đồn ra ngoài chắc chắn sẽ bị người cười chê. Tuy ta võ công cao cường, nhưng không thể lấy lại được,làm sao còn có thể nhìn mặt ai trên giang hồ nữa?","Vấn đề là thế nào?")
		elseif (UTask_tr == 20*256+10) then 
			L20_get_test()
		elseif (UTask_tr == 20*256+20) then 
			L20_get()
		elseif (UTask_tr == 20*256+80) and (HaveItem(58) == 1 ) then
			L20_prise()
		elseif (UTask_tr == 30*256+20) then	--接到30级任务，要直接切换到秦始皇陵
			Say("Muốn ta đưa ngươi đến lăng Tần Thủy Hoàng không? Không vấn đề gì, chỉ cần 500 lượng thôi!", 2, "Làm phiền đưa ta đi /L30_deliver_yes", "Ta sẽ tự đi! /L30_deliver_no")
		elseif (UTask_tr == 40*256+20) then	--接到40级任务，要直接切换到剑阁中原
			Say("Muốn ta đưa ngươi đến lăng Tần Thủy Hoàng không? Không vấn đề gì, chỉ cần 700 lượng thôi!", 2, "Làm phiền đưa ta đi /L40_deliver_yes", "Ta sẽ tự đi! /L40_deliver_no")
		elseif (UTask_tr >= 20*256+30) and (UTask_tr < 20*256+80) then					--已经接到20级任务，尚未完成
			Talk(1,"","Tên tiểu quỷ đó ở <color=Red>cánh rừng phía Đông<color>, phiền ngươi giáo huấn nó!")
		elseif (UTask_tr >= 30*256) then					--已经完成20级任务，尚未出师
			Talk(1,"","Tuy võ công ngươi không bằng ta, nhưng nếu giúp ta lấy lại được Nhật Nguyệt Song Luân, ta rất cảm kích!")
		else
			Talk(4, "", "Biết ta là ai không? Ta chính là Thiên hạ đệ tứ cao thủ oai phong lẫm liệt Ô Hợp Tát!", "Thiên hạ đệ tứ thôi sao?", "Đúng, đệ nhất chính là Giáo chủ, ngoài Giáo chủ, Gia Luật Tị Ly và Đoan Mộc Duệ ra, võ công của ta là lợi hại nhất! Thế nào? Ngươi có phục không? Nếu không phục ta sẽ cho ngươi nếm sự lợi hại của Nhật Nguyệt Song Luân!", "Được rồi! Được rồi!")
		end
	elseif (GetTask(30) == 5) then		--接到禹王剑任务，要直接切换到华山
		Say("Muốn ta đưa ngươi đến lăng Tần Thủy Hoàng không? Không vấn đề gì, chỉ cần 500 lượng thôi!", 2, "Làm phiền đưa ta đi /W30_deliver_yes", "Ta sẽ tự đi! /W30_deliver_no")
	elseif (UTask_tr >= 70*256) then							--已经出师
		Talk(1,"","Ngươi muốn đi à? Ta sẽ nhớ ngươi đấy, huhuhu.")
	else
		Talk(4, "", "Biết ta là ai không? Ta chính là Thiên hạ đệ tứ cao thủ oai phong lẫm liệt Ô Hợp Tát!", "Thiên hạ đệ tứ thôi sao?", "Đúng, đệ nhất chính là Giáo chủ, ngoài Giáo chủ, Gia Luật Tị Ly và Đoan Mộc Duệ ra, võ công của ta là lợi hại nhất! Thế nào? Ngươi có phục không? Nếu không phục ta sẽ cho ngươi nếm sự lợi hại của Nhật Nguyệt Song Luân!", "Được rồi! Được rồi!")
	end
end;

function L20_get_test()
	Say("Có một con trâu ở hướng Bắc, trước tiên quay về phía phải 3 vòng, rồi quay ra phía sau 3 vòng, sau đó lại quay về phía phải, vậy lúc này đuôi của nó ở hướng nào?", 5, "Hướng đông /L20_get_fail", "Hướng nam /L20_get_fail", "Hướng tây /L20_get_fail", "Hướng Bắc /L20_get_fail", "Hướng xuống đất /L20_get_pre")
end;

function L20_get_fail()
	SetTask(4, 20*256+10)
	Talk(1,"","Vậy là ngươi cũng không biết à, thật là ngốc!")
end;

function L20_get_pre()
	SetTask(4,20*256+20)
	Talk(2, "L20_get", "Ha ha ha, câu đố này thật đơn giản! Bất kể cái đầu hướng về hướng nào, thì cái đuôi cũng hướng xuống đất thôi!", "Ôi! Ngươi thật thông minh! Vậy ngươi giúp ta đi giáo huấn tên nhóc ấy, lấy <color=Red>Nhật Nguyệt Song Luân<color> giúp ta.")
end;

function L20_get()
	Say("Xem như ta cầu xin ngươi đấy, ngươi có giúp không?", 2, "Được, để ta thử /L20_get_yes", "Ta còn có việc khác. /L20_get_no")
end;

function L20_get_yes()
	Talk(1,"","Tốt quá! Tên nhóc đó ở <color=Red>cánh rừng phía Đông<color>, hãy thay ta giáo huấn nó!")
	SetTask(4, 20*256+30)
	AddNote("Nhận nhiệm vụ 'Đứa trẻ thông minh': Tìm đứa trẻ lấy lại cặp Nhật Nguyệt Song Luân cho Ô Hợp Tát. ")
	Msg2Player("Nhận nhiệm vụ 'Đứa trẻ thông minh': Tìm đứa trẻ lấy lại cặp Nhật Nguyệt Song Luân cho Ô Hợp Tát. ")
end;

function L20_get_no()
	Talk(1,"","Nếu ngươi không giúp ta, ta biết tìm ai đây, huhuhu..")
end;

function L20_prise()
	Talk(1,"","Ngươi giúp ta lấy lại Nhật Nguyệt Song Luân, thật đúng là ân nhân cứu mạng của ta! Không, không, người là phụ mẫu tái sinh của ta!")
	SetRank(57)
	DelItem(58)
	SetTask(4, 30*256)
--	AddMagic(137)
	add_tr(30)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Bạn được thăng cấp Thiên Nhẫn Tử Sĩ! Học được võ công ảo ảnh Phi Hồ. ")
	AddNote("Đưa cặp Nhật Nguyệt Song Luân cho Nhật Nguyệt Đàn chủ Ô Hợp Tát, hoàn thành nhiệm vụ Đứa trẻ thông minh. Thăng cấp Tử Sĩ. ")
end;

function W30_deliver_yes()		--禹王剑任务，要直接切换到华山
	if (GetCash() >= 300) then
		Pay(300)
		NewWorld(2, 2288, 4091)
	else
		Talk(1,"","Không tiền bạc nào có thể mua được ta, Thiên hạ đệ tứ cao thủ oai phong lẫm liệt Nhật Nguyệt Đàn Chủ Ô Hợp Tát.")
	end
end;

function W30_deliver_no()
	Talk(1,"","Chút tiền thế này thì mua được gì?")
end;

function L30_deliver_yes()	--天忍30级任务，要直接切换到秦始皇陵
	if (GetCash() >= 500) then
		Pay(500)
		NewWorld(7, 2235, 2847)
	else
		Talk(1,"","Ai cũng biết, không tiền bạc nào có thể mua được ta, Thiên hạ đệ tứ cao thủ oai phong lẫm liệt Nhật Nguyệt Đàn Chủ Ô Hợp Sát.")
	end
end;

function L30_deliver_no()
	Talk(1,"","Đã nghe qua câu phá tài tiêu tai chưa? Chút tiền thế này thì mua được gì? Cẩn thận kẻo mất mạng trên đường đấy!")
end;

function L40_deliver_yes()	--40级任务，要直接切换到剑阁中原
	if (GetCash() >= 700) then
		Pay(700)
		NewWorld(43, 1695, 3200)
	else
		Talk(1,"","Ai cũng biết, không tiền bạc nào có thể mua được ta, Thiên hạ đệ tứ cao thủ oai phong lẫm liệt Nhật Nguyệt Đàn Chủ Ô Hợp Sát.")
	end
end;

function L40_deliver_no()
	Talk(1,"","Đi đường cẩn thận nhé, ha ha!")
end;

----------------------- 世界任务 --------------------------
function Uworld51_55()
	SetTask(51,55)
	Msg2Player("Nghe lén Ô Hợp Tát tự nói chuyện. Chuyện này quả nhiên là do Thiên Nhẫn giáo làm. Nhanh chóng quay lại báo cáo tin tức. ")
end
