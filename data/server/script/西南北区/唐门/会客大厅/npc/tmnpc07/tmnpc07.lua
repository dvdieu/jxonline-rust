--description: 唐门唐仇 20级任务、出师任务 
--author: yuanlan	
--date: 2003/3/11
--Dan_Deng(2003-07-22), 加入门派任务的等级要求
--Dan_Deng(2003-07-24), 加入重返门派任务
-- Update: Dan_Deng(2003-08-13)
-- Update: Dan_Deng(2003-09-21)重新设计重返门派与镇派绝学相关
-- Update：Dan_Deng(2003-10-27)为重返师门任务加入取消任务功能，以及与新门派对应

Include("\\script\\global\\skills_table.lua")
Include("\\script\\task\\lv120skill\\head.lua")
Include("\\script\\misc\\daiyitoushi\\toushi_function.lua")	-- 带艺投师
--dinhhq: new lunar year 2011

function main()
	oldMain()
end

function oldMain()
	
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 2) then
		Describe("Tìm ta có việc gì?", 2,
			"Học kỹ năng cấp 120./lvl120skill_learn",
			"Muốn thỉnh giáo việc khác/oldentence"
			);
		return
	end;
	
	oldentence()
end;

function oldentence()
--	if (check_skill() == 0) then
--		return
--	end
	local UTask_tm = GetTask(2);
	local nFactID = GetLastFactionNumber();
	
	if (UTask_tm == 70*256) and (GetFaction() == "tangmen") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_tm == 70*256) and (GetTask(10) >= 5*256) and (GetTask(10) < 10*256) then		-- 以前接过入门任务的
		SetTask(10,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_tm == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(2,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_tm == 80*256 and nFactID == 2 and GetCamp() == 3 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("tangmen");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_tm == 70*256 and nFactID == 2 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end

	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(2)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_tm = GetTask(2);
	local Uworld51 = GetTask(51)
	if (GetTask(39) == 10) and (GetBit(GetTask(40),2) == 0) then				-- 世界任务：武林向背
		if (GetSex() == 0) then
			Talk(1,"","Đường Môn tổ sư giáo huấn đệ tử không được can dự chuyện ngoài. Đường Cừu ta không dám trái lời. Nhờ công tử đây chuyển lời xin lỗi đến Độc cô Minh chủ.")
		else
			Talk(1,"","Đường Môn tổ sư giáo huấn đệ tử không được can dự chuyện ngoài. Đường Cừu ta không dám trái lời. Nhờ công tử đây chuyển lời xin lỗi đến Độc cô Minh chủ.")
		end
		Uworld40 = SetBit(GetTask(40),2,1)
		SetTask(40,Uworld40)
	elseif (Uworld51 == 30) then				-- 洗清冤屈任务进行中
		Talk(4,"Uworld51_40","Môn chủ, tại hạ nghe nói người có thành kiến với công tử Nhất Trần. Hiện giờ hắn đang bị người hiểu lầm.","Đây là chuyện của Đường gia, không liên quan đến ngươi!","Môn chủ, công tử Nhất Trần chính là con ruột của ông..!","Hừ! Tiễn khách! ")
	elseif (Uworld51 == 80) and (HaveItem(377) == 1) then				-- 洗清冤屈任务：已经夺回秘笈
		Talk(8,"Uworld51_90","Môn chủ,chuyện Thiếu Lâm cao tăng gặp nạn ta đã tra rõ! Sau khi Thiên Nhẫn giáo đoạt được Bí kiếp của bổn giáo,đã lén ám toán những Thiếu Lâm cao thủ. Bí kiếp này do Bất Nhiễm công tử tiết lộ ra ngoài!","Cái gì? Sao lại như vậy được?","Bất Nhiễm lo ngại Nhất Trần là con trưởng, e rằng tương lai có thể sẽ giành lấy ngôi vị Chưởng môn. Vì thế mà hắn thường liên lạc với Bạch công tử mật sứ Kim Quốc, trộm sách cho Thiên Nhẫn giáo!","Sau khi Thiên Nhẫn giáo có được sách này, đã phái 2 tên cao thủ đi ám sát Thiếu Lâm cao thủ. Lần này khi họ đang chuẩn bị ám sát Cái Bang cao thủ. Tại hạ sẽ đi hạ thủ họ và đoạt về Bí kiếp của bổn môn, xin môn chủ đừng bận tâm.","Bất nhiễmlại có chuyện như vậy à?Mắt ta mù rồi nên nuôi nhầm nghịch tử!","Môn chủ bớt giận, suy cho cùng Bất Nhiễm công tử chỉ nhất thời hồ đồ. Tại hạ dám xin môn chủ tha cho hắn 1 lần!","Tên đại nghịch bất đạo dám làm cái chuyện quay lưng chống lại bổn môn, tội chết không tha và đừng hòng kế thừa ngôi vị Chưởng môn.","Nhờ ngươi thay ta an ủi Nhất Trần, hóa ra ta đã trách lầm hắn!")
	elseif (GetFaction() == "tangmen") and (GetSeries() == 1) then
		if ((UTask_tm >= 20*256+60) and (UTask_tm <= 20*256+70) and (HaveItem(41) == 1)) then		-- 20级任务完成
			Talk(5, "L20_prise", "Đây chẳng phải là Kim Hạng Khuyên của U muội muội sao? Sao nó lại ở đây?", "Đây là vật mà sư cô nhờ tại hạ trao cho Chưởng Môn, bà đã tha thứ cho Chưởng môn rồi!", "U muội muội thật đã tha thứ cho ta? Có thật nàng muốn hồi gia? Chính ngươi thuyết phục nàng à?", "Chuyện này là do Đại sư huynh an bài, đệ tử chẳng biết làm gì cả?", "Dù ngươi có nói sao, nhưng ngươi đã giúp ta mở ra niềm vui cho cuộc đời này. Công lao rất lớn, ta sẽ không bạc đãi ngươi.")
		elseif (UTask_tm == 60*256+60) and (HaveItem(49) == 1) then		-- 出师任务完成
			Talk(3, "L60_prise", "Chưởng môn, trong Trúc Tơ động ta tìm được thanh kiếm cùn này. Nó có phải là Thất Tinh Tuyệt Mệnh Kiếm trong truyền thuyết nhắc tới?", "Không sai. Đây chính là Thất Tinh Tuyệt Mệnh Kiếm! Tuy bề ngoài tầm thường nhưng giá trị của nó chính là ở chỗ ngươi đã chọn nó.Ngươi đã thuận lợi xuất sư!", "Bạn đã được phong làm Thiên thủ thần vệ của Đường Môn. Từ hôm nay có thể tự do hành hiệp giang hồ!Có thể chọn gia nhập vào môn phái khác tiếp tục học nghệ, cũng có thể tự lập bang hội mở rộng thế lực giang hồ, hoặc làm độc khách hành oai phong lẫm liệt! Giang hồ kiếm hiệp, trời cao đất rộng, hy vọng bạn sẽ tiếp tục phát triển tiền đồ của mình")
		elseif (UTask_tm == 60*256+70) then				--出师任务
			Talk(3, "L60_fail", "Là Thất Tinh Tuyệt Mệnh Kiếm ta cần à?", "............", "Ngươi đã bị tiền tài báu vật mê hoặc, làm sao ta yên tâm để ngươi xuất sư đây? Không chừng có một ngày ngươi vì cái lợi lớn hơn mà quay lưng phản lại bổn môn!")
		elseif (UTask_tm == 60*256+80) then
			if (GetCash() >= 20000) then
				Talk(1,"","Thấy ngươi thật tâm hối lỗi, ta sẽ cho ngươi thêm một cơ hội. Hãy đến Trúc Tơ Động lấy về Thất Tinh Tuyệt Mệnh Kiếm.")
				Pay(20000)
				SetTask(2, 60*256+20)
				AddNote("Trả 20000 lượng, cầu xin chưởng môn tha thứ, đến Trúc Tơ động lấy Thất Tinh Tuyệt Mệnh kiếm. ")
				Msg2Player("Trả 20000 lượng, cầu xin chưởng môn tha thứ, đến Trúc Tơ động lấy Thất Tinh Tuyệt Mệnh kiếm. ")
			else
				Talk(1,"","Hối lỗi không thể nói suôn, mau lấy tiền nộp ra rồi mới nói chuyện với ta!")
			end
		elseif (UTask_tm == 60*256+90) then
			if (GetCash() >= 40000) then
				Talk(1,"","Hừ! Ta sẽ cho ngươi thêm một cơ hội. Hãy đi Trúc Tơ Động lấy về Thất Tinh Tuyệt Mệnh Kiếm..")
				Pay(40000)
				SetTask(2, 60*256+20)
				AddNote("Trả 40000 lượng, cầu xin chưởng môn tha thứ, đến Trúc Tơ động lấy Thất Tinh Tuyệt Mệnh kiếm. ")
				Msg2Player("Trả 40000 lượng, cầu xin chưởng môn tha thứ, đến Trúc Tơ động lấy Thất Tinh Tuyệt Mệnh kiếm. ")
			else
				Talk(1,"","Này! Mau nộp ra 4 vạn lượng, rồi đi Trúc Tơ Động lấy về Thất Tinh Tuyệt Mệnh Kiếm.. ")
			end
		elseif ((UTask_tm == 60*256) and (GetLevel() >= 50) and (GetFaction() == "tangmen")) then				--出师任务启动
			Say("Khi ngươi ở bổn môn học thêm, thầy phải thử thách ngươi. Nơi rừng trúc sâu thẳm ở hướng Đông có 1 <color=Red>Trúc Tơ động<color>. Nếu ngươi có thể đến <color=Red>Trúc Tơ động<color> lấy về 1 thanh <color=Red> Thất Tinh Tuyệt Mệnh Kiếm <color> là có thể thuận lợi xuất sư!", 2, "Tiếp nhận kiểm tra /L60_get_yes", "Tạm không tiếp nhận /no")
		elseif (UTask_tm == 80*256) then						-- 重返后的自由出入
			Say("Lại hoài niệm về sóng gió giang hồ sao?",2,"Vâng, xin môn chủ cho đệ tử được hành tẩu giang hồ. /goff_yes","Đệ tử tập luyện còn chưa đủ, phải nỗ lực luyện công. /no")
		elseif (UTask_tm > 20*256) and (UTask_tm < 20*256+60) then					--已经接到20级任务，尚未完成
			Talk(1,"","Không biết U muội muội cuộc sống ra sao? Mãi đến hôm nay nàng vẫn không chịu tha thứ cho ca ca này!")
		elseif (UTask_tm >= 30*256) and (UTask_tm <= 60*256) then					--已经完成20级任务，尚未接到出师任务
			Talk(1,""," Ngươi đã giúp ta tìm lại được nguồn vui, ta sẽ không bạc đãi ngươi!")
		elseif (UTask_tm > 60*256) and (UTask_tm < 70*256) then					--已经接到出师任务，尚未完成
			Talk(1,"","Chỉ cần đến <color=Red>Trúc Tơ động<color> lấy về 1 thanh <color=Red> Thất Tinh Tuyệt Mệnh Kiếm <color> thì xem như ngươi trãi qua thử thách xuất sư!")
		else					--已经入门，尚未接20级任务（缺省对话）
			Talk(1,"","Kỹ năng của bổn môn từ trước dến nay không truyền ra ngoài. Nếu đệ tử môn hạ có người tiết lộ tuyệt kỹ, sẽ chiếu theo môn quy mà hành xử, quyết không nương tay!")
		end
--	elseif (GetTask(10) == 5*256+10) then		-- 转门派到五毒教
--		Say("唐仇：想投入五毒？须知本门不许带艺另投，除非你先自行废去本门绝艺。你不再重新考虑一下吗？",2,"不错，我意已决/defection_yes","我还是不去五毒算了/defection_no")
	elseif (GetSeries() == 1) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_tm == 70*256) and (GetTask(10) < 5*256) then		-- 重返师门任务
		Say("Lần này trở về, ngươi muốn quay lại Đường Môn sao?",2,"Tuân lệnh!/return_yes","Không. /return_no")
	elseif (GetCamp() == 4) and ((UTask_tm == 70*256+10) or (UTask_tm == 70*256+20)) then		-- 重返师门任务中
		Say("Đã chuẩn bị đủ 5 vạn lượng chưa?",2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/return_uncompleted")
	elseif (Uworld51 >= 90) then			-- 已经完成“洗清冤屈”任务
		Talk(1,"","Tên súc sinh Bất Nhiễm cuối cùng đã phụ ta!")
	elseif (UTask_tm == 70*256) and (GetFaction() ~= "tangmen") then							--已经出师
		Talk(1,"","Sau khi ngươi xuất sư, đừng để người ta xem thường công phu của bổn môn!")
	else
		Talk(1,"","Người đời đều xem Đường Môn là Long Đàm Hổ Huyệt. Xem Đường Cừu ta là tên ma đầu hỷ nộ vô thường. Hừ! Có can hệ gì chứ?")
	end
end;
---------------------- 技能调整相关 ------------------------
function check_skill()
	x = 0
	skillID = 51					-- 青木功
	i = HaveMagic(skillID)
	if (i >= 0) then
		x = x + 1
		DelMagic(skillID)
		AddMagicPoint(i)
	end
	if (GetFaction() == "tangmen") and (GetTask(2) == 80*256) and (HaveMagic(253) == -1) then		-- 重返师门且无新技能
		AddMagic(253)
		Msg2Player("Bạn học được Ngự Độc Thực Cốt. ")
		Say("Ta đã nhiều ngày bế quan khổ luyện, chế tạo ra 1 chiêu Ngũ Độc Thực Cốt, nay ta truyền lại cho ngươi! Sau khi ngươi học xong, phải chú ý nghỉ ngơi, để tránh tổn thương kinh mạch!",1,"Đa tạ sư phụ /KickOutSelf")
		return 0
	elseif (x > 0) then		-- 若有技能发生变化，则踢下线，否则返回继续流程
		Say("Ta đã nhiều ngày bế quan khổ luyện, chế tạo ra 1 chiêu Ngũ Độc Thực Cốt, nay ta truyền lại cho ngươi! Sau khi ngươi học xong, phải chú ý nghỉ ngơi, để tránh tổn thương kinh mạch!",1,"Đa tạ sư phụ /KickOutSelf")
		return 0
	else
		return 1
	end
end

------------------------ 重返门派相关 -------------------------
function goff_yes()
	Talk(1,"","Được, hãy đi đi! Nên nhớ không thể kết giao với gian tà.")
	SetTask(2,70*256)
	AddNote("Ra khỏi Đường môn, lại đi hành tẩu giang hồ. ")
	Msg2Player("Bạn rời khỏi Đường môn, lại đi hành tẩu giang hồ. ")
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
end

function defection_yes()			-- 转派，收回原门派武功技能
-- 刷掉技能
	n = 0
	i=45; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 霹雳弹
	i=43; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 唐门暗器
	i=44; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 唐门刀法
	i=47; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 夺魂镖
	i=48; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 心眼
	i=50; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 追心箭
	i=51; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 青木功（已取消）
	i=54; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 漫天花雨
	i=55; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 淬毒术
	i=57; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 冰魄寒光
	i=58; x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 天罗地网
	i=249;x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 小李飞刀
	i=253;x = HaveMagic(i); if (x ~= -1) then n = n + x end; DelMagic(i)			-- 驭毒蚀骨
	AddMagicPoint(n)
-- 刷完技能后继续转门派流程
	SetTask(10,5*256+20)
	SetTask(2,75*256)				-- 为原门派作个标记
	SetRank(66)
	if (GetRepute() < 200) then
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống "..GetRepute().."điểm!")
		AddRepute(-1 * GetRepute())
	else
		Msg2Player("Vì hành vi bất trung với môn phái, danh vọng của bạn giảm xuống 200 điểm! ")
		AddRepute(-200)
	end
	AddNote("Đường Cừu thu hồi võ công Đường Môn của bạn, hủy bỏ chức danh Lục Các Trưởng Lão. Bây giờ bạn có thể gia nhập Ngũ Độc Giáo rồI. ")
	Msg2Player("Đường Cừu thu hồi võ công Đường Môn của bạn, hủy bỏ chức danh Lục Các Trưởng Lão. Bây giờ bạn có thể gia nhập Ngũ Độc Giáo rồI. ")
	Talk(1,"KickOutSelf","Đề phòng tiết lộ tuyệt học của bổn môn, ngươi đã quyết lòng muốn gia nhập Ngũ Độc, ta đành phải thu hồi tuyệt kỹ Đường môn của ngươi!")
end

function defection_no()
	AddNote("Bạn từ bỏ ý định gia nhập Ngũ Độc Giáo. ")
	Msg2Player("Bạn từ bỏ ý định gia nhập Ngũ Độc Giáo. ")
	SetTask(10,1*256)			-- 为企图叛师做个标记，以备将来不时之需
end

function return_yes()
	Talk(3,"","Đúng! Đệ tử trên giang hồ chưa lập nên công danh gì, muốn xin các vị thúc bá chỉ giáo thêm!","Chiếu theo môn quy, ngươi phải nộp 5 vạn lượng để trùng phản bổn môn!","Dạ! Để đệ tử chuẩn bị một chút!")
	SetTask(2,70*256+20)
	AddNote("Giao nạp 50000 lượng bạc thì lập tức có thể quay lại Đường môn ")
	Msg2Player("Giao nạp 50000 lượng bạc thì lập tức có thể quay lại Đường môn ")
end;

function return_no()
	Talk(2,"","Ta muốn tự mình phiêu bạt giang hồ thêm 1 thời gian nữa.","Đã như thế, ngươi hãy tự mình bảo trọng!")
end;

function return_complete()
	if(GetCash() >= 50000) then
		Talk(1,"","Hay lắm! Ngươi đã thành tâm như vậy! Ta sao nỡ từ chối!")
		Pay(50000)
		SetTask(2,80*256)
		SetRank(76)
--		if (HaveMagic(48) == -1) then
--			AddMagic(249)
--			AddMagic(58)
--			AddMagic(341)
--			AddMagic(48)
		add_tm(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Bạn đã học được tuyệt học trấn phái: Tâm Nhãn, võ công Tiểu Lý Phi Đao, Thiên La Địa Võng, Tán Hoa Tiêu. ")
--		end
		SetFaction("tangmen")
		SetCamp(3)
		SetCurCamp(3)
		AddNote("Đã quay lại Đường Môn, đứng trong hàng ngũ ")
		Msg2Player(GetName().."Quay lại Đường Môn, được thăng là Lục Các trưởng lão. ")
	else
		Talk(2,"","Ngươi rõ là còn chưa chuẩn bị xong!","Xin lỗi! Để ta kiểm tra lại.")
	end
end;

function return_uncompleted()
	Talk(1,"","Không sao, tiếp tục chuẩn bị đi!")
end;

----------------------- 20级任务 -----------------------
function L20_prise()
	DelItem(41)
	SetRank(27)	
	SetTask(2, 30*256)
--	AddMagic(303)
	add_tm(30)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Bạn đã được thăng làm Đường Môn Hộ Viện, được học võ công Độc Thích Cốt ")
	AddNote("Giao Kim Hạng quyển cho Đường Cừu chưởng môn, hoàn thành nhiệm vụ Đường U. Được thăng làm Hộ Viện. ")
end;

----------------------- 出师任务 --------------------------
function L60_get_yes()
	SetTask(2, 60*256+20)
	AddNote("Tại đại sảnh ( 508, 322) , gặp Đường Cừu, nhận <color=red>nhiệm vụ xuất sư<color>, tới Trúc Tơ Động thu hồi Thất Tinh Tuyệt Mệnh Kiếm. ")
	Msg2Player("Tại đại sảnh gặp Đường Cừu, nhận nhiệm vụ xuất sư, tới Trúc Tơ Động thu hồi Thất Tinh Tuyệt Mệnh Kiếm. ")
end;

function L60_prise()
	DelItem(49)
	Msg2Player("Chúc mừng bạn học thành tài có thể xuất sư! Bạn được phong là Thiên Thủ Thần Vệ.. Danh vọng tăng thêm 120 diểm. ")
--	AddGlobalCountNews(GetName().."艺成出师，告别各位同门行走江湖。", 1)
	Msg2SubWorld("Đường Môn"..GetName().."Thành tài xuất sư, từ biệt các huynh muội đồng môn để hành tẩu giang hồ. ")
	AddRepute(120)
	SetRank(66)
	SetTask(2, 70*256)
	SetFaction("")				    			--玩家退出唐门
	SetCamp(4)
	SetCurCamp(4)
	AddNote("Trở về Đường Môn, giao Thất Tinh Tuyệt Mệnh Kiếm cho Đường Cừu chưởng môn, hoàn thành nhiệm vụ xuất sư. Được thăng làm Thiên Thủ Thần Vệ. ")
end;

function L60_fail()
	Say("Chưởng môn tức giận rồi, bạn phải làm sao đây?", 2, "Tiền đến tay rồi mà còn xui xẻo /L60_faila", "Xin chưởng môn lượng thứ. /L60_failb")
end;

function L60_faila()
	SetTask(2,60*256+90)
	Talk(1,"","Này! Mau đưa 4 vạn lượng rồi cút về Trúc Tơ động lấy Thất Tinh Tuyệt Mệnh Kiếm về cho ta!")
end;

function L60_failb()
	SetTask(2,60*256+80)
	Talk(1,"","Thấy ngươi thật tâm hối lỗi, ta sẽ cho ngươi thêm một cơ hội. Lập tức nộp 2 vạn lượng ra, rồi đi Trúc Tơ Động lấy về Thất Tinh Tuyệt Mệnh Kiếm.")
end;

----------------------- 世界任务 --------------------------
function Uworld51_40()
	SetTask(51,40)
	Msg2Player("Xem ra không có cách nào khuyên Đường Cừu, bạn định đi tìm sư phụ Đường Hạc của Đường Nhất Trần giải quyết chuyện này ")
end

function Uworld51_90()
	DelItem(377)
	SetTask(51,90)
	Msg2Player("Chân tướng rõ ràng, Đường Cừu cuối cùng biết rằng đã hiểu lầm Đường Nhất Trần. Mau đem tin tức báo cho Nhất Trần công tử. ")
	AddNote("Chân tướng rõ ràng, Đường Cừu cuối cùng biết rằng đã hiểu lầm Đường Nhất Trần. ")
end

function no()
end
