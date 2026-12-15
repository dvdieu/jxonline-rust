--两湖区 巴陵县 路人6俞九州对话
Include("\\script\\misc\\eventsys\\eventsys.lua")
Include("\\script\\dailogsys\\dailog.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName,tbDailog , nNpcIndex)
	if getn(tbDailog.tbOptionList) > 0 then
		tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", old_main)
		tbDailog:Show()
	else
		old_main()
	end
end
function old_main()
	i = random(0,2)

	if (i == 0) then
		Say("Ngày trước Đại Thánh Thiên Vương khởi binh tại Động Đình hồ,thế thiên hành đạo, diệt bạo cứu chúng sinh,được dân yêu mến, làm triều đình rất lo sợ, phái binh tiêu diệt. Thiên Vương quân ít địch đông, bị bắt sau đó đã hy sinh ",0)
		return
	end

	if (i == 1) then
		Say("Khi Thiên Vương bị giết, Dương công tử của ngài đang tại ngoại học nghệ, không thể về nhìn mặt. Khi quay lại Động Đình Hồ, tập hợp anh em nghĩa quân, lập ra Thiên Vương Bang. ",0)
		return
	end

	if (i == 2) then
		Say("Dương công tử võ nghệ cao cường, tài trí hơn người, Thiên Vương Bang dưới bàn tay lãnh đạo của anh ta, ngày càng phát triển, rất được lòng của lão bá tánh. Nhưng từ trước đến giờ ta chưa từng được thấy mặt tật của Dương công tử,nghe nói đó là một thiếu niên khôi ngô tuấn tú. ",0)
		return
	end;

end;

