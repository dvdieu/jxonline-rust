--description: 唐门江津村唐元舅舅 50级任务 
--author: yuanlan	
--date: 2003/3/12
-- Update: Dan_Deng(2003-08-13)

function main()
	UTask_tm = GetTask(2)
	if (UTask_tm == 50*256+40) then
		Talk(1,"","….Khặc…khặc….Đứa cháu này thật hiếu thảo, ta vừa lâm bệnh, đã lập tức tới thăm!")
	else
		Talk(1,"","Ta không có con cái, chỉ có 1 đứa cháu ngoại đang học võ tại Đường Môn ")
	end
end;
