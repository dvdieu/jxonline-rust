-- 丐帮秘洞 宝箱empty 出师任务
-- by：Dan_Deng(2003-07-29)

function main()
	if (GetTask(8) == 60*256+10) then
		Talk(2,"","Mở bảo rương ra.","Bạn thất vọng vì chiếc rương này trống rỗng.")
	else
		Talk(1,"","Bảo rương này đã khóa rồi")
	end
end;
