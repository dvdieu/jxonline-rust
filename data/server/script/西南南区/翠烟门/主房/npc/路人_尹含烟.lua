-- 翠烟门 掌门尹含烟 10级任务、50级任务、出师任务、重返师门任务
-- by：Dan_Deng(2003-07-25)
-- Update: Dan_Deng(2003-09-24)重新设计重返门派与镇派绝学相关
-- Update：Dan_Deng(2003-10-27)重写重返师门任务，并重新整理脚本

Include("\\script\\global\\skills_table.lua")
Include("\\script\\global\\repute_head.lua")
Include("\\script\\task\\lv120skill\\head.lua")
Include("\\script\\misc\\daiyitoushi\\toushi_function.lua")	-- 带艺投师

Include("\\script\\item\\skillbook.lua")

function main()
	
	if (GetLevel() >= 120 and GetTask(LV120_SKILL_STATE) ~= 19 and GetLastFactionNumber() == 5) then
		Describe("Tìm ta có việc gì?", 2,
			"Học kỹ năng cấp 120./lvl120skill_learn",
			"Muốn thỉnh giáo việc khác/oldentence"
			);
		return
	end;
	
	oldentence()
end;

function oldentence()
	local UTask_cy = GetTask(6)
	local nFactID = GetLastFactionNumber();

	if (UTask_cy == 70*256) and (GetFaction() == "cuiyan") then			-- 回师错误修正
		SetFaction("")
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_cy == 70*256) and (GetTask(1) >= 5*256) and (GetTask(1) < 10*256) then		-- 以前接过入门任务的
		SetTask(1,0)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_cy == 80*256) and (GetCamp() == 4) then			-- 回师错误修正
		SetTask(6,70*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (GetTask(1) == 70*256) and (GetTask(6) == 70*256) then			-- 转门派错误修正
		SetTask(1,75*256)
		Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
		return
	elseif (UTask_cy == 80*256 and nFactID == 5 and GetCamp() == 3 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("cuiyan");
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	elseif (UTask_cy == 70*256 and nFactID == 5 and GetCamp() ~= 4 and GetFaction() == "Mới nhập giang hồ ") then
		 local _, nTongID = GetTong();
		 if (nTongID == 0) then
			SetFaction("");
			SetCurCamp(GetCamp());
			Say("Hệ thống phát hiện sai sót, đã kịp thời hồi phuc!",0)
			return
		end
	end

	local tbDes = {"Đái nghệ đầu sư/#daiyitoushi_main(5)", "Muốn thỉnh giáo việc khác/common_talk"};
	
	Say("Gần đây ta có rất nhiều việc giải quyết, ngươi đến đây có việc gì.", getn(tbDes), tbDes);
end

function common_talk()
	local UTask_cy = GetTask(6)
	local Uworld51 = GetTask(51)
	local Uworld126 = GetTask(126)
	if (GetTask(39) == 10) and (GetBit(GetTask(40),6) == 0) then				-- 世界任务：武林向背
		Talk(1,"","Độc Cô minh chủ đã có lệnh, ta đâu dám không tuân! Nhưng bổn môn chỉ toàn là nữ nhi yếu đuối chỉ sợ việc không thành, xin hồi báo lại với Độc Cô minh chủ là bổn môn nhất định sẽ ủng hộ các vị anh hùng, chúc các vị kỳ khai đắc thắng!")
		Uworld40 = SetBit(GetTask(40),6,1)
		SetTask(40,Uworld40)
	elseif (Uworld51 == 10) then			-- 洗清冤屈任务进行中
		Talk(5,"Uworld51_20","Đường Nhất Trần bảo ta đem khẩu tín, cha ông ta không biết vì sao đột nhiên phản đối hôn sự của 2 người, hôn sự có chút khó khăn, nhưng cô đừng quá lo lắng.","Nhất Trần ","Ôi...đừng khóc nữa! Sự việc không nhất định như vậy đâu, chỉ cần chúng ta thật tâm thì nhất định sẽ xoay chuyển được tình thế.","Ta không khóc! Ta chỉ là tức giận ta và Nhất Trần đã trải qua nhiều gian khổ như vậy cuối cùng cũng đến được với nhau, tại sao người nhà huynh ấy lại phản đối?","Không phải như vậy! Đường Nhất Trần rất yêu cô, nhất định sẽ không đứng nhìn, ta nhất định sẽ hỏi huynh ấy cho rõ ngọn ngành.")
	elseif (Uworld51 == 100) then			-- 洗清冤屈任务完成
		Talk(3,"Uworld51_prise"," Thì ra vậy! Ngươi vì Nhất Trần và ta mà khổ sở bấy lâu, không biết lấy gì báo đáp, xin hãy nhận lấy!","Đây là cái gì?","Cái này là tiên sư để lại cho ta, có thể thư gân hoạt mạch, có hiệu quả tăng công lực nhất thời!")
	elseif (GetSeries() == 2) and (GetFaction() == "cuiyan") then		-- 任务相关以及门派对话
		if (UTask_cy == 10*256+10) and (HaveItem(0) == 1) then		-- 10级任务完成
			Talk(2,"L10_prise","Chưởng môn, đệ tử đã giúp người tìm lại Thúy Vũ Trâm đã mất! ","Tốt quá! Ngươi đã tìm lại được rồi.")
		elseif (UTask_cy == 10*256) and (GetLevel() >= 10) then		--10级任务启动
			Say("Thật đau lòng! Hôm qua khi đi dạo ở khu rừng nhỏ phía Đông Nam đã đánh rơi cây Thúy Vũ trâm mà ta yêu quí nhất!",2,"Ta giúp ngươi tìm lại /L10_get_yes","Giả vờ như không nghe/no")
		elseif (UTask_cy == 50*256+50) then		--完成50级任务
			Talk(1,"L50_prise","Đệ tử đã làm tròn sứ mệnh đã giúp Sùng Thánh Tự tìm về được Vũ Đồng Quan Âm. Phương trượng đại sư nhờ đệ tử chuyển lời cảm ơn đến Sư phụ.")
		elseif (UTask_cy == 50*256) and (GetLevel() >= 50) then			--50级任务启动
			Say("Phương trượng Hư Viên ở Sùng Thánh Tự Đại Lý là bạn thân của ta. Phương trượng mới phái người đến nói có một bọn trộm đến lấy đi Vũ Đồng Quan Âm một trong những 'Sùng Thánh Ngũ Bảo', bị phát hiện đã chạy vào Thiên Tầm Tháp. Tên trộm võ công rất cao cường, các tăng không ai địch nổi, nên phái người đến cầu cứu bổn môn, ngươi có đồng ý đến Sùng Thánh Tự giúp đỡ bắt tên trộm không?",2,"Không vấn đề, ta sẽ đi đến Sùng Thánh tự /L50_get_yes","Võ công đệ tử thấp hèn e rằng không làm được /no")
		elseif (UTask_cy == 60*256+30) then							--出师任务完成
			L60_prise()
		elseif (UTask_cy == 80*256) then						-- 重返后的自由出入
			check_skill()
		elseif (UTask_cy >10*256) and (UTask_cy < 20*256) then		-- 10级任务中
			Talk(1,"","Chưa tìm được Thúy Vũ Trâm sao?")
		elseif (UTask_cy > 50*256) and (UTask_cy < 60*256) then		-- 50级任务中
			Talk(1,"","Bắt được bọn trộm chưa?")
		elseif (UTask_cy >= 60*256) then		-- 完成50级任务后的常规对话
			Talk(1,"","Chuyện của Sùng Thánh Tự ngươi quyết định rất đúng, trước đây không lâu Phương trượng Hư Viên có đến thăm và có hỏi thăm đến ngươi.")
		else		-- 门派内其它状态下常规对话
			Talk(1,"","Võ công của ngươi tiến bộ rất nhanh, nhưng cũng đừng vì thế mà tự mãn, cần phải tập luyện nhiều mới có thể thành công.")
		end
	elseif (Uworld126 == 20) then			-- 90级技能任务
		Talk(5,"Uworld126_talk","Doãn cô nương!","Các hạ có chuyện gì?","Tại hạ nhận lời nhờ được sự nhờ vả của công tử Đoàn Tư Thàmh, muốn tác hợp hai người lại, nhưng Lệ cô nương quá cố chấp."," Ôi! Thu Thủy quá cố chấp. Năm đó Đoàn công tử là một nhân tài, đối với cô ta thật lòng thật ý, đáng tiếc trong gia đình công tử lại là độc tôn, làm sao có thể gia nhập vào Thuý Yên môn được chứ. Đến nay muốn quay trở lại với nhau thì thật là khó, ta khuyên không được cô nương ấy, hy vọng ngươi sẽ tìm ra được cách.","Thì ra là thế! Tại hạ sẽ cố gắng.")
	elseif (Uworld126 == 80) and (GetFaction() ~= "cuiyan") then
		Talk(5,"Uworld126_finish"," Doãn cô nương! Sự việc thành công rồi! ","ồ?","Sự việc là như vầy như vầy ","Tên này thiệt là! Nhưng họ đã gặp nhau, duyên phận chắc cũng sẽ quay về, thật không biết phải cám ơn ngươi như thế nào.","Tại hạ nghĩ được làm bạn với các cô nương đã rất sung sướng rồi, hà tất phải cảm tạ.")
	elseif (Uworld126 > 20) and (Uworld126 < 70) then
		Talk(1,"","Tiểu Lệ tính tình cố chấp, cô ấy không chịu được những chuyện của bổn môn, cô ấy cho rằng không có việc gì tốt đẹp cả, nên phải làm phiền các hạ rồi.")
--	elseif (UTask_cy == 5*256+20) then			-- 转门派完成
--		Talk(1,"defection_complete","尹含烟：你天赋过人，相信很快就能成为本门栋梁了，不必在意现在暂时失去武功。你先去与本门各位姐妹熟悉一下，让我们所有人都快快乐乐地生活吧。")
	elseif (GetSeries() == 2) and (GetCamp() == 4) and (GetLevel() >= 60) and (UTask_cy == 70*256) and ((GetTask(1) < 5*256) or (GetTask(1) == 75*256)) then		-- 重返师门任务
		Talk(2,"return_sele","Có lời đồn rằng gần đây ngươi giết không ít bọn cường đạo, nên rất có tiếng tăm trong giang hồ.","Nhưng ta vẫn nhớ cái không khí ấm áp trong môn phái. Thưa sư phụ ta có thể quay về Thúy Yên môn được không?")
	elseif (GetCamp() == 4) and ((UTask_cy == 70*256+10) or (UTask_cy == 70*256+20)) then		-- 重返师门任务中
		Say("Đã chuẩn bị xong 5 vạn lượng chưa?",2,"Đã chuẩn bị xong/return_complete","Vẫn chưa chuẩn bị xong/return_uncompleted")
--	elseif (GetTask(1) == 70*256+10) and (HaveMagic(111) >= 0) then		-- 峨嵋派重返门派，收回碧海潮生
--		Say("尹含烟：韶光一去不再来，你真的执意要遁入空门？",2,"红尘实无可眷恋，请掌门让我去吧/defection_yes","我再考虑考虑/no")
	else
		Talk(1,"","Nếu bổn môn và Đường môn liên minh đương nhiên là tốt, chỉ là. ")
	end
end;
---------------------- 技能调整相关 ------------------------
function check_skill()
--	if (HaveMagic(114) == -1) then
--		AddMagic(114)					-- 冰骨雪心
--		Msg2Player("你学会了“冰骨雪心”")
--		Say("尹含烟：为师这次闭关苦思数日，新创了一招“冰骨雪心”，现在传授于你。你学完后先回去好好休息一番，以免伤到经脉。",1,"多谢师父/KickOutSelf")
--	else
		Say("Lại nhớ thế giới bên ngoài sao?",2,"Phải, xin chưởng môn ân chuẩn /goff_yes","Không, ta tự thấy công phutập luyện vẫn chưa đủ. /no")
--	end
end
--------------------- 转门派相关 ------------------------
function defection_complete()
	Msg2Player("Hoan nghênh ngươi gia nhập Thúy Yên môn, trở thành Hoa Tì ")
	SetRevPos(154,61)		  				-- 重生点
	SetTask(6,10*256)						-- 入门
	SetFaction("cuiyan")      			--玩家加入门派
	SetCamp(3)
	SetCurCamp(3)
	SetRank(31)
	AddMagic(99)
	Msg2Player("Học được Phong Hoa Tuyết Nguyệt ")
	AddNote("Gia nhập Thúy Yên môn, trở thành Hoa Tì, học được Phong Hoa Tuyết Nguyệt ")
	Msg2Faction("cuiyan",GetName().." từ Nga Mi đến gia nhập Thúy Yên môn. Lực lượng bổn phái đã mạnh lại càng mạnh!",GetName())
end

-------------------------- 重返门派相关 ------------------------
function goff_yes()
	Talk(1,"","Có một số việc, cuối chỉ có bản thân ta trãi qua mới hiểu rõ. Ngươi đi để có kinh nghiệm cũng tốt.")
	SetCamp(4)
	SetCurCamp(4)
	SetTask(6,70*256)
	SetFaction("")
	AddNote("Rời khỏi Thúy Yên môn, lại một lần nữa ra giang hồ. ")
	Msg2Player("Rời khỏi Thúy Yên môn, lại một lần nữa ra giang hồ. ")
end

function return_sele()
	Say("Đương nhiên là được! Bổn môn không có ngân khố cố định, ngươi chỉ cần 5 năm vạn lượng bạc thì có thể trở về môn phái.",2,"Thế thì tốt quá! /return_yes","Để ta đi lấy tiền, rồi sau đó sẽ nói tiếp. /return_no")
end;

function return_yes()
	Talk(1,"","Được! Đệ tử đi lấy 5 vạn lượng! ")
	SetTask(6,70*256+20)
	AddNote("Góp 50000 lượng bạc cho Thúy Yên môn thì có thể quay về môn phái. ")
	Msg2Player("Góp 50000 lượng bạc cho Thúy Yên môn thì có thể quay về môn phái. ")
end;

function return_no()
	Talk(1,"","5 vạn lượng không phải là ít, ngươi hãy nghĩ kỹ đi.")
end;

function return_complete()
	if (GetCash() >= 50000) then
		Talk(1,"","Được! 5 vạn lượng đã nhận đủ. Ta phong ngươi là Hoa Thần của bổn phái, đồng thời truyền cho ngươi học võ công tuyệt kỹ bổn môn ' Bích Hải Triều Sinh', hi vọng ngươi có thể tiếp tục nỗ lực.")
		Pay(50000)
		SetTask(6,80*256)
		SetFaction("cuiyan")
		SetCamp(3)
		SetCurCamp(3)
		SetRank(67)
--		if (HaveMagic(114) == -1) then
--			AddMagic(108)
--			AddMagic(111)
--			AddMagic(114)
		add_cy(70)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
		Msg2Player("Ngươi học được tuyệt kỹ trấn phái của Thúy Yên Môn là Băng Cốt Tuyết Tâm, võ công Mục Dã Lưu Tinh, Bích Hải Triều Sinh ")
--		end
		Msg2Player(GetName().."<#>Quay lại Thúy Yên môn, được phong là Hoa Thần ")
		AddNote("Đã quay về Thúy Yên môn, đứng trong hàng ngũ. ")
	else
		Talk(1,"","Ngân lượng ngươi mang hình như không đủ, khảo nghiệm lại xem.")
	end
end;

---------------------- 门派任务 ---------------------------
function L10_get_yes()
	Talk(2,"","Hiếm thấy ngươi có lòng như thế này, vậy thì làm phiền ngươi.","Sư phụ quá khách sáo rồi!")
	SetTask(6,10*256+10)
	AddNote("Tiếp nhận nhiệm vụ cấp 10: Đến khu rừng nhỏ ở phía đông nam tìm Thúy Vũ trâm ")
	Msg2Player("Tiếp nhận nhiệm vụ cấp 10: Đến khu rừng nhỏ ở phía đông nam tìm Thúy Vũ trâm ")
end;

function L10_prise()
	Talk(1,"","Được rồi! Ngươi thật có tài! Ta sẽ thăng cho ngươi lên đệ tử 10 cấp.")
	DelItem(0)
	SetTask(6,20*256)
	SetRank(32)
--	AddMagic(95)
--	AddMagic(97)
	add_cy(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	AddNote("Giao Thúy Vũ trâm, quay về Doãn Hàm Yên phục mệnh, hoàn thành nhiệm vụ tìm trâm. Trở thành Tam Phẩm Hoa Sứ ")
	Msg2Player("Chúc mừng bạn đã được phong thành Tam Phẩm Hoa Sử của Thúy Yên môn, học được võ công Thúy Yên đao pháp, Thúy Yên song đao. ")
end;

function L50_get_yes()
	Talk(1,"","Mọi việc phải cẩn thận.")
	SetTask(6,50*256+10)
	AddNote("Tiếp nhận nhiệm vụ cấp 50: Vì Hư Viên phương trượng của Sùng Thánh Tự đoạt lại Vũ Đồng Quan Âm ")
	Msg2Player("Tiếp nhận nhiệm vụ cấp 50: Vì Hư Viên phương trượng của Sùng Thánh Tự đoạt lại Vũ Đồng Quan Âm ")
end;

function L50_prise()
	Talk(1,"","Rất tốt! Ngươi quả trí dũng song toàn, đã làm không ít chuyện cho Bổn môn, thật không hổ danh là trụ cột của bổn môn! ")
	SetTask(6,60*256)
	SetRank(36)
--	AddMagic(109)
	add_cy(60)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Đã được phong là Hoa Tinh! Học được võ công Tuyết ảnh ")
	AddNote("Đoạt lại Vũ Đồng Quan Âm, hoàn thành nhiệm vụ cấp 50, được phong là Hoa Tinh ")
end;

function L60_prise()
	Msg2Player("Bạn giao thư cho Doãn Hàm Yên, và kể lại toàn bộ sự việc cho nàng nghe. ")
	Talk(2,"","Lần này ngươi đã giúp giải quyết chuyện Bổn môn, lập được đại công. Chúc mừng ngươi! Ngươi có thể xuất sư! ","Đa tạ Chưởng môn! ")
	SetTask(6,70*256)
	SetRank(35)
	SetFaction("") 		   					--退出门派
	SetCamp(4)
	SetCurCamp(4)
	DelItem(235)
	AddNote("Bạn giao thư cho Doãn Hàm Yên, và kể lại toàn bộ sự việc cho nàng nghe, hoàn thành nhiệm vụ xất sư, được phong là Hoa Tiên ")
	Msg2Player("Chúc mừng bạn được làm Hoa Tiên, ngươi đã có thể xuất sư ")
end;

----------------------- 世界任务 --------------------------
function Uworld51_20()
	SetTask(51,20)
	Msg2Player("Điều tra Đường Nhất Trần rốt cuộc đã xảy ra chuyện gì, có cách gì quay trở về không? ")
end

function Uworld51_prise()
	SetTask(51,255)
	AddMagicPoint(1)
	Task86_2 = GetByte(GetTask(86),2) + 1
	if (Task86_2 > 255) then Task86_2 = 255 end
	Task86 = SetByte(GetTask(86),2,Task86_2)
	SetTask(86,Task86)			-- 记录任务得技能点总数
	Msg2Player("Doãn Hàm Yên vì muốn báo đáp mà đã lấy Kim đơn của sư phụ đem tặng cho ngươi. Công phu của ngươi đã tăng lên thêm 1 điểm ")
	Msg2Player("Hoàn thành nhiệm vụ rửa sạch nỗi oan ")
	AddNote("Hoàn thành nhiệm vụ rửa sạch nỗi oan ")
end

function no()
end;

function Uworld126_talk()
	SetTask(126,30)
	Msg2Player("Doãn Hàm Yên cũng không có cách nào tốt hơn. Bạn quyết định quay về gặp lại Lệ Thu Thủy ")
	AddNote("Doãn Hàm Yên cũng không có cách nào tốt hơn. Bạn quyết định quay về gặp lại Lệ Thu Thủy ")
end

function Uworld126_finish()
	if (GetTask(6) >= 70*256) and (GetTask(6) ~= 75*256) then
		Talk(3,"","Hành tẩu giang hồ thường gặp nhiều nguy hiểm, ở đây Hàm Yên có quyển bí kíp của Thúy Yên có thể giúp ích cho ngươi. ","Thật ngại quá!","Giang hồ nhi nữ không nên câu nệ, hãy nhận lấy đi!")
		if (HaveMagic(336) == -1) then		-- 必须没有技能的才给技能
			AddMagic(336,1)
		end
		if (HaveMagic(337) == -1) then		-- 必须没有技能的才给技能
			AddMagic(337,1)
		end
		CheckIsCanGet150SkillTask()
		Msg2Player("Học xong võ công Băng tung Vô ảnh, Băng Tâm tiên tử của Thúy Yên. ")
		SetTask(126,255)
	else
	   Talk(2,"","Cứu người không cần trả ơn, đúng là nghĩa hiệp! ","Doãn sư phụ đã quá khen!")
	   SetTask(126,245)								--获得声望的设置变量245
	end
	add_repute = ReturnRepute(30,100,4)			-- 声望奖励：最大30点，从100级起每级递减4%
	AddRepute(add_repute)
	Msg2Player("<#>Đã xóa bỏ ân oán giữa Lệ Thu Thủy và Đoàn Tư Thành, nhiệm vụ hoàn thành. Danh tiếng của ngươi đã được tăng lên "..add_repute.."<#>điểm.")
	AddNote("Đã xoá bỏ ân oán giữa Lệ Thu Thủy và Đoàn Tư Thành. Nhiệm vụ hoàn thành. ")
end
