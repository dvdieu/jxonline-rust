-- 五毒 路人NPC 墨蛛寨主桑珠 10级任务
-- by：Dan_Deng(2003-08-05)

-- 修改后与邪教主线相关的桑珠脚本
-- Edited by peres
-- 2005/01/18

Include("\\script\\task\\newtask\\newtask_head.lua");
Include("\\script\\task\\newtask\\lib_setmembertask.lua");
Include("\\script\\task\\newtask\\master\\xiepai\\maintask.lua");

Include("\\script\\global\\skills_table.lua");

function main()

-- 新任务系统与邪教主线相关的脚本 --

local myTaskValue = GetTask(1003)
local myCamp = nt_getCamp()

		
	if (myTaskValue==150) then
		task_level30_14();
		return
	end


-- 新任务系统与邪教主线相关的脚本 --


	UTask_wu = GetTask(10)
	if (GetSeries() == 1) and (GetFaction() == "wudu") then
		if (UTask_wu == 10*256+10) then		--10级任务进行中
			i = GetItemCount(86)
			if (i >= 10) and (HaveItem(220) == 1) then
				Talk(1,"L10_prise","Tang trại chủ! Đây là nhền nhện và tín thạch mà người cần")
			else
				Talk(1,"","Đồ vật vẫn chưa có đủ, tại sao lại chậm như vậy? Mau lên! Mau lên!")
			end
		elseif ((UTask_wu == 10*256) and (GetLevel() >= 10)) then		--10级任务
			Say("Vật liệu để cho ta luyện công vẫn còn thiếu. Ngươi hãy đi lên Nhạn Đãng sơn bắt thêm cho ta 10 con nhện và mua thêm 10 bao tín thạch",2,"Tuân lệnh!/L10_get_yes","Thật xin lỗi! Tại hạ còn có chuyện phải làm!/L10_get_no")
		else							-- 常规对话
			Talk(1,"","Cái tên bắt cóc con của ta vẫn còn sống sờ sờ. Nếu như ta bắt được hắn thì ta sẽ phế hết xương cốt của hắn, sau đó dùng thân thể của hắn để luyện 'Tri thù độc'. Ta sẽ làm cho hắn đau đớn, muốn chết không được, muốn sống không xong!")
		end
	else
		Talk(1,"","Không biết con trai ta bây giờ sao rồi, có được bình an vô sự không.")
	end

end;

function L10_get_yes()
	Talk(1, "", "Mau đi mau về! Ta đang cần dùng!")
	SetTask(10,10*256+10)
	AddNote("Giúp Tang Châu tìm 10 con nhện và 10 bao Tín thạch.")
	Msg2Player("Giúp Tang Châu tìm 10 con nhện và 10 bao Tín thạch.")
end;

function L10_get_no()
	Talk(1,"","Hay lắm! Thật không thể tin được!")
end;

function L10_prise()
	Talk(1,"","Tốt lắm! Ngươi lui ra đi! Đừng có ngăn trở ta luyện công!")
	DelItem(220)
	for i = 1, GetItemCount(86) do DelItem(86) end
	SetTask(10,20*256)
	SetRank(50)
--	AddMagic(62)
--	AddMagic(60)
--	AddMagic(67)
	add_wu(20)			-- 调用skills_table.lua中的函数，参数为学到多少级技能。
	Msg2Player("Chúc mừng bạn! Bạn được thăng là Đoạt Hồn Tản Nhân! Học được võ công Ngũ Độc Chưởng Pháp, Ngũ Độc Đao Pháp, Cửu Thiên Cuồng Lôi.")
	AddNote("Giúp Tang Châu tìm con nhện và Tín thạch. Được phong là Đoạt Hồn Tản Nhân.")
end;
