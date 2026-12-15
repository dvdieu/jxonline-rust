--description: 唐门竹海第二关敌人
--author: yuanlan	
--date: 2003/3/10
-- Update: Dan_Deng(2003-08-13)

function OnDeath()
	Uworld37 = GetByte(GetTask(37),1)
	UTask_tmtmp = GetTaskTemp(48)
	if (Uworld37 == 20) and (random(0,99) < 50) then		-- 带任务时，50%机率出现下一句口诀（共五句）
		if (UTask_tmtmp == 0) then
			Talk(1,"","2 4 là tay")
			Msg2Player("Có được khẩu quyết  Nhị Tứ Vi Kiên ")
			SetTaskTemp(48,1)
		elseif (UTask_tmtmp == 1) then 
			Talk(1,"","68 là chân")
			Msg2Player("Có được khẩu quyết  Bát Huyệt Vị Túc ")
			SetTaskTemp(48,2)
		elseif (UTask_tmtmp == 2) then 
			Talk(1,"","trái 3 phải 7")
			Msg2Player("Có được khẩu quyết  Tả Tam Hữu Thất ")
			SetTaskTemp(48,3)
		elseif (UTask_tmtmp == 3) then 
			Talk(1,"","Đái Cửu Lý nhất ")
			Msg2Player("Có được khẩu quyết  Đới Cửu Lý Nhất ")
			SetTaskTemp(48,4)
		elseif (UTask_tmtmp == 4) then 
			Talk(1,"","Ngũ cứ trung ương")
			Msg2Player("Có được khẩu quyết Ngũ Cư Trung ƯƠng ")
			SetTaskTemp(48,5)
		else
			if (random(1,99) < 40) then		-- 完整显示一次口诀，然后就复位临时变量（再看要重新来过）
				SetTaskTemp(48,0)
				Msg2Player("Khẩu quyết hoàn chỉnh là: Nhị Tứ Vi Kiên, Bát Huyệt Vị Túc, Tả Tam Hữu Thất, Ngũ Cư Trung Ương ")
			end
		end
	end
end
