--龙泉村 路人 彭放
--龙泉村新手任务：修刀
-- By: Dan_Deng(2003-09-03)

Include("\\script\\global\\itemhead.lua")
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
	UTask_world19 = GetTask(19)
	if (UTask_world19 == 0) and (GetLevel() >= 2) then 		--修刀任务启动
		if (GetSex() == 0) then
			W19_rank = "hậu sinh"
		else
			W19_rank = "Cô nương"
		end
		Talk(2,"W19_get","Bành Phóng:"..W19_rank.."có thể giúp tại hạ không?","Giúp gì đây? ")
	elseif (UTask_world19 == 2) and (HaveItem(229) == 0) then
		AddEventItem(229)
		Talk(1,"", 10903)
	elseif (UTask_world19 == 8) and HaveItem(230) then		-- 任务完成
		Talk(1,"", 10904)
		DelItem(230)
		SetTask(19,10)
		AddNote("Mang bảo đao đã sửa xong về cho Bành Phóng, hoàn thành nhiệm vụ ")
		Msg2Player("Mang bảo đao đã sửa xong về cho Bành Phóng, hoàn thành nhiệm vụ ")
		p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
		if(GetSex() == 0) then
			AddItem(0, 8, 1, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
			Msg2Player("Nhận được Ngưu Bì Hộ Uyển ")
		else
			AddItem(0, 8, 0, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
			Msg2Player("Nhận được Ngưu Bì Hộ Uyển ")
		end
		AddRepute(6)
		Msg2Player("Danh vọng của bạn tăng thêm 6 điểm ")
	else
		Talk(1,"", 10905)
	end
end;

function W19_get()
	Say(10906 ,2,"Giúp đỡ hắn! /W19_get_yes","Không cần do dự /W19_get_no")
end

function W19_get_yes()
	SetTask(19,2)
	AddEventItem(229)
	Talk(1,"", 10907)
	AddNote("Tiếp nhận nhiệm vụ: Giúp Bành Phóng mang đao đi sửa ")
	Msg2Player("Tiếp nhận nhiệm vụ: Giúp Bành Phóng mang đao đi sửa ")
end

function W19_get_no()
end
