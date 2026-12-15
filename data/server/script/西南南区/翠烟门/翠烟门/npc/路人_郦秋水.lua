-------------------------------------------------------------------------
-- FileName		:	路人_郦秋水.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-27 14:40:10
-- Desc			:	翠烟90级任务？？
-------------------------------------------------------------------------

Include("\\script\\task\\newtask\\master\\zhongli\\zhonglitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\dailogsys\\dailog.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	if getn(tbDailog.tbOptionList) > 0 then
		tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", old_main)
		tbDailog:Show()
	else
		old_main()
	end
end
function old_main()
	Uworld126 = nt_getTask(126)
	Uworld1002 = nt_getTask(1002)
	Say(" Người sống trên đời cần phải biết trân trọng hạnh phúc.",3,
		"Ta đến làm nhiệm vụ chính tuyến/branch_branchliqiushui",
		"Ta đến làm nhiệm vụ cấp 90/tasknpc_nity",
		"Không hỏi nữa!/no")
end

function tasknpc_nity()
Uworld126 = nt_getTask(126)
	if (Uworld126 == 10) and (HaveItem(391) == 1) then
		Talk(4,"Uworld126_lose","Lệ tiểu thư! Cô có thư!","Đoàn Tư Thành cũng có ngày hối hận? Quá trễ rồi! Ta chẳng còn tin tưởng vào đàn ông nữa.","Cô nương hà tất phải cố chấp, tục ngữ có câu 'Sĩ biệt tam nhật, đương quát mục tương khan', lẽ não không thể cho Đoàn công tử một cơ hội sao?","Cho hắn cơ hội? Lúc hắn rời xa ta sao hắn không cho ta một cơ hội không? Ta không muốn nói nữa, ngươi rảnh rỗi thì hãy đi tìm Chưởng môn, bà ta thích nói những chuyện này.")
	elseif (Uworld126 == 10) then			-- 没有书信
		Talk(3,"","Lệ tiểu thư! Cô có thư!","Thư gì vậy?","à! Ta để quên ở chỗ Đoàn Tư Thành.")
	elseif (Uworld126 == 30)then
   	Talk(3,"Uworld126_cant","Lệ tiểu thư!",".....","Xem ra phải quay lại gặp Đoàn công tử tìm biện pháp mới được.")
   elseif (Uworld126 == 60)then
   	Talk(12,"Uworld126_beleive","Lệ tiểu thư! Không xong rồi! ","Vội cái gì! Có gì từ từ nói.","Đoàn công tử.","Hắn thế nào?","Đoàn công tử vì bảo vệ cô bị kẻ thù đánh trọng thương, tính mạng đang nguy hiểm!","Ngươi không cần bịa đặt, ta quyết không tin ngươi đâu!","Tại hạ lấy danh tiếng của mình trên giang hồ ra bảo đảm, ta không gạt cô nương đâu..","Chẳng lẽ.....Tư Thành. Qua nhiều năm như thế rồi ngươi hà tất phải thay ngươi khác chịu trận, những năm gần đây tính tình ta đã thay đổi, đã tạo ra nhiều hận thù, ngươi không có võ công thật là chuốc khổ vào thân.","Nếu ngày ấy cô chịu tha thứ cho hắn thì đâu đến nỗi.","Mấy ngày này ta không sao ngủ được, trong lòng luôn nghỉ về y, bây giờ y đang ở đâu?","Đại Lý!","Ta sẽ đến đó ngay, tất cả những thù hận đã kết thúc!")	
   elseif (Uworld126 > 10) and (Uworld126 < 60) then				-- 任务中的缺省对话
   	Talk(1,"","Ta và Tư Thành không liên can gì nhau, ngươi đừng lắm lời! ")
   else
   	Talk(1,"","Môn chủ không thể thành thân với Đường Nhất Trần, như thế sẽ phạm môn quy.....")
   end
end

function Uworld126_lose()
	DelItem(391)
	nt_setTask(126,20)
	Msg2Player("Sau khi xem thư, Lệ Thu Thủy không chút xúc động, bạn quyết định đi tìm Doãn Hàm Yên giúp đỡ.")
	AddNote("Sau khi xem thư, Lệ Thu Thủy không chút xúc động, bạn quyết định đi tìm Doãn Hàm Yên giúp đỡ.")
end

function Uworld126_cant()
	nt_setTask(126,40)
	Msg2Player("Lệ Thu Thủy không nghe lời khuyên, bạn quyết định trở về tìm Đoàn Tư Thành.")
	AddNote("Lệ Thu Thủy không nghe lời khuyên, bạn quyết định trở về tìm Đoàn Tư Thành.")
end

function Uworld126_beleive()
	nt_setTask(126,70)
	Msg2Player("Trong lòng Lệ Thu Thủy vẫn còn vương vấn Đoàn Tư Thành, quyết định đi gặp mặt hắn lần cuối! Kế hoạch thành công.")
	AddNote("Trong lòng Lệ Thu Thủy vẫn còn vương vấn Đoàn Tư Thành, quyết định đi gặp mặt hắn lần cuối! Kế hoạch thành công.")
end

function branch_branchliqiushui()
	Uworld1002 = nt_getTask(1002)
   	liqiushui()
end

function no()
end