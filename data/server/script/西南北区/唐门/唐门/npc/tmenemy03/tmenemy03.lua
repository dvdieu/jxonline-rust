--description: 唐门竹海第三关敌人
--author: yuanlan	
--date: 2003/3/10
-- Update: Dan_Deng(2003-08-13)

function OnDeath()
	Uworld37 = GetByte(GetTask(37),1)
	if (Uworld37 == 60) then
		i = random(0,7)
		if (i == 0) then
			Talk(1,"","Chính Đông là Lôi ")
			Msg2Player("Có được khẩu quyết: Chính Đông Vi Lôi ")
		elseif (i == 1) then
			Talk(1,"","Chính Nam là Hỏa")
			Msg2Player("Có được khẩu quyết  Chính Nam Vi Hỏa ")
		elseif (i == 2) then 
			Talk(1,"","Chính Tây là mộc")
			Msg2Player("Có được khẩu quyết  Chính Tây Vi Chiểu ")
		elseif (i == 3) then 
			Talk(1,"","Chính Bắc là nước")
			Msg2Player("Có được khẩu quyết  Chính Bắc Vi Thuỷ ")
		elseif (i == 4) then 
			Talk(1,"","Đông Nam là gió ")
			Msg2Player("Có được khẩu quyết  Đông Nam Vi Phong ")
		elseif (i == 5) then 
			Talk(1,"","Đông Bắc là núi")
			Msg2Player("Có được khẩu quyết  Đông Bắc Vi sơn  ")
		elseif (i == 6) then 
			Talk(1,"","Tây Nam là đất")
			Msg2Player("Có được khẩu quyết: Tây Nam Vi Địa ")
		else
			Talk(1,"","Tây Bắc là trời")
			Msg2Player("Có được khẩu quyết  Tây Bắc Vi Thiên ")
		end
	end
end;
