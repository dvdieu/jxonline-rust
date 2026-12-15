-- 龙泉村 职能NPC 药店老板（五毒10级任务）
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")

function main()
	UTask_wu = GetTask(10)
	if ((UTask_wu == 10*256+10) and (HaveItem(220) == 0)) then 		--任务中
		Say("Chỗ tôi đây dược liệu gì cũng có, có bệnh thì khỏi bệnh, không bệnh khỏe người, bán thuốc đúng giá không lừa gạt, ngài mua một ít chứ?", 3, "Có bánTín thạch không vậy?/L10_buy", "Giao dịch/yes", "Không giao dịch/no")
	else
		Say("Chỗ tôi đây dược liệu gì cũng có, có bệnh thì khỏi bệnh, không bệnh khỏe người, bán thuốc đúng giá không lừa gạt, ngài mua một ít chứ?", 3, "Giao dịch/yes","Ta đến nhận nhiệm vụ Sơ nhập/yboss", "Không giao dịch/no")
	end
end;

function L10_buy()
	Talk(1,"L10_buy_sele","Đó đều là độc dược cả! Ngươi mua một lúc nhiều như vậy để làm gì?")
end;

function L10_buy_sele()
	Say("Nhưng mà nếu ngươi có thể trả thêm ta chút đỉnh thìheyhey, 1000 lượng thôi!",2,"Mua/L10_buy_yes","Sao giống cướp quá vậy!/L10_buy_no")
end;

function L10_buy_yes()
	if (GetCash() >= 1000) then
		Pay(1000)
		AddEventItem(220)
		AddNote("Mua được 10 bao Tín thạch.")
		Msg2Player("Mua được 10 bao Tín thạch.")
	end
end;

function L10_buy_no()
	Talk(1,"","Muốn mua thì bán! Hừm!...ai mà biết được mi mua nhiều như vậy để làm gì ")
end;

function yes()
	Sale(30);  			--弹出交易框
end;

function no()
end;
