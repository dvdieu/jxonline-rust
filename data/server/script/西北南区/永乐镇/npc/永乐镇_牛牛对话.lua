----description: 新手村_牛牛
--author: wangzg	
--date: 2003/7/18
--Modify:2003/7/21 wangzg
--update 2003/7/22 yuanlan
-- Update: Dan_Deng(2003-08-07)
-- 等待检测并删除武器的函数，现在先只允许给钱

function main(sel)
	UTask_world37=GetTask(65)
	if (UTask_world37==2) then		--已经接到任务
		Say("Ta muốn làm đại hiệp, đi khắp nơi hành hiệp trượng nghĩa, giúp đỡ người nghèo khổ!",2,"Khuyên can /reason", "ủng hộ /help")
	elseif (UTask_world37==9) then		--选择劝说
		Say("Làm đại hiệp thật khó! Luyện võ công lâu quá!",0)
	elseif (UTask_world37==10) then		--选择支持
		Say("Ta muốn làm đại hiệp, đi khắp nơi hành hiệp trượng nghĩa, giúp đỡ người nghèo khổ!",0)	
	else
		Say("Những hiệp khách trong sách thật là oai phong, nếu được giống như họ thì hay quá!",0)
	end
end;

function reason()		--选择劝说牛牛
	Talk(3,"prise","Người xấu rất hung dữ, đệ còn nhỏ như thế, võ công cũng luyện không tốt thì làm sao đi hành hiệp trượng nghĩa?","Người nói cũng đúng! Đợi ta lớn lên, luyện thêm võ công, sẽ đi hành hiệp trượng nghĩa!","Đúng rồi! Luyện tốt võ công cơ bản, sau đó hãy đi đánh người xấu. ")
end;

function prise()
	Talk(1,"","Vậy ta về nhà đây!Cảm ơn đại hiệp! Đây có chút thuốc trị thương, xin nhận cho!")
	AddItem(1,0,0,1,0,0)
	AddItem(1,0,0,1,0,0)
	AddItem(1,0,0,1,0,0)
	SetTask(65,9)
	AddRepute(6)		-- 声望加6点
	AddNote("Tìm được Ngưu Ngưu, khuyên hắn về nhà, nhiệm vụ hoàn thành. ")
	Msg2Player("Khuyên giải Ngưu Ngưu về nhà, nhiệm vụ hoàn thành. ")
	Msg2Player("Được ba gói Kim Thương dược ")
	Msg2Player("Thanh thế giang hồ của bạn được gia tăng 6 điểm. ")
end;

function help()			--选择帮助牛牛
--	Say("玩家：小小年纪，倒挺有志气。",3,"送一把武器/arm","送一点银子/money","我再想想/wait")
	Say("Tuổi còn nhỏ nhưng đã có chí lớn!",2,"Tặng một chút bạc /money","Để ta suy nghĩ kỹ lại xem/wait")		--等能够检测武器再用上面这句，现在先只给钱
end

function arm()
	if x==0 then	--如果没有武器
		Say("Ta hiện tại không có vũ khí.",3,"Tặng một món vũ khí /arm","Tặng một chút bạc /money","Để ta suy nghĩ kỹ lại xem/wait")
	else 
		--给武器
		Talk(1,"","Cảm ơn đại hiệp! Người thật là tốt!")
		AddOwnExp(100)
		SetTask(65,10)
		AddNote("Tìm được Ngưu Ngưu, cho đi một món vũ khí, ủng hộ ước mơ làm đại hiệp của nó. ")
	end
end

function money()
	if (GetCash() < 100) then
--		Say("玩家：哎呀，我身上没带什么钱。",3,"送一把武器/arm","送一点银子/money","我再想想/wait")
		Talk(1,"","Trong người ta không có mang tiền, đợi ta quay lại nhé!")		--等能够检测武器再用上面这句，现在先只给钱
	else
		Pay(100)
		Talk(1,"","Cảm ơn đại hiệp! Người thật là tốt!")
		AddOwnExp(100)
		SetTask(65,11)
		AddRepute(4)
		AddNote("Tìm được Ngưu Ngưu, cho đi một món vũ khí, ủng hộ ước mơ làm đại hiệp của nó. Hoàn thành nhiệm vụ. ")
		Msg2Player("Tìm được Ngưu Ngưu, ủng hộ ước mơ làm đại hiệp của nó, cho nó một ít bạc. Hoàn thành nhiệm vụ. ")
		Msg2Player("Kinh nghiệm giang hồ của bạn đã gia tăng! ")
		Msg2Player("Thanh thế giang hồ của bạn đã tăng lên 4 điểm. ")
	end
end

function wait()
end
