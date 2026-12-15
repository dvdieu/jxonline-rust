--龙泉村 职能 铁匠
--龙泉村新手任务：修刀
-- By: Dan_Deng(2003-09-03)
Include("\\script\\global\\global_tiejiang.lua")
Include("\\Script\\Global\\TimerHead.lua")

TIEJIANG_DIALOG = "<dec><npc>Muốn mua loại binh khí nào? Tại đây rất nổi tiếng về vũ khí, không tin ngươi đi hỏi thanh danh của Long Tuyền Hoàng Gia thử xem!"

function main(sel)
	UTask_world19 = GetTask(19)
	if(UTask_world19 == 2) then
		if (HaveItem(229) == 1) then
			tiejiang_village("<dec><npc>Cây đao này hư hỏng nặng nề, phải bỏ không ít tiền để s ửa nó. Tiền tu sửa 120 ngân lượng.", "Đưa tiền sửa đao/W19_repair")
		else
			Talk(2,"","Muốn sửa cây đao? Xin hãy đưa cho ta xem thử ","Thôi rồi! Cây đao của ta đã bỏ quên ở chỗ Bành Phóng! Ta sẽ quay về để lấy nó ")
		end
	elseif (UTask_world19 == 4) then
		tiejiang_village("<dec><npc>Cây đao của đại hiệp đang sửa, xin mời đợi một lát nữa"..GetRestSec(7).."<#> Giây rồi lại lấy.")
	elseif (UTask_world19 == 6) then
		Talk(2,"","Đao của người đã sửa xong rồi","Tốt lắm! Cảm ơn!")
		SetTask(19,8)
		AddEventItem(230)
		AddNote("Lấy lại cây bảo đao trả cho Bành Phóng.")
		Msg2Player("Lấy lại cây bảo đao trả cho Bành Phóng.")
	elseif (UTask_world19 == 8) and (HaveItem(230) == 0) then
		Talk(1,"","Ngươi đã bỏ quên cây đao ở chỗ ta")
		AddEventItem(230)
		Msg2Player("Ta lấy lại cây bảo đao đã để quên ở chỗ thợ rèn.")
	else
		tiejiang_village();
	end
end;

function W19_repair()
	if (GetTimerId() > 0) then		-- 另有计时器在运行中
		Talk(1,"","Ngươi đang mang nhiệm vụ cấp bách như thế, mà còn chạy lung tung à?")
	else
		if (GetCash() < 120) then
			Talk(1,"","Ngươi đưa chưa đủ tiền")
		else
			Talk(1,"","Được! Hai giờ sau ngươi đến để lấy đao")
			Pay(120)
			SetTask(19,4)
			DelItem(229)
			SetTimer(2 * CTime * FramePerSec, 7)
			AddNote("Giao bảo đao cho thợ rèn sửa, hai giờ sau lại lấy.")
			Msg2Player("Giao bảo đao cho thợ rèn sửa, hai giờ sau lại lấy.")
		end
	end
end;

function yes()
Sale(28);  				--弹出交易框
end;
