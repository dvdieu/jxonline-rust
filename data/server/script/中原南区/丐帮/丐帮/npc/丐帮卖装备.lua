--丐帮 卖装备的弟子对话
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
	Uworld30 = GetByte(GetTask(30),2)
	if (GetFaction() == "gaibang") or (Uworld30 == 127) then
		Say("Thân là đệ tử Cái Bang, cần phải gian khổ rèn luyện để bảo vệ chính nghĩa", 2, "Giao dịch/yes", "Không giao dịch/no")
	else
		Talk(1,"","Bang chủ có lệnh: trang bị của bổn môn không được bán cho người ngoài")
	end
end;

function yes()
Sale(73)
end;

function no()
end;
