--西南北区 江津村 路人4天天对话
--江津村新手任务：虎子的弹弓
--suyu
-- Update: Dan_Deng(2003-08-11)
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
	UTask_world18 = GetTask(46);
	if(UTask_world8 == 1) then
		Talk(1,"","Hổ tử ca nói đợi khi huynh ấy có ná, sẽ dẫn cháu đi bắn chim, thật thích quá!")
	elseif(UTask_world18 == 2) then
		Talk(1,"","Ná của Hổ Tử ca chưa làm xong sao?")
	elseif(UTask_world18 >= 10) then
		Talk(1,"","Hay lắm, lát nữa Hổ Tử Ca sẽ đến tìm cháu!")
	else
		Talk(1,"","Hổ Tử ca luôn gạt gẫm cháu! Cháu phải méc mẹ huynh ấy!")
	end
end;
