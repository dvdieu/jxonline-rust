--中原北区 朱仙镇 老马对话
Include("\\script\\misc\\eventsys\\eventsys.lua")
Include("\\script\\dailogsys\\dailog.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName,tbDailog , nNpcIndex)
	if getn(tbDailog.tbOptionList) > 0 then
		tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", old_main)
		tbDailog:Show()
	else
		old_main()
	end
end

function old_main()

Say("Thấy đức hạnh của Lão Chu chưa? Bị vợ quản lý nghiêm ngặt như vậy, xem ta đây đến giờ vẫn chưa lấy vợ. Cái gì? Không đáng để khoe sao? Thôi cút đi, chưa vợ có gì là không tốt!",0)

end;
