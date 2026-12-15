--翠烟门 卖兵器的弟子对话
Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

function main(sel)
	Uworld36 = GetByte(GetTask(36),2)
	if (GetFaction() == "cuiyan") or (Uworld36 == 127) or (GetLastFactionNumber() == 5) then
		local nNpcIndex = GetLastDiagNpc();
		local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))

		local szNpcName = GetNpcName(nNpcIndex)
		if NpcName2Replace then
			szNpcName = NpcName2Replace(szNpcName)
		end

		local tbDailog = DailogClass:new(szNpcName)
		tbDailog.szTitleMsg = "<npc>Công phu của bổn môn quan trọng là biến hoá khôn lường, không như những võ công tâm thường khác."
		tbDailog:AddOptEntry("Giao dịch", yes)
		tbDailog:AddOptEntry("Không giao dịch", no)
		G_TASK:OnMessage("Thúy Yên", tbDailog, "DialogWithNpc")
		tbDailog:Show()
	else
		Talk(1,"","Môn chủ có lệnh, binh khí của bổn môn chỉ dành cho tỷ muội đồng môn.")
	end
end;

function yes()
Sale(66)
end;

function no()
end;
