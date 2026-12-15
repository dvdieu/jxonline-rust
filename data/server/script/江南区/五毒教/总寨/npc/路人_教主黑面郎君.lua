-- 五毒 路人NPC 教主黑面郎君 出师任务、重返门派任务
-- by：Dan_Deng(2003-08-05)
-- Update：Dan_Deng(2003-10-27)重写重返师门任务，并重新整理脚本

Include("\\script\\global\\skills_table.lua")
Include("\\script\\task\\lv120skill\\head.lua")
Include("\\script\\misc\\daiyitoushi\\toushi_function.lua")	-- 带艺投师
--dinhhq: new lunar year 2011

function main()
	oldMain()
end
function oldMain()
	
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 3) then
		Describe("Tìm ta có việc gì?", 2,
			"Học kỹ năng cấp 120./lvl120skill_learn",
			"Muốn thỉnh giáo việc khác/oldentence"
			);
		return
	end;
	
	oldentence()
end;

function oldentence()
	local UTask_wu = GetTask(10)
	local nFactID = GetLastFactionNumber();

	if (UTask_wu == 70*256) and (GetFaction() == "wudu") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_wu == 70*256) and (GetTask(2) >= 5*256) and (GetTask(2) < 10*256) then		-- 以前接过入门任务的
		SetTask(2,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_wu == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(10,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (GetTask(2) == 70*256) and (GetTask(10) == 70*256) then			-- 转门派错误修正
		SetTask(2,75*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_wu == 80*256 and nFactID == 3 and GetCamp() == 2 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("wudu");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_wu == 70*256 and nFactID == 3 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end
	
	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(3)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_wu = GetTask(10)
	if (GetTask(39) == 10) and (GetBit(GetTask(40),10) == 0) then				-- 世界任务：武林向背
		Talk(1,"","Độc Cô Kiếm muốn liên Tống chống Kim? Có gì hay ho chứ? Bổn giáo và Kim quốc vốn là chỗ liên minh mật thiết. Các ngươisức yếu thế cô như vậy liệu có đương cự nổi không")
		Uworld40 = SetBit(GetTask(40),10,1)
		SetTask(40,Uworld40)
	elseif (GetSeries() == 1) and (GetFaction() == "wudu") then
		if (UTask_wu == 60*256+20) and (HaveItem(222) == 1) then		-- 任务进行中
			Talk(2,"L60_prise","Thuộc hạ đã đoạt lại bảo vật của giáo phái, xin trại chủ xem thử!","Giỏi! Hay lắm! Cực kỳ giỏi Quả nhiên ngươi đã không phụ sự kỳ vọng của ta. Thật không hổ danh của 'ngũ độc giáo phái',Vậy là ngươi có thể thuận lợi xuất sư rồi! Ngày sau nếu có vang danh võ lâm, thì đừng quên nhắc đến tên của bổn giáo nhé ")
		elseif (UTask_wu == 60*256) and (GetLevel() >= 50) then		--出师任务
			Say("Bổn giáo và Nhạn Đãng phái vốn không đội trời chung. 10 năm trước bổn giáo và Nhạn Đãng phái đã tiến hành một cuộc ác chiến. Bổn giáo đã bị ám toán. Tích Độc Chu của bổn giáo đã bị Nhạn Đãng phái cướp đi. Bọn chúng đã đem về động Dương Giác ở Nhạn Đãng sơn. Chuyện này đến này vẫn còn là mối trăn trở của ta. Ngày nào chưa lấy được nó về thì ta chưa thể an lòng. Nếu như ngươi muốn xuất sư thì lại đi đoạt lại Tích Độc Chu về đây cho ta",2,"Thuộc hạ sẽ đem hết tâm sức của mình để mang được báu vật của bổn môn về /L60_get_yes","Đệ tử tài mòn sức kém. Chỉ e không hoàn thành được nhiệm vụ này! /no")
		elseif (UTask_wu == 80*256) then						-- 重返后的自由出入
			Say("Ngươi đang muốn xuất sư phải không? Đúng lúc! Hãy cho giới võ lâm ở Trung Nguyên thấy được sự lợi hại của đệ tử bổn môn ",2,"Dạ! Đa tạ giáo chủ! /goff_yes","Đệ tử tự thấy mình võ nghệ vẫn chưa đủ, e rằng sẽ phụ lòng của giáo chủ! /no")
		else
			Talk(1,"","Đừng có quá coi trọng cái bọn Cái Bang tự xưng là Võ Lâm đệ nhất bang phái kia, Thiếu Lâm mới chính là thiên hạ đệ nhất môn phái! Hừ,cho dù là đệ nhất cao thủ cũng khó mà địch nổi với độc dược tuyệt phẩm của ta")
		end
--	elseif (UTask_wu == 5*256+20) then			-- 转门派完成
--		Talk(1,"defection_complete","黑面郎君：哈哈哈哈，给我好好干，荣华富贵少不了你的！")
--	elseif (GetSeries() == 1) and (GetTask(2) == 5*256+10) and (HaveMagic(76) >= 0) then		-- 叛师入唐门，逐出五毒，收回全部技能
--		Say("黑面郎君：想入唐门？难道本门武功还不够强，你竟然想投奔唐门？",2,"弟子只是想偷学唐门绝技来为本教光大/defection_yes","对不起，弟子知错了/no")
	elseif (GetSeries() == 1) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_wu == 70*256) and ((GetTask(2) < 5*256) or (GetTask(2) == 75*256)) then		-- 重返师门任务
		Say("Ngươi muốn trở lại bổn giáo? Chuyện này nói lớn thì là lớn, mà nói nhỏ thì là nhỏ. Chỉ cần ngươi nắm rõ được những quy luật thì có thể quyết định. ",2,"Xin giáo chủ chiếu cố /return_yes","Xin cho phép đệ tử suy nghĩ thêm một chút /no")
	elseif (GetCamp() == 4) and ((UTask_wu == 70*256+10) or (UTask_wu == 70*256+20)) then			-- 重返过程中。设置为70*256+20，但兼容70*256+10的值
		Say("Những điều ngươi đã nói đó, đã chuẩn bị xong chưa",2,"Chuẩn bị xong rồi /return_complete","Xin hãy cho đệ tử thêm một ít thời gian nữa /return_uncompleted")
	else							-- 常规对话
		Talk(1,"","Cho phép đệ tử trong bổn phái tự hạ độc lẫn nhau là nội định của bổn phái. Kẻ nào cường lực hơn thì sẽ tồn tại")
	end
end;

---------------------- 技能调整相关 ------------------------
--function check_skill()
--	x = 0
--	skillID = 61					-- 五毒棒法
--	i = HaveMagic(skillID)
--	if (i >= 0) then
--		x = x + 1
--		DelMagic(skillID)
--		AddMagicPoint(i)
--	end
--	if (x > 0) then		-- 若有技能发生变化，则踢下线，否则返回继续流程
--		Say("黑面郎君：为师这次闭关苦思数日，将本门武艺作了一番整顿，现在传授于你。你学完后先回去好好休息一番，以免伤到经脉。",1,"多谢师父/KickOutSelf")
--	else
--		return
--	end
--end

--------------------- 转门派相关 ------------------------
function defection_complete()
	Msg2Player("Hoan nghênh bạn gia nhập Ngũ Độc giáo, ngươi đã trở thành Ngũ Độc Đồng Tử rồi ")
	SetRevPos(183,70)		  			--设置重生点
	SetTask(10,10*256)				-- 入门
	SetFaction("wudu")       	--玩家加入门派
	SetCamp(2)
	SetCurCamp(2)
	SetRank(49)
	AddMagic(63)
	Msg2Player("Học được Độc Sa Chưởng ")
	AddNote("Gia nhập Ngũ Độc giáo, Trở thành Ngũ Độc đồng tử, học được Độc Sa Chưởng ")
	Msg2Faction("wudu",GetName().." từ Đường Môn đến gia nhập Ngũ Độc giáo. Lực lượng bổn phái đã mạnh lại càng mạnh!",GetName())
end

--------------------- 重返门派相关 ----------------------
function goff_yes()
	Talk(1,"","Được! Xuất sư rồi đừng làm cho danh tiếng của bổn phái bị ô danh trong võ lâm nhé ")
	SetTask(10,70*256)
	AddNote("Rời Ngũ Độc giáo, tiếp tục chu du giang hồ ")
	Msg2Player("Bạn rời Ngũ Độc giáo, tiếp tục chu du giang hồ ")
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
end

function return_yes()
	Talk(3,"","ở đây đệ tử có 50000 lượng ngân lượng. xin giáo chủ tiếp nhận","Tốt lắm! Ngươi đã có thành ý như vậy, ta cũng khó mà từ chối","Xin cho phép đệ tử đi chuẩn bị vài thứ. ")
	SetTask(10,70*256+20)
	AddNote("Giao nộp 50000 ngân lượng thì có thể trở lại Ngũ Độc Giáo ")
	Msg2Player("Giao nộp 50000 ngân lượng thì có thể trở lại Ngũ Độc Giáo ")
end;

function return_complete()
	if(GetCash() >= 50000) then
		Talk(1,"","ầy! Ngươi bây giờ đã là đệ tử của bổn giáo rồi! Ta sẽ đề bạt ngươi là U Minh Quỷ Vương ")
		Pay(50000)
		SetTask(10,80*256)
		SetRank(80)
--		if (HaveMagic(75) == -1) then
--			AddMagic(71)
--			AddMagic(74)
--			AddMagic(75)
		add_wu(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Bạn học được tuyệt học trấn phái; Ngũ Độc kỳ Kinh, Võ công Thiên Cương Địa Sát. Chu Cáp Thanh Minh ")
--		end
		SetFaction("wudu")
		SetCamp(2)
		SetCurCamp(2)
		AddNote("Đã quay trở lại Ngũ Độc Giáo, tiếp tục tập luyện võ nghệ ")
		Msg2Player(GetName().."Đã quay trở lại Ngũ Độc Giáo, được phong làm U Minh quỷ Vương. ")
	else
		Talk(2,"","Đã muốn xuất sư rồi, nhưng rõ ràng là ngươi chưa chuẩn bị gì cả!","Xin lỗi! Để ta kiểm tra lại.")
	end
end;

function return_uncompleted()
	Talk(1,"","Mau Lên!")
end;

---------------------- 门派任务相关 ---------------------
function L60_get_yes()
	SetTask(10,60*256+10)
	AddNote("Đoạt lại Từ Độc Chu bảo bối của chánh phái vốn đã bị Nhạn Đãng phái cướp đi ")
	Msg2Player("Đoạt lại Từ Độc Chu bảo bối của chánh phái vốn đã bị Nhạn Đãng phái cướp đi ")
end;

function L60_prise()
	Talk(1,"","Thuộc hạ khắc cốt ghi tâm. Tuyệt không dám quên")
	SetTask(10,70*256)
	DelItem(222)
	SetRank(70)
	SetFaction("")
	SetCamp(4)
	SetCurCamp(4)
	AddNote("Đoạt lại Từ độc Chu từ tay của Nhạn Đãng phái, trả lại cho Ngũ Độc Giáo. Hoàn thành nhiệm vụ xuất sư. Được phong là U Minh Quỷ Sứ, thuận lợi xuất sư ")
	Msg2Player("Chúc mừng Bạn! Đã thành công xuất sư. Bạn đã được phong là U Minh Quỷ Sứ ")
end;

function no()
end;
