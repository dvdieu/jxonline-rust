--两湖区 巴陵县 杂货店老板对话　天王40级任务
-- Update: Dan_Deng(2003-08-16)
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\global\\global_zahuodian.lua");
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\npcfunlib.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
function main(sel)
	local nNpcIdx = GetLastDiagNpc()
	local dwNpcId = GetNpcId(nNpcIdx)
	local szNpcName = GetNpcName(nNpcIdx)
	local tbDailog = DailogClass:new(szNpcName)
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog)
	tbDailog.szTitleMsg = "<npc>Trước đây ta là người bán hàng rong, tích cóp được ít vốn, mở tiệm tạp hóa nhỏ này"
	if (GetTask(3) == 40*256+50) and (GetTask(14) == 5) and (HaveItem(148) == 0) then 		--天王帮40级任务
		tbDailog:AddOptEntry("Có bán hạt sen không?", lotus)
	end
	tbDailog:AddOptEntry("Giao dịch", yes)
                 tbDailog:AddOptEntry("Ta đến nhận nhiệm vụ Sơ Nhập", zboss)
	tbDailog:AddOptEntry("Không giao dịch", no)
	tbDailog:Show()
end

function lotus()
	Say("Hạt sen chính là đặc sản của bổn tiệm, dĩ nhiên là có, chỉ có 500 lượng thôi", 2, "Mua/yes1", "Không mua/no")
end;

function yes1()
	if (GetCash() >= 500) then
		Pay(500)
		AddEventItem(148)
		Msg2Player("Mua được hạt sen")
--		SetTask(14, 3)	
		AddNote("Mua được hạt sen tại tiệm tạp hóa Ba Lăng huyện ")
	else
		Say("Có đủ tiền rồi hãy đến mua đi, hãy xem những món hàng khác trước đi.", 2, "Giao dịch/yes", "Không giao dịch/no")
	end
end;

function yes()
Sale(38);  			
end;

function no()
end;
