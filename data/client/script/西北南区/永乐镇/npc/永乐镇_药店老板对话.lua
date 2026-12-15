--西北南区 永乐镇 药店老板对话
Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")


function main(sel)
		Say("Hành tẩu giang hồ, chuẩn bị trước ít thương dược phòng thân sẽ không thừa đâu!", 3, "Giao dịch/yes","Ta đến nhận nhiệm vụ Sơ nhập/yboss", "Không giao dịch/no");
end;


function yes()
Sale(85);  		--弹出交易框
end;


function no()
end;


