--冰穴迷宫 冰牢出口 trap
-- by：Dan_Deng(2003-07-31)

function main(sel)
	if (GetTask(9) == 50*256+128) and (HaveItem(10) == 1) then
		Msg2Player("Bạn ra khỏi nhà lao và đóng cửa lại ")
--		SetPos()
	else
		Msg2Player("Nếu Bạn không lấy được tóc của tên cuồng nhân đó thì không thể đi ra! ")
	end
end;
