--西南北区 江津村 药店老板对话（江津村新手任务：吴老爹的药）
--suyu
-- Update: Dan_Deng(2003-08-11)
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")


function main(sel)
	UTask_world21 = GetTask(49);
	Uworld1000 = nt_getTask(1000)	
	if ((UTask_world21 == 1) and (HaveItem(179) == 0)) then
		Say("Ngô Lão Thái nhờ ngươi đến mua thuốc à? Ta đã chuẩn bị sẵn cho ngươi 10 viên Xuyên Bối hoàn, tổng cộng 200 lượng. Nhắn với Lão thái hãy giữ gìn sức khỏe!",3,"Mua Xuyên Bối hoàn/buy","Mua một ít thuốc khác/yes","Không mua đâu/no")
	else
		Say("Ngươi đã ăn 5 cốc tạp lương, không phát hỏa nhức đầu mới lạ! Chỗ ta tuy nhỏ nhưng tuyệt đối không thiếu thứ gì! Ngươi có muốn mua ít thuốc không?", 3, "Giao dịch/yes", "Ta đến nhận nhiệm vụ Sơ nhập/yboss","Không giao dịch/no");
	end
end;

function buy()
	if(GetCash() >= 200)then
		Pay(200)
		AddEventItem(179) --得到药
		Msg2Player("Ngươi được mười viên Xuyên Bối hoàn")
		AddNote("Mua được Xuyên Bối hoàn")
	else
		Talk(1,"","Thuốc của ngươi ta giữ lại đây, đợi có đủ tiền rồi hãy quay lại lấy thuốc!")
	end
end;

function yes()
	Sale(24)						--弹出交易框
end;

function no()
end;
