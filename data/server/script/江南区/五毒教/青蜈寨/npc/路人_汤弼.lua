-- 五毒 路人NPC 青蜈寨寨主汤弼 50级任务
-- by：Dan_Deng(2003-08-05)

Include("\\script\\global\\skills_table.lua")

function main()
	UTask_wu = GetTask(10)
	if (GetSeries() == 1) and (GetFaction() == "wudu") then
		if ((UTask_wu == 50*256+20) and (HaveItem(88) == 1)) then		-- 任务进行中
			L40_prise()
		elseif ((UTask_wu == 50*256) and (GetLevel() >= 50)) then		--50级任务
			Talk(1,"L50_get","Bá tánh 100 dặm trong vùng này đều phải nộp phí để được Ngũ Độc giáo của chúng ta bảo hộ. Nhưng mà gần đây có một tên gọi là Lưu Khấu, đã tập hợp đồ đệ ở Ngọc Hoa động trên núi Vũ Di. Hắn lại dám leo lên lưng cọp, tung hoành không coi bổn giáo ra gì. Mới đây chúng đã cướp đi Ngọc San Hô của bổn giáo. Chuyện này khiến cho ta thật là mất mặt. Không thể bỏ qua cho chúng!")
		else							-- 常规对话
			Talk(1,"","Chỉ cần luyện thành võ công, thì kim ngân mỹ nữ sẽ tự ùn ùn mà đến ")
		end
	else
		Talk(1,"","Nhắc đến con gái,ta lại nhớ đến các cô nương của Thúy Yên môn. Ôi! Thật là đẹp! Không ngờ con gái của cô ta lại đẹp đến như vậy. Mới nghĩ đến thì lửa trong người ta lại bốc lên rồi! Khà!Khà! ")
	end
end;

function L50_get()
	Say("Ngươi hãy đi dạy cho bọn Lưu Khấu kia một bài học, cho chúng thấy được sự lợi hại của bổn môn",2,"Tuân lệnh!/L50_get_yes","Đồng đảng bọn chúng quá đông, thuộc hạ e là. /L50_get_no")
end;

function L50_get_yes()
	SetTask(10,50*256+10)
	AddNote("Đến Ngọc Hoa động trên Vũ Di sơn sơn đánh Lưu Khấu để lấy lại Ngọc San Hô. ")
	Msg2Player("Đến Ngọc Hoa động trên Vũ Di sơn sơn đánh Lưu Khấu để lấy lại Ngọc San Hô. ")
end;

function L50_get_no()
end;

function L40_prise()
	Talk(2,"","Ngươicó thể đơn thương độc mã mà đoạt lại được Ngọc San Hô, quả là bản lĩnh bất phàm. Bổn trại chủ xem ngươiđúng là một kỳ tài,phong cho ngươilàm Co Độc Tôn Giả. Sau này ngươicó thể thay ta mà điều hành mọi việc trong trại","Tuân lệnh!")
	SetTask(10,60*256)
	DelItem(88)
	SetRank(54)
--	AddMagic(72)
	add_wu(60)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	AddNote("Mang Ngọc San Hô về cho Thang Bật, được thăng là Co Độc Tôn Giả ")
	Msg2Player("Chúc mừng Bạn! Đã được thăng làm Co Độc Tôn Giả. Học được võ công Xuyên Tâm Độc Thích ")
end;
